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

# List
{
    my $response = $client->transactions->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'data is array');
}

# List with filters
{
    my $response = $client->transactions->list(
        organisation => $org_id,
        take         => 5,
        statuses     => ['completed'],
    );
    ok($response->{data}, 'filtered list returns data');
}

done_testing();
