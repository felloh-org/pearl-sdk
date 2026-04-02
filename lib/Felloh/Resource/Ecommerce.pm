package Felloh::Resource::Ecommerce;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/ecommerce', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/ecommerce', \%params);
}

sub get {
    my ($self, $id) = @_;
    return $self->_get("/agent/ecommerce/$id");
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/ecommerce', \%params);
}

sub delete {
    my ($self, $id) = @_;
    return $self->_remove("/agent/ecommerce/$id");
}

sub assign {
    my ($self, $id, %params) = @_;
    return $self->_update("/agent/ecommerce/$id/assign", \%params);
}

1;
