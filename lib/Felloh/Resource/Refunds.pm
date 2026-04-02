package Felloh::Resource::Refunds;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/refunds', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/refunds', \%params);
}

sub authorise {
    my ($self, $authorisation_code) = @_;
    return $self->_get("/agent/refunds/$authorisation_code/authorise");
}

sub decline {
    my ($self, $authorisation_code) = @_;
    return $self->_get("/agent/refunds/$authorisation_code/decline");
}

1;
