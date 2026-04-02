package Felloh::Resource::Charges;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/charges', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/charges', \%params);
}

1;
