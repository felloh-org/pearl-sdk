package Felloh::TokenManager;
use strict;
use warnings;
use HTTP::Tiny;
use JSON::PP;
use Time::HiRes ();

sub new {
    my ($class, %args) = @_;
    return bless {
        public_key           => $args{public_key}    || die("public_key is required"),
        private_key          => $args{private_key}    || die("private_key is required"),
        base_url             => $args{base_url}       || 'https://api.felloh.com',
        token_refresh_buffer => $args{token_refresh_buffer} // 60,
        _token               => undef,
        _expiry              => 0,
        _refreshing          => 0,
    }, $class;
}

sub get_token {
    my ($self) = @_;

    if ($self->{_token} && Time::HiRes::time() < ($self->{_expiry} - $self->{token_refresh_buffer})) {
        return $self->{_token};
    }

    return $self->_do_refresh();
}

sub force_refresh {
    my ($self) = @_;
    $self->{_token}  = undef;
    $self->{_expiry} = 0;
    return $self->_do_refresh();
}

sub _do_refresh {
    my ($self) = @_;

    my $http = HTTP::Tiny->new(timeout => 30);
    my $url  = $self->{base_url} . '/token';
    my $body = JSON::PP::encode_json({
        public_key  => $self->{public_key},
        private_key => $self->{private_key},
    });

    my $response = $http->request('POST', $url, {
        headers => { 'Content-Type' => 'application/json' },
        content => $body,
    });

    if (!$response->{success}) {
        require Felloh::Error;
        my $parsed = eval { JSON::PP::decode_json($response->{content}) } // {};
        die Felloh::Error->from_response($response->{status}, $parsed);
    }

    my $data = JSON::PP::decode_json($response->{content});
    $self->{_token}  = $data->{data}{token};
    $self->{_expiry} = $data->{data}{expiry_time};

    return $self->{_token};
}

1;
