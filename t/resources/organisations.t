use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/helpers';
use mock_http qw(mock_http_client make_single_response);
use Felloh::Resource::Organisations;

{
    my ($http, $requests) = mock_http_client();
    my $resource = Felloh::Resource::Organisations->new(http => $http);

    $resource->list();
    is(scalar @$requests, 1, 'list makes one request');
    is($requests->[0]{method}, 'GET', 'list uses GET');
    is($requests->[0]{path}, '/user/organisations', 'list hits correct path');
}

done_testing();
