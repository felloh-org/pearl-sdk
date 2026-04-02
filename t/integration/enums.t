use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(create_client skip_integration);

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

my $client = create_client();

{
    my $response = $client->enums->list();
    ok($response->{data}, 'list returns data');
    ok($response->{data}{currency}, 'has currency enums');
    ok($response->{data}{transaction}, 'has transaction enums');
}

done_testing();
