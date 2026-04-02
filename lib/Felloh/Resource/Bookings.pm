package Felloh::Resource::Bookings;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self, %params) = @_;
    return $self->_list('/agent/bookings', \%params);
}

sub list_all {
    my ($self, %params) = @_;
    return $self->_paginate('/agent/bookings', \%params);
}

sub get {
    my ($self, $booking_id) = @_;
    return $self->_get("/agent/bookings/$booking_id");
}

sub create {
    my ($self, %params) = @_;
    return $self->_create('/agent/bookings', \%params);
}

sub update {
    my ($self, $booking_id, %params) = @_;
    return $self->_update("/agent/bookings/$booking_id", \%params);
}

sub delete {
    my ($self, $booking_id) = @_;
    return $self->_remove("/agent/bookings/$booking_id");
}

sub update_reference {
    my ($self, $booking_id, $reference) = @_;
    return $self->_update("/agent/bookings/$booking_id/update-reference", {
        booking_reference => $reference,
    });
}

1;
