use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Disbursements;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Disbursements->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/ledger/disbursements', 'list path');
}

# get
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Disbursements->new(http => $http);
    $r->get('dis-123');
    is($reqs->[0]{method}, 'GET', 'get uses GET');
    is($reqs->[0]{path}, '/ledger/disbursements/dis-123', 'get path');
}

done_testing();
