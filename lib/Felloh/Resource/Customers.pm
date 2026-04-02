package Felloh::Resource::Customers;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/customers', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/customers', \%params);
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/customers', \%params);
}

1;
