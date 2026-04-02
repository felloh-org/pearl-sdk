use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Customers;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Customers->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/customers', 'list path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Customers->new(http => $http);
    $r->create(organisation => 'org-1', customer_name => 'Test', email => 'test@test.com');
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/customers', 'create path');
    is($reqs->[0]{body}{customer_name}, 'Test', 'create sends body');
}

done_testing();
