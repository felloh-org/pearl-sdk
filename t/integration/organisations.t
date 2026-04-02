use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(create_client skip_integration);

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

my $client = create_client();

{
    my $response = $client->organisations->list();
    ok($response->{data}, 'organisations list returns data');
    ok(ref $response->{data} eq 'ARRAY', 'data is an array');
    ok(scalar @{$response->{data}} > 0, 'at least one organisation');

    my $org = $response->{data}[0];
    ok($org->{id}, 'organisation has id');
    ok($org->{name}, 'organisation has name');
}

done_testing();
