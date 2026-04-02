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
my $orgs = $client->organisations->list();
my $org_id = $orgs->{data}[0]{id};

{
    my $response = eval { $client->ledger->list(organisation => $org_id, take => 5) };
    if ($@) {
        my $err = $@;
        if (ref $err && $err->can('status_code') && $err->status_code == 403) {
            pass('ledger not available (403) - managed trust accounts only');
        } else {
            fail("unexpected error: $err");
        }
    } else {
        ok($response->{data}, 'list returns data');
    }
}

done_testing();
