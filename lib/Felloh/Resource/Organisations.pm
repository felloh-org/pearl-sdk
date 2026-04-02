package Felloh::Resource::Organisations;
use strict;
use warnings;
use parent 'Felloh::Resource::Base';

sub list {
    my ($self) = @_;
    return $self->_get('/user/organisations');
}

1;
