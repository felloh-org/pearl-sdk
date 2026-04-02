use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::TokenManager;

# --- Constructor requires keys ---
{
    eval { Felloh::TokenManager->new(public_key => 'pk') };
    like($@, qr/private_key/, 'dies without private_key');

    eval { Felloh::TokenManager->new(private_key => 'sk') };
    like($@, qr/public_key/, 'dies without public_key');
}

# --- Constructor accepts all params ---
{
    my $tm = Felloh::TokenManager->new(
        public_key           => 'pk-test',
        private_key          => 'sk-test',
        base_url             => 'https://test.api.felloh.com',
        token_refresh_buffer => 120,
    );

    is($tm->{public_key}, 'pk-test', 'public_key stored');
    is($tm->{private_key}, 'sk-test', 'private_key stored');
    is($tm->{base_url}, 'https://test.api.felloh.com', 'base_url stored');
    is($tm->{token_refresh_buffer}, 120, 'token_refresh_buffer stored');
}

# --- Default values ---
{
    my $tm = Felloh::TokenManager->new(
        public_key  => 'pk',
        private_key => 'sk',
    );

    is($tm->{base_url}, 'https://api.felloh.com', 'default base_url');
    is($tm->{token_refresh_buffer}, 60, 'default token_refresh_buffer');
}

# --- Token caching ---
{
    my $tm = Felloh::TokenManager->new(
        public_key  => 'pk',
        private_key => 'sk',
    );

    # Manually inject a cached token
    $tm->{_token}  = 'cached-token';
    $tm->{_expiry} = time() + 3600;

    my $token = $tm->get_token();
    is($token, 'cached-token', 'returns cached token when valid');
}

# --- force_refresh clears cached token ---
{
    my $tm = Felloh::TokenManager->new(
        public_key  => 'pk',
        private_key => 'sk',
    );

    $tm->{_token}  = 'old-token';
    $tm->{_expiry} = time() + 3600;

    # force_refresh will clear cache then try to hit real API - we just test the clear
    eval { $tm->force_refresh() };
    # The refresh attempt will fail (no real API), but cache should be cleared
    is($tm->{_expiry}, 0, 'force_refresh resets expiry before attempting refresh');
}

done_testing();
