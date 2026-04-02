package Felloh::Resource::ApiKeys;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_update('/token/keys', \%params);
}

sub create {
    my ($self, %params) = @_;
    return $self->_update('/token/key', \%params);
}

sub delete {
    my ($self, $key_id) = @_;
    return $self->_remove("/token/key/$key_id");
}

1;
