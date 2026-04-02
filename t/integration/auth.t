use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(create_client skip_integration);

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

# Valid credentials
{
    my $client = create_client();
    my $result = eval { $client->organisations->list(); 1 };
    ok($result, 'valid credentials can make API calls');
}

# Invalid credentials
{
    require Felloh::Client;
    my $client = Felloh::Client->new(
        public_key  => 'invalid-key',
        private_key => 'invalid-secret',
        base_url    => $ENV{FELLOH_BASE_URL} // 'https://sandbox.felloh.com',
    );

    eval { $client->organisations->list() };
    my $err = $@;
    ok($err, 'invalid credentials throw error');
    isa_ok($err, 'Felloh::Error', 'error is a Felloh::Error');
}

done_testing();
