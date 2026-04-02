use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::Webhooks qw(verify_webhook_signature assert_webhook_signature);
use Felloh::Error;
use Digest::SHA qw(hmac_sha256_hex);

my $secret  = 'whsec_test_secret_key';
my $payload = '{"event":"payment.completed","data":{"id":"txn-123"}}';

# Generate a valid signature
my $valid_signature = hmac_sha256_hex($payload, $secret);

# --- verify_webhook_signature ---
{
    my $result = verify_webhook_signature(
        payload   => $payload,
        signature => $valid_signature,
        secret    => $secret,
    );
    ok($result, 'valid signature returns true');
}

{
    my $result = verify_webhook_signature(
        payload   => $payload,
        signature => 'invalid-signature-value',
        secret    => $secret,
    );
    ok(!$result, 'invalid signature returns false');
}

{
    my $result = verify_webhook_signature(
        payload   => $payload . 'tampered',
        signature => $valid_signature,
        secret    => $secret,
    );
    ok(!$result, 'tampered payload returns false');
}

{
    my $result = verify_webhook_signature(
        payload   => $payload,
        signature => $valid_signature,
        secret    => 'wrong-secret',
    );
    ok(!$result, 'wrong secret returns false');
}

# --- assert_webhook_signature ---
{
    my $ok = eval {
        assert_webhook_signature(
            payload   => $payload,
            signature => $valid_signature,
            secret    => $secret,
        );
        1;
    };
    ok($ok, 'assert does not throw for valid signature');
}

{
    eval {
        assert_webhook_signature(
            payload   => $payload,
            signature => 'bad-sig',
            secret    => $secret,
        );
    };
    my $err = $@;
    isa_ok($err, 'Felloh::Error::WebhookSignature', 'assert throws WebhookSignatureError');
    like($err->message, qr/signature/, 'error message mentions signature');
}

done_testing();
