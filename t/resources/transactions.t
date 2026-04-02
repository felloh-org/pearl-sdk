use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Transactions;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/agent/transactions', 'list path');
}

# get
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->get('txn-123');
    is($reqs->[0]{method}, 'GET', 'get uses GET');
    is($reqs->[0]{path}, '/agent/transactions/txn-123', 'get path');
}

# refund
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->refund('txn-123', amount => 5000);
    is($reqs->[0]{method}, 'POST', 'refund uses POST');
    is($reqs->[0]{path}, '/agent/transactions/txn-123/refund', 'refund path');
    is($reqs->[0]{body}{amount}, 5000, 'refund sends amount');
}

# complete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->complete('txn-123');
    is($reqs->[0]{method}, 'GET', 'complete uses GET');
    is($reqs->[0]{path}, '/agent/transactions/txn-123/complete', 'complete path');
}

# reverse
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->reverse('txn-123');
    is($reqs->[0]{method}, 'GET', 'reverse uses GET');
    is($reqs->[0]{path}, '/agent/transactions/txn-123/reverse', 'reverse path');
}

# reassign
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Transactions->new(http => $http);
    $r->reassign('txn-123', booking_id => 'booking-456');
    is($reqs->[0]{method}, 'POST', 'reassign uses POST');
    is($reqs->[0]{path}, '/agent/transactions/txn-123/re-assign', 'reassign path');
    is($reqs->[0]{body}{booking_id}, 'booking-456', 'reassign sends booking_id');
}

done_testing();
