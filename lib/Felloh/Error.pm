package Felloh::Error;
use strict;
use warnings;
use Carp ();

use overload
    '""' => sub { $_[0]->{message} },
    fallback => 1;

sub new {
    my ($class, %args) = @_;
    return bless {
        message     => $args{message}     // 'Unknown Felloh error',
        status_code => $args{status_code} // 0,
        errors      => $args{errors}      // [],
        meta        => $args{meta}        // {},
    }, $class;
}

sub message     { $_[0]->{message} }
sub status_code { $_[0]->{status_code} }
sub errors      { $_[0]->{errors} }
sub meta        { $_[0]->{meta} }
sub request_id  { $_[0]->{meta}{request_id} }

sub throw {
    my ($class, %args) = @_;
    die $class->new(%args);
}

sub from_response {
    my ($class, $status_code, $body) = @_;

    my $errors  = $body->{errors}  // [];
    my $meta    = $body->{meta}    // {};
    my $message = $meta->{message} // "API error ($status_code)";

    my %args = (
        message     => $message,
        status_code => $status_code,
        errors      => $errors,
        meta        => $meta,
    );

    if ($status_code == 401) {
        return Felloh::Error::Authentication->new(%args);
    } elsif ($status_code == 403) {
        return Felloh::Error::Forbidden->new(%args);
    } elsif ($status_code == 404) {
        return Felloh::Error::NotFound->new(%args);
    } elsif ($status_code == 422) {
        return Felloh::Error::Validation->new(%args);
    } elsif ($status_code == 429) {
        return Felloh::Error::RateLimit->new(%args);
    } elsif ($status_code >= 500) {
        return Felloh::Error::Server->new(%args);
    }

    return $class->new(%args);
}

# --- Subclasses ---

package Felloh::Error::Authentication;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 401;
    return $class->SUPER::new(%args);
}

package Felloh::Error::Forbidden;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 403;
    return $class->SUPER::new(%args);
}

package Felloh::Error::NotFound;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 404;
    return $class->SUPER::new(%args);
}

package Felloh::Error::Validation;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 422;
    return $class->SUPER::new(%args);
}

package Felloh::Error::RateLimit;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 429;
    return $class->SUPER::new(%args);
}

package Felloh::Error::Server;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} //= 500;
    return $class->SUPER::new(%args);
}

package Felloh::Error::Network;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{status_code} = 0;
    return $class->SUPER::new(%args);
}

package Felloh::Error::WebhookSignature;
use parent -norequire, 'Felloh::Error';
sub new {
    my ($class, %args) = @_;
    $args{message} //= 'Webhook signature verification failed';
    return $class->SUPER::new(%args);
}

1;
