use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client);
use Felloh::Resource::ApiKeys;

# list
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ApiKeys->new(http => $http);
    $r->list(organisation => 'org-1');
    is($reqs->[0]{method}, 'POST', 'list uses POST');
    is($reqs->[0]{path}, '/token/keys', 'list path');
}

# create
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ApiKeys->new(http => $http);
    $r->create(organisation => 'org-1', name => 'My Key');
    is($reqs->[0]{method}, 'POST', 'create uses POST');
    is($reqs->[0]{path}, '/token/key', 'create path');
}

# delete
{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::ApiKeys->new(http => $http);
    $r->delete('key-123');
    is($reqs->[0]{method}, 'DELETE', 'delete uses DELETE');
    is($reqs->[0]{path}, '/token/key/key-123', 'delete path');
}

done_testing();
