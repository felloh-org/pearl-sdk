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
my $orgs = $client->organisations->list();
my $org_id = $orgs->{data}[0]{id};

{
    my $response = $client->scheduled_payments->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'data is array');
}

done_testing();
