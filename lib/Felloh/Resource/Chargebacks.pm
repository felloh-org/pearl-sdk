package Felloh::Resource::Chargebacks;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/chargebacks', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/chargebacks', \%params);
}

1;
