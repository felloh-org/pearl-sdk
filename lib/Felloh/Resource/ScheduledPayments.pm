package Felloh::Resource::ScheduledPayments;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/payment/scheduled-payment', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/payment/scheduled-payment', \%params);
}

sub available_tokens {
    my ($self, $booking_id) = @_;
    return $self->_get("/payment/booking/$booking_id/available-tokens");
}

sub create_payment {
    my ($self, $booking_id, %params) = @_;
    return $self->_update("/payment/booking/$booking_id/payment", \%params);
}

sub approval_link {
    my ($self, $booking_id, %params) = @_;
    return $self->_update("/agent/bookings/$booking_id/approval-link", \%params);
}

sub delete {
    my ($self, $payment_id) = @_;
    return $self->_remove("/payment/scheduled-payment/$payment_id");
}

1;
