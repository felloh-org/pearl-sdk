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

# Get organisation ID for tests
my $orgs = $client->organisations->list();
my $org_id = $orgs->{data}[0]{id};

my $ref = test_ref();
my $booking_id;

# Create
{
    my $response = $client->bookings->create(
        organisation      => $org_id,
        booking_reference => $ref,
        customer_name     => 'Perl SDK Test',
        email             => 'perl-test@felloh.com',
    );
    ok($response->{data}, 'create returns data');
    $booking_id = $response->{data}{id};
    ok($booking_id, 'booking has id');
    is($response->{data}{booking_reference}, $ref, 'booking reference matches');
}

# Get
{
    my $response = $client->bookings->get($booking_id);
    ok($response->{data}, 'get returns data');
    is($response->{data}{id}, $booking_id, 'get returns correct booking');
}

# List
{
    my $response = $client->bookings->list(
        organisation => $org_id,
        take         => 5,
    );
    ok($response->{data}, 'list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'list data is array');
    ok(defined $response->{meta}{count}, 'list has count in meta');
}

# Update
{
    my $response = $client->bookings->update(
        $booking_id,
        customer_name => 'Updated Perl Test',
    );
    ok($response->{data}, 'update returns data');
}

# Update reference
{
    my $new_ref = test_ref();
    my $response = $client->bookings->update_reference($booking_id, $new_ref);
    ok($response, 'update_reference succeeds');
}

# Auto-paginate
{
    my $paginator = $client->bookings->list_all(
        organisation => $org_id,
        take         => 2,
    );
    my $items = $paginator->all();
    ok(ref $items eq 'ARRAY', 'list_all returns array');
    ok(scalar @$items >= 1, 'list_all returns items');
}

# Delete
{
    my $response = $client->bookings->delete($booking_id);
    ok($response, 'delete succeeds');
}

done_testing();
