package Felloh::Resource::Base;
use strict;
use warnings;
use Felloh::Paginator;

sub new {
    my ($class, %args) = @_;
    return bless {
        http => $args{http} || die("http client is required"),
    }, $class;
}

sub _list {
    my ($self, $path, $params) = @_;
    return $self->{http}->request(method => 'POST', path => $path, body => $params);
}

sub _get {
    my ($self, $path) = @_;
    return $self->{http}->request(method => 'GET', path => $path);
}

sub _get_with_query {
    my ($self, $path, $query) = @_;
    return $self->{http}->request(method => 'GET', path => $path, query => $query);
}

sub _create {
    my ($self, $path, $body) = @_;
    return $self->{http}->request(method => 'PUT', path => $path, body => $body);
}

sub _update {
    my ($self, $path, $body) = @_;
    return $self->{http}->request(method => 'POST', path => $path, body => ($body // {}));
}

sub _remove {
    my ($self, $path) = @_;
    return $self->{http}->request(method => 'DELETE', path => $path);
}

sub _paginate {
    my ($self, $path, $params) = @_;
    return Felloh::Paginator->new(
        fetch_page => sub {
            my ($page_params) = @_;
            return $self->_list($path, $page_params);
        },
        params => $params,
    );
}

1;
