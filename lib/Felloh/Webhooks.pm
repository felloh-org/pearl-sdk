package Felloh::Webhooks;
use strict;
use warnings;
use Digest::SHA qw(hmac_sha256_hex);
use Exporter 'import';

our @EXPORT_OK = qw(verify_webhook_signature assert_webhook_signature);

sub verify_webhook_signature {
    my (%args) = @_;

    my $payload   = $args{payload}   // die("payload is required");
    my $signature = $args{signature} // die("signature is required");
    my $secret    = $args{secret}    // die("secret is required");

    my $expected = hmac_sha256_hex($payload, $secret);

    return _timing_safe_eq($expected, $signature);
}

sub assert_webhook_signature {
    my (%args) = @_;

    unless (verify_webhook_signature(%args)) {
        require Felloh::Error;
        die Felloh::Error::WebhookSignature->new(
            message => 'Webhook signature verification failed',
        );
    }

    return 1;
}

sub _timing_safe_eq {
    my ($a, $b) = @_;
    return 0 if length($a) != length($b);

    my $result = 0;
    for my $i (0 .. length($a) - 1) {
        $result |= ord(substr($a, $i, 1)) ^ ord(substr($b, $i, 1));
    }
    return $result == 0;
}

1;
