use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_list_response);
use Felloh::Resource::Batches;

# list
{
    my ($http, $reqs) = mock_http_client(response => make_list_response(items => []));
    my $r = Felloh::Resource::Batches->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/bank/batch', 'list path');
}

# get (uses POST with empty body)
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Batches->new(http => $http);
    $r->get('batch-123');
    is($reqs->[0]{method}, 'POST', 'get uses POST');
    is($reqs->[0]{path}, '/bank/batch/batch-123', 'get path');
}

done_testing();
