package Felloh::Resource::Suppliers;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/suppliers', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/suppliers', \%params);
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/suppliers', \%params);
}

1;
