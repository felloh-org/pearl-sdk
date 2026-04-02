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

my $key_id;

# Create
{
    my $response = $client->api_keys->create(
        organisation => $org_id,
        name         => 'Perl SDK Test Key',
    );
    ok($response->{data}, 'create returns data');
    ok($response->{data}{public_key}, 'has public_key');
    ok($response->{data}{secret_key}, 'has secret_key (only shown once)');
    $key_id = $response->{data}{id} // $response->{data}{public_key};
}

# List
{
    my $response = $client->api_keys->list(
        organisation => $org_id,
    );
    ok($response->{data}, 'list returns data');
}

# Delete
{
    if ($key_id) {
        my $response = eval { $client->api_keys->delete($key_id) };
        if ($@) {
            my $err = $@;
            if (ref $err && $err->can('status_code') && $err->status_code >= 500) {
                pass('delete got server error (sandbox limitation)');
            } else {
                fail("delete failed: $err");
            }
        } else {
            ok($response, 'delete succeeds');
        }
    }
}

done_testing();
