use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::HttpClient;
use Felloh::Error;

# Mock token manager
{
    package MockTokenManager;
    sub new {
        my ($class, %args) = @_;
        return bless {
            token         => $args{token} // 'mock-token',
            refresh_count => 0,
        }, $class;
    }
    sub get_token     { return $_[0]->{token} }
    sub force_refresh { $_[0]->{refresh_count}++; return $_[0]->{token} }
}

# --- Constructor defaults ---
{
    my $tm = MockTokenManager->new();
    my $http = Felloh::HttpClient->new(
        token_manager => $tm,
    );

    is($http->{base_url}, 'https://api.felloh.com', 'default base_url');
    is($http->{max_retries}, 2, 'default max_retries');
    is($http->{timeout}, 30, 'default timeout');
}

# --- Constructor with custom values ---
{
    my $tm = MockTokenManager->new();
    my $http = Felloh::HttpClient->new(
        token_manager => $tm,
        base_url      => 'https://custom.api.com',
        timeout       => 60,
        max_retries   => 5,
    );

    is($http->{base_url}, 'https://custom.api.com', 'custom base_url');
    is($http->{max_retries}, 5, 'custom max_retries');
    is($http->{timeout}, 60, 'custom timeout');
}

# --- Logger receives entries ---
{
    my @log_entries;
    my $tm = MockTokenManager->new();
    my $http = Felloh::HttpClient->new(
        token_manager => $tm,
        logger        => sub { push @log_entries, $_[0] },
    );

    ok(defined $http->{logger}, 'logger is set');
}

# --- Backoff delay calculation ---
{
    is(Felloh::HttpClient::_backoff_delay(0), 1, 'attempt 0: 1s delay');
    is(Felloh::HttpClient::_backoff_delay(1), 2, 'attempt 1: 2s delay');
    is(Felloh::HttpClient::_backoff_delay(2), 4, 'attempt 2: 4s delay');
    is(Felloh::HttpClient::_backoff_delay(3), 8, 'attempt 3: 8s delay');
    is(Felloh::HttpClient::_backoff_delay(4), 10, 'attempt 4: capped at 10s');
    is(Felloh::HttpClient::_backoff_delay(10), 10, 'attempt 10: capped at 10s');
}

done_testing();
