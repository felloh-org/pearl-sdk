package Felloh::Resource::Transactions;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/transactions', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/transactions', \%params);
}

sub get {
    my ($self, $transaction_id) = @_;
    return $self->_get("/agent/transactions/$transaction_id");
}

sub refund {
    my ($self, $transaction_id, %params) = @_;
    return $self->_update("/agent/transactions/$transaction_id/refund", \%params);
}

sub complete {
    my ($self, $transaction_id) = @_;
    return $self->_get("/agent/transactions/$transaction_id/complete");
}

sub reverse {
    my ($self, $transaction_id) = @_;
    return $self->_get("/agent/transactions/$transaction_id/reverse");
}

sub reassign {
    my ($self, $transaction_id, %params) = @_;
    return $self->_update("/agent/transactions/$transaction_id/re-assign", \%params);
}

1;
