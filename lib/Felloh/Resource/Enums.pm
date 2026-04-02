package Felloh::Resource::Enums;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self) = @_;
    return $self->_get('/enums');
}

1;
