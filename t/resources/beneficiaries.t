use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Beneficiaries;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Beneficiaries->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/ledger/beneficiaries', 'list path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Beneficiaries->new(http => $http);
    $r->create(organisation => 'org-1', account_name => 'Test', account_number => '12345678', sort_code => '112233');
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/ledger/beneficiaries', 'create path');
}

# activate
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Beneficiaries->new(http => $http);
    $r->activate('ben-123');
    is($reqs->[0]{method}, 'PUT', 'activate uses PUT');
    is($reqs->[0]{path}, '/ledger/beneficiaries/ben-123/activate', 'activate path');
}

done_testing();
