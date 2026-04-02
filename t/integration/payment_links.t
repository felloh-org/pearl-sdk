use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(create_client skip_integration test_ref);

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

my $client = create_client();
my $orgs = $client->organisations->list();
my $org_id = $orgs->{data}[0]{id};

my $pl_id;

# Create
{
    my $response = $client->payment_links->create(
        customer_name => 'Perl Test',
        email         => 'perl-test@felloh.com',
        organisation  => $org_id,
        amount        => 10000,
        type          => 'deposit',
    );
    ok($response->{data}, 'create returns data');
    $pl_id = $response->{data}{id};
    ok($pl_id, 'payment link has id');
}

# Get
{
    my $response = $client->payment_links->get($pl_id);
    ok($response->{data}, 'get returns data');
    is($response->{data}{id}, $pl_id, 'correct payment link');
}

# List
{
    my $response = $client->payment_links->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
}

# Delete
{
    my $response = $client->payment_links->delete($pl_id);
    ok($response, 'delete succeeds');
}

done_testing();
