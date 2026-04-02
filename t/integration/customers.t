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
    my $response = $client->customers->create(
        organisation  => $org_id,
        customer_name => 'Perl SDK Test Customer',
        email         => 'perl-customer@felloh.com',
        address_1     => '123 Test Street',
        city          => 'London',
        county        => 'Greater London',
        post_code     => 'SW1A 1AA',
    );
    ok($response->{data}, 'create returns data');
    ok($response->{data}{id}, 'customer has id');
}

# List
{
    my $response = $client->customers->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'data is array');
}

# Auto-paginate
{
    my $paginator = $client->customers->list_all(
        organisation => $org_id,
        take         => 2,
    );
    my $items = $paginator->all();
    ok(ref $items eq 'ARRAY', 'list_all returns array');
}

done_testing();
