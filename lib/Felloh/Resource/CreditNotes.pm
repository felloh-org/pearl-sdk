package Felloh::Resource::CreditNotes;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/credit-notes', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/credit-notes', \%params);
}

sub get {
    my ($self, $id) = @_;
    return $self->_get("/agent/credit-notes/$id");
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/credit-notes', \%params);
}

sub assign {
    my ($self, $id, %params) = @_;
    return $self->_update("/agent/credit-notes/$id/assign", \%params);
}

1;
