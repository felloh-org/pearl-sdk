use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client);
use Felloh::Resource::Enums;

{
    my ($http, $reqs) = mock_http_client();
    my $r = Felloh::Resource::Enums->new(http => $http);
    $r->list();
    is($reqs->[0]{method}, 'GET', 'list uses GET');
    is($reqs->[0]{path}, '/enums', 'list path');
}

done_testing();
