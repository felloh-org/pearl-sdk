use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::ScheduledPayments;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::ScheduledPayments->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/payment/scheduled-payment', 'list path');
}

# available_tokens
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ScheduledPayments->new(http => $http);
    $r->available_tokens('booking-1');
    is($reqs->[0]{method}, 'GET', 'available_tokens uses GET');
    is($reqs->[0]{path}, '/payment/booking/booking-1/available-tokens', 'available_tokens path');
}

# create_payment
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ScheduledPayments->new(http => $http);
    $r->create_payment('booking-1', token => 'tok-1', amount => 5000);
    is($reqs->[0]{method}, 'POST', 'create_payment uses POST');
    is($reqs->[0]{path}, '/payment/booking/booking-1/payment', 'create_payment path');
    is($reqs->[0]{body}{token}, 'tok-1', 'create_payment sends token');
}

# approval_link
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ScheduledPayments->new(http => $http);
    $r->approval_link('booking-1', amount => 5000, token => 'tok-1');
    is($reqs->[0]{method}, 'POST', 'approval_link uses POST');
    is($reqs->[0]{path}, '/agent/bookings/booking-1/approval-link', 'approval_link path');
}

# delete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ScheduledPayments->new(http => $http);
    $r->delete('sp-123');
    is($reqs->[0]{method}, 'DELETE', 'delete uses DELETE');
    is($reqs->[0]{path}, '/payment/scheduled-payment/sp-123', 'delete path');
}

done_testing();
