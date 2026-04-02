use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Refunds;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Refunds->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/refunds', 'list path');
}

# authorise
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Refunds->new(http => $http);
    $r->authorise('AUTH-CODE');
    is($reqs->[0]{method}, 'GET', 'authorise uses GET');
    is($reqs->[0]{path}, '/agent/refunds/AUTH-CODE/authorise', 'authorise path');
}

# decline
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Refunds->new(http => $http);
    $r->decline('AUTH-CODE');
    is($reqs->[0]{method}, 'GET', 'decline uses GET');
    is($reqs->[0]{path}, '/agent/refunds/AUTH-CODE/decline', 'decline path');
}

done_testing();
