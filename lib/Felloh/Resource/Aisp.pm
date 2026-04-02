package Felloh::Resource::Aisp;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub accounts {
    my ($self, $organisation) = @_;
    return $self->_get_with_query('/aisp/accounts', { organisation => $organisation });
}

sub transactions {
    my ($self, %params) = @_;
    return $self->_list('/aisp/transactions', \%params);
}

sub statistics {
    my ($self, $organisation) = @_;
    return $self->_get_with_query('/aisp/statistics', { organisation => $organisation });
}

1;
