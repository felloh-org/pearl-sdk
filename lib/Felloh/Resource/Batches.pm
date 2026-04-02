package Felloh::Resource::Batches;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/bank/batch', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/bank/batch', \%params);
}

sub get {
    my ($self, $batch_id) = @_;
    return $self->_update("/bank/batch/$batch_id", {});
}

1;
