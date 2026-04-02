package setup;
use strict;
use warnings;
use Exporter 'import';

our @EXPORT_OK = qw(create_client test_ref skip_integration);

sub skip_integration {
    unless ($ENV{FELLOH_PUBLIC_KEY} && $ENV{FELLOH_PRIVATE_KEY}) {
        return 'Set FELLOH_PUBLIC_KEY and FELLOH_PRIVATE_KEY to run integration tests';
    }
    return;
}

sub create_client {
    require Felloh::Client;
    return Felloh::Client->new(
        public_key  => $ENV{FELLOH_PUBLIC_KEY},
        private_key => $ENV{FELLOH_PRIVATE_KEY},
        base_url    => $ENV{FELLOH_BASE_URL} // 'https://sandbox.felloh.com',
    );
}

sub test_ref {
    return 'PERL-SDK-TEST-' . int(rand(999999));
}

1;
