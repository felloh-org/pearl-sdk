use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Suppliers;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Suppliers->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/suppliers', 'list path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Suppliers->new(http => $http);
    $r->create(organisation => 'org-1', supplier_name => 'Supplier A');
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/suppliers', 'create path');
}

done_testing();
