use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response make_single_response);
use Felloh::Resource::Bookings;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/bookings', 'list path');
    is($reqs->[0]{body}{organisation}, 'org-1', 'list sends org');
}

# get
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->get('booking-123');
    is($reqs->[0]{method}, 'GET', 'get uses GET');
    is($reqs->[0]{path}, '/agent/bookings/booking-123', 'get path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->create(organisation => 'org-1', booking_reference => 'REF-1', customer_name => 'Test', email => 'test@test.com');
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/bookings', 'create path');
    is($reqs->[0]{body}{booking_reference}, 'REF-1', 'create sends body');
}

# update
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->update('booking-123', customer_name => 'Updated');
    is($reqs->[0]{method}, 'POST', 'update uses POST');
    is($reqs->[0]{path}, '/agent/bookings/booking-123', 'update path');
    is($reqs->[0]{body}{customer_name}, 'Updated', 'update sends body');
}

# delete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->delete('booking-123');
    is($reqs->[0]{method}, 'DELETE', 'delete uses DELETE');
    is($reqs->[0]{path}, '/agent/bookings/booking-123', 'delete path');
}

# update_reference
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Bookings->new(http => $http);
    $r->update_reference('booking-123', 'NEW-REF');
    is($reqs->[0]{method}, 'POST', 'update_reference uses POST');
    is($reqs->[0]{path}, '/agent/bookings/booking-123/update-reference', 'update_reference path');
    is($reqs->[0]{body}{booking_reference}, 'NEW-REF', 'update_reference sends reference');
}

done_testing();
