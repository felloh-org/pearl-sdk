use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Aisp;

# accounts
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Aisp->new(http => $http);
    $r->accounts('org-1');
    is($reqs->[0]{method}, 'GET', 'accounts uses GET');
    is($reqs->[0]{path}, '/aisp/accounts', 'accounts path');
    is($reqs->[0]{query}{organisation}, 'org-1', 'accounts sends org as query');
}

# transactions
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Aisp->new(http => $http);
    $r->transactions(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'transactions uses POST');
    is($reqs->[0]{path}, '/aisp/transactions', 'transactions path');
}

# statistics
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Aisp->new(http => $http);
    $r->statistics('org-1');
    is($reqs->[0]{method}, 'GET', 'statistics uses GET');
    is($reqs->[0]{path}, '/aisp/statistics', 'statistics path');
    is($reqs->[0]{query}{organisation}, 'org-1', 'statistics sends org as query');
}

done_testing();
