package mock_http;
use strict;
use warnings;
use JSON::PP;
use Exporter 'import';

our @EXPORT_OK = qw(mock_http_client TOKEN_RESPONSE make_list_response make_single_response);

my $TOKEN_RESPONSE = {
    data => {
        token       => 'mock-token-abc123',
        expiry_time => time() + 3600,
        type        => 'bearer',
    },
    errors => [],
    meta   => {
        code       => 200,
        reason     => 'OK',
        message    => 'Success',
        request_id => 'req-test-123',
    },
};

sub TOKEN_RESPONSE { return $TOKEN_RESPONSE }

sub make_list_response {
    my (%args) = @_;
    my $items = $args{items} // [];
    my $count = $args{count} // scalar(@$items);
    return {
        data   => $items,
        errors => [],
        meta   => {
            code       => 200,
            reason     => 'OK',
            message    => 'Success',
            request_id => $args{request_id} // 'req-test-123',
            count      => $count,
        },
    };
}

sub make_single_response {
    my (%args) = @_;
    my $data = $args{data} // {};
    return {
        data   => $data,
        errors => [],
        meta   => {
            code       => 200,
            reason     => 'OK',
            message    => 'Success',
            request_id => $args{request_id} // 'req-test-123',
        },
    };
}

# Creates a mock HTTP client that records requests and returns canned responses
sub mock_http_client {
    my (%args) = @_;
    my $response = $args{response} // make_single_response(data => { id => 'test-id' });

    my @requests;

    my $mock = bless {
        _response  => $response,
        _requests  => \@requests,
    }, 'MockHttpClient';

    return ($mock, \@requests);
}

package MockHttpClient;
use strict;
use warnings;

sub request {
    my ($self, %opts) = @_;
    push @{$self->{_requests}}, \%opts;
    return $self->{_response};
}

1;
