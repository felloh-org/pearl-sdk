use strict;
use warnings;
use Test::More;

use lib 'lib';
use Felloh::Paginator;

# --- Single page (items < take) ---
{
    my $call_count = 0;
    my $paginator = Felloh::Paginator->new(
        fetch_page => sub {
            my ($params) = @_;
            $call_count++;
            return {
                data => [
                    { id => 'item-1' },
                    { id => 'item-2' },
                ],
                meta => { count => 2 },
            };
        },
        params => { organisation => 'org-1' },
    );

    my $items = $paginator->all();
    is(scalar @$items, 2, 'single page returns 2 items');
    is($call_count, 1, 'single page makes 1 fetch call');
    is($items->[0]{id}, 'item-1', 'first item correct');
    is($items->[1]{id}, 'item-2', 'second item correct');
}

# --- Multiple pages ---
{
    my $call_count = 0;
    my $paginator = Felloh::Paginator->new(
        fetch_page => sub {
            my ($params) = @_;
            $call_count++;
            my $skip = $params->{skip} // 0;
            if ($skip == 0) {
                return {
                    data => [map { { id => "item-$_" } } 1..25],
                    meta => { count => 30 },
                };
            } else {
                return {
                    data => [map { { id => "item-$_" } } 26..30],
                    meta => { count => 30 },
                };
            }
        },
        params    => { organisation => 'org-1' },
        page_size => 25,
    );

    my $items = $paginator->all();
    is(scalar @$items, 30, 'multi-page returns all 30 items');
    is($call_count, 2, 'multi-page makes 2 fetch calls');
}

# --- each() callback ---
{
    my @collected;
    my $paginator = Felloh::Paginator->new(
        fetch_page => sub {
            return {
                data => [{ id => 'a' }, { id => 'b' }],
                meta => { count => 2 },
            };
        },
        params => {},
    );

    $paginator->each(sub {
        my ($item) = @_;
        push @collected, $item->{id};
    });

    is_deeply(\@collected, ['a', 'b'], 'each iterates over items');
}

# --- Respects skip/take params ---
{
    my $captured_params;
    my $paginator = Felloh::Paginator->new(
        fetch_page => sub {
            my ($params) = @_;
            $captured_params = $params;
            return {
                data => [{ id => 'item-1' }],
                meta => { count => 1 },
            };
        },
        params => { organisation => 'org-1', skip => 5, take => 10 },
    );

    $paginator->all();
    is($captured_params->{skip}, 5, 'respects initial skip');
    is($captured_params->{take}, 10, 'respects initial take');
}

done_testing();
