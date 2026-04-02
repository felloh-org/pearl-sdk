use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::Error;

# --- Base error ---
{
    my $err = Felloh::Error->new(
        message     => 'Something went wrong',
        status_code => 400,
        errors      => [{ title => 'Bad Request', message => 'Invalid input' }],
        meta        => { request_id => 'req-123' },
    );

    is($err->message, 'Something went wrong', 'message accessor');
    is($err->status_code, 400, 'status_code accessor');
    is(scalar @{$err->errors}, 1, 'errors array');
    is($err->request_id, 'req-123', 'request_id from meta');
    is("$err", 'Something went wrong', 'stringification');
}

# --- from_response factory ---
{
    my $body = {
        errors => [],
        meta   => { message => 'Unauthorized', request_id => 'req-401' },
    };

    my $err = Felloh::Error->from_response(401, $body);
    isa_ok($err, 'Felloh::Error::Authentication');
    is($err->status_code, 401, '401 status');

    $err = Felloh::Error->from_response(403, $body);
    isa_ok($err, 'Felloh::Error::Forbidden');
    is($err->status_code, 403, '403 status');

    $err = Felloh::Error->from_response(404, $body);
    isa_ok($err, 'Felloh::Error::NotFound');
    is($err->status_code, 404, '404 status');

    $err = Felloh::Error->from_response(422, $body);
    isa_ok($err, 'Felloh::Error::Validation');
    is($err->status_code, 422, '422 status');

    $err = Felloh::Error->from_response(429, $body);
    isa_ok($err, 'Felloh::Error::RateLimit');
    is($err->status_code, 429, '429 status');

    $err = Felloh::Error->from_response(500, $body);
    isa_ok($err, 'Felloh::Error::Server');
    is($err->status_code, 500, '500 status');

    $err = Felloh::Error->from_response(503, $body);
    isa_ok($err, 'Felloh::Error::Server');
    is($err->status_code, 503, '503 status');
}

# --- Network error ---
{
    my $err = Felloh::Error::Network->new(message => 'Connection refused');
    isa_ok($err, 'Felloh::Error::Network');
    isa_ok($err, 'Felloh::Error');
    is($err->status_code, 0, 'network error has status 0');
    is($err->message, 'Connection refused', 'network error message');
}

# --- Webhook signature error ---
{
    my $err = Felloh::Error::WebhookSignature->new();
    isa_ok($err, 'Felloh::Error::WebhookSignature');
    like($err->message, qr/Webhook signature/, 'default webhook error message');
}

# --- Error with empty body ---
{
    my $err = Felloh::Error->from_response(500, {});
    is($err->status_code, 500, 'empty body still gets status');
    like($err->message, qr/API error/, 'fallback message for empty body');
}

done_testing();
