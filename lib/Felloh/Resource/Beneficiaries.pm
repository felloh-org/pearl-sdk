package Felloh::Resource::Beneficiaries;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/ledger/beneficiaries', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/ledger/beneficiaries', \%params);
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/ledger/beneficiaries', \%params);
}

sub activate {
    my ($self, $id) = @_;
    return $self->_create("/ledger/beneficiaries/$id/activate", {});
}

1;
