use strict;
use warnings;
use Test::More;

use lib 'lib';
use lib 't/integration';
use setup qw(skip_integration);

if (my $reason = skip_integration()) {
    plan skip_all => $reason;
}

my @log_entries;

require Felloh::Client;
my $client = Felloh::Client->new(
    public_key  => $ENV{FELLOH_PUBLIC_KEY},
    private_key => $ENV{FELLOH_PRIVATE_KEY},
    base_url    => $ENV{FELLOH_BASE_URL} // 'https://sandbox.felloh.com',
    logger      => sub { push @log_entries, $_[0] },
);

$client->organisations->list();

ok(scalar @log_entries > 0, 'logger received entries');
my $entry = $log_entries[-1];
ok($entry->{method}, 'entry has method');
ok($entry->{url}, 'entry has url');
ok(defined $entry->{status_code}, 'entry has status_code');
ok(defined $entry->{duration_ms}, 'entry has duration_ms');
ok(defined $entry->{attempt}, 'entry has attempt');

done_testing();
