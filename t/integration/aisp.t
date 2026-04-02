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

# Accounts (may 403 if not enabled)
{
    my $response = eval { $client->aisp->accounts($org_id) };
    if ($@) {
        my $err = $@;
        if (ref $err && $err->can('status_code') && $err->status_code == 403) {
            pass('aisp not available (403)');
        } else {
            fail("unexpected error: $err");
        }
    } else {
        ok($response->{data}, 'accounts returns data');
    }
}

# Statistics (may 403)
{
    my $response = eval { $client->aisp->statistics($org_id) };
    if ($@) {
        my $err = $@;
        if (ref $err && $err->can('status_code') && $err->status_code == 403) {
            pass('aisp stats not available (403)');
        } else {
            fail("unexpected error: $err");
        }
    } else {
        ok($response->{data}, 'statistics returns data');
    }
}

done_testing();
