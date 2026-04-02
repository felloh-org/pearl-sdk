package Felloh::Paginator;
use strict;
use warnings;

sub new {
    my ($class, %args) = @_;
    return bless {
        fetch_page => $args{fetch_page} || die("fetch_page callback is required"),
        params     => $args{params}     || {},
        page_size  => $args{page_size}  // 25,
    }, $class;
}

sub all {
    my ($self) = @_;

    my @items;
    my $skip = $self->{params}{skip} // 0;
    my $take = $self->{params}{take} // $self->{page_size};

    while (1) {
        my $params = { %{$self->{params}}, skip => $skip, take => $take };
        my $response = $self->{fetch_page}->($params);

        my $data = $response->{data} // [];
        push @items, @$data;

        my $total_count = $response->{meta}{count} // 0;
        $skip += $take;

        last if scalar(@$data) < $take;
        last if $skip >= $total_count;
    }

    return \@items;
}

sub each {
    my ($self, $callback) = @_;

    my $skip = $self->{params}{skip} // 0;
    my $take = $self->{params}{take} // $self->{page_size};

    while (1) {
        my $params = { %{$self->{params}}, skip => $skip, take => $take };
        my $response = $self->{fetch_page}->($params);

        my $data = $response->{data} // [];
        for my $item (@$data) {
            $callback->($item);
        }

        my $total_count = $response->{meta}{count} // 0;
        $skip += $take;

        last if scalar(@$data) < $take;
        last if $skip >= $total_count;
    }
}

1;
