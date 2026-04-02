package Felloh::Resource::Audit;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/audit', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/audit', \%params);
}

1;
