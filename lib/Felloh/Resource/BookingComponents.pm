package Felloh::Resource::BookingComponents;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub create {
    my ($self, $booking_id, %params) = @_;
    return $self->_create("/agent/booking/$booking_id/component", \%params);
}

sub delete {
    my ($self, $booking_id, $component_id) = @_;
    return $self->_remove("/agent/bookings/$booking_id/component/$component_id");
}

1;
