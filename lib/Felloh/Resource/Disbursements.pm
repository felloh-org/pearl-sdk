package Felloh::Resource::Disbursements;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/ledger/disbursements', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/ledger/disbursements', \%params);
}

sub get {
    my ($self, $id) = @_;
    return $self->_get("/ledger/disbursements/$id");
}

1;
