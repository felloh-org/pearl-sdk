use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::Webhooks qw(verify_webhook_signature assert_webhook_signature);
use Felloh::Error;
use Digest::SHA qw(hmac_sha256_hex);

# Webhook verification is local crypto - no API needed

my $secret  = 'whsec_integration_test';
my $payload = '{"event":"transaction.completed","data":{"id":"txn-integration"}}';
my $sig     = hmac_sha256_hex($payload, $secret);

{
    ok(
        verify_webhook_signature(payload => $payload, signature => $sig, secret => $secret),
        'valid signature passes',
    );
}

{
    ok(
        !verify_webhook_signature(payload => $payload, signature => 'wrong', secret => $secret),
        'invalid signature fails',
    );
}

{
    eval { assert_webhook_signature(payload => $payload, signature => 'wrong', secret => $secret) };
    isa_ok($@, 'Felloh::Error::WebhookSignature', 'assert throws on invalid sig');
}

done_testing();
