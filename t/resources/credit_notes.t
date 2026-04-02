use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::CreditNotes;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::CreditNotes->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/credit-notes', 'list path');
}

# get
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::CreditNotes->new(http => $http);
    $r->get('cn-123');
    is($reqs->[0]{method}, 'GET', 'get uses GET');
    is($reqs->[0]{path}, '/agent/credit-notes/cn-123', 'get path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::CreditNotes->new(http => $http);
    $r->create(organisation => 'org-1', customer_name => 'Test', amount => 5000);
    is($reqs->[0]{method}, 'PUT', 'create uses PUT');
    is($reqs->[0]{path}, '/agent/credit-notes', 'create path');
}

# assign
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::CreditNotes->new(http => $http);
    $r->assign('cn-123', organisation => 'org-1', customer_name => 'Test', email => 'test@test.com', booking_reference => 'REF');
    is($reqs->[0]{method}, 'POST', 'assign uses POST');
    is($reqs->[0]{path}, '/agent/credit-notes/cn-123/assign', 'assign path');
}

done_testing();
