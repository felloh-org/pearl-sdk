package Felloh::HttpClient;
use strict;
use warnings;
use HTTP::Tiny;
use JSON::PP;
use Time::HiRes ();
use Scalar::Util qw(blessed);

sub new {
    my ($class, %args) = @_;
    return bless {
        token_manager => $args{token_manager} || die("token_manager is required"),
        base_url      => $args{base_url}      || 'https://api.felloh.com',
        timeout       => $args{timeout}       // 30,
        max_retries   => $args{max_retries}   // 2,
        logger        => $args{logger},
        _http         => HTTP::Tiny->new(
            timeout    => ($args{timeout} // 30),
            agent      => 'felloh-perl-sdk/0.1.0',
        ),
    }, $class;
}

sub request {
    my ($self, %opts) = @_;

    my $method = $opts{method} || 'GET';
    my $path   = $opts{path}   || '/';
    my $body   = $opts{body};
    my $query  = $opts{query};

    my $url = $self->{base_url} . $path;
    if ($query && %$query) {
        my @pairs;
        for my $k (sort keys %$query) {
            push @pairs, HTTP::Tiny->new->_uri_escape($k) . '=' . HTTP::Tiny->new->_uri_escape($query->{$k});
        }
        $url .= '?' . join('&', @pairs);
    }

    my $last_error;
    my $refreshed_auth = 0;

    for my $attempt (0 .. $self->{max_retries}) {
        my $token = $self->{token_manager}->get_token();
        my $start = Time::HiRes::time();

        my %request_opts = (
            headers => {
                'Content-Type'  => 'application/json',
                'Authorization' => "Bearer $token",
            },
        );

        if ($body && ($method eq 'POST' || $method eq 'PUT')) {
            $request_opts{content} = JSON::PP::encode_json($body);
        }

        my $response = eval {
            $self->{_http}->request($method, $url, \%request_opts);
        };

        my $duration_ms = int((Time::HiRes::time() - $start) * 1000);

        if ($@) {
            my $err_msg = "$@";
            $self->_log($method, $url, undef, $duration_ms, $attempt);
            $last_error = Felloh::Error::Network->new(message => "Network error: $err_msg");
            next if $attempt < $self->{max_retries};
            die $last_error;
        }

        my $status = $response->{status};
        $self->_log($method, $url, $status, $duration_ms, $attempt);

        my $parsed = eval { JSON::PP::decode_json($response->{content} // '{}') } // {};

        # Normalise meta.count from string to number
        if (ref $parsed eq 'HASH' && ref $parsed->{meta} eq 'HASH' && defined $parsed->{meta}{count}) {
            $parsed->{meta}{count} = int($parsed->{meta}{count});
        }

        if ($response->{success}) {
            return $parsed;
        }

        # 401 - force token refresh once
        if ($status == 401 && !$refreshed_auth) {
            $refreshed_auth = 1;
            $self->{token_manager}->force_refresh();
            next;
        }

        # 5xx - retry with backoff
        if ($status >= 500 && $attempt < $self->{max_retries}) {
            my $delay = _backoff_delay($attempt);
            Time::HiRes::sleep($delay);
            $last_error = Felloh::Error->from_response($status, $parsed);
            next;
        }

        # Non-retryable error
        die Felloh::Error->from_response($status, $parsed);
    }

    die $last_error if $last_error;
}

sub _backoff_delay {
    my ($attempt) = @_;
    my $delay = 2 ** $attempt;
    return $delay > 10 ? 10 : $delay;
}

sub _log {
    my ($self, $method, $url, $status_code, $duration_ms, $attempt) = @_;
    return unless $self->{logger};
    $self->{logger}->({
        method      => $method,
        url         => $url,
        status_code => $status_code,
        duration_ms => $duration_ms,
        attempt     => $attempt,
    });
}

1;
