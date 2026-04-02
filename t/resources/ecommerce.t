use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Ecommerce;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Ecommerce->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/ecommerce', 'list path');
}

# get
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Ecommerce->new(http => $http);
    $r->get('ecom-123');
    is($reqs->[0]{method}, 'GET', 'get uses GET');
    is($reqs->[0]{path}, '/agent/ecommerce/ecom-123', 'get path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Ecommerce->new(http => $http);
    $r->create(customer_name => 'Test', email => 'test@test.com', organisation => 'org-1', amount => 10000);
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/ecommerce', 'create path');
}

# delete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Ecommerce->new(http => $http);
    $r->delete('ecom-123');
    is($reqs->[0]{method}, 'DELETE', 'delete uses DELETE');
    is($reqs->[0]{path}, '/agent/ecommerce/ecom-123', 'delete path');
}

# assign
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Ecommerce->new(http => $http);
    $r->assign('ecom-123', booking_id => 'booking-1');
    is($reqs->[0]{method}, 'POST', 'assign uses POST');
    is($reqs->[0]{path}, '/agent/ecommerce/ecom-123/assign', 'assign path');
}

done_testing();
