package Felloh::Resource::PaymentLinks;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/payment-links', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/payment-links', \%params);
}

sub get {
    my ($self, $id) = @_;
    return $self->_get("/agent/payment-links/$id");
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/payment-links', \%params);
}

sub delete {
    my ($self, $id) = @_;
    return $self->_remove("/agent/payment-links/$id");
}

sub assign {
    my ($self, $id, %params) = @_;
    return $self->_update("/agent/payment-links/$id/assign", \%params);
}

1;
