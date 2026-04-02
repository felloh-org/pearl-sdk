use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(create_client skip_integration);
use Felloh::Error;

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

my $client = create_client();

# Not found
{
    eval { $client->bookings->get('non-existent-id-12345') };
    my $err = $@;
    ok($err, 'non-existent booking throws error');
    isa_ok($err, 'Felloh::Error', 'error is Felloh::Error');
    if (ref $err && $err->can('status_code')) {
        ok($err->status_code >= 400, 'error has 4xx status code');
        ok($err->meta, 'error has meta');
    }
}

# Validation error
{
    eval {
        $client->bookings->create(
            organisation => 'invalid-org-id',
        );
    };
    my $err = $@;
    ok($err, 'invalid create throws error');
    isa_ok($err, 'Felloh::Error', 'error is Felloh::Error');
}

done_testing();
