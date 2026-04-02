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

# Create
{
    my $response = $client->suppliers->create(
        organisation  => $org_id,
        supplier_name => 'Perl SDK Test Supplier',
    );
    ok($response->{data}, 'create returns data');
}

# List
{
    my $response = $client->suppliers->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'data is array');
}

done_testing();
