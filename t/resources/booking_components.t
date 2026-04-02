use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client);
use Felloh::Resource::BookingComponents;

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::BookingComponents->new(http => $http);
    $r->create('booking-1', supplier => 'sup-1', amount => 10000, currency => 'GBP', booking_reference => 'REF');
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/booking/booking-1/component', 'create path');
    is($reqs->[0]{body}{supplier}, 'sup-1', 'create sends body');
}

# delete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::BookingComponents->new(http => $http);
    $r->delete('booking-1', 'comp-1');
    is($reqs->[0]{method}, 'DELETE', 'delete uses DELETE');
    is($reqs->[0]{path}, '/agent/bookings/booking-1/component/comp-1', 'delete path');
}

done_testing();
