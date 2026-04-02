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

my $ecom_id;

# Create
{
    my $response = $client->ecommerce->create(
        customer_name => 'Perl Test',
        email         => 'perl-test@felloh.com',
        organisation  => $org_id,
        amount        => 10000,
    );
    ok($response->{data}, 'create returns data');
    $ecom_id = $response->{data}{id};
    ok($ecom_id, 'ecommerce session has id');
}

# Get
{
    my $response = $client->ecommerce->get($ecom_id);
    ok($response->{data}, 'get returns data');
    is($response->{data}{id}, $ecom_id, 'correct session');
}

# List
{
    my $response = $client->ecommerce->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
}

# Delete
{
    my $response = $client->ecommerce->delete($ecom_id);
    ok($response, 'delete succeeds');
}

done_testing();
