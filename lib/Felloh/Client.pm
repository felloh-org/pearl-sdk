package Felloh::Client;
use strict;
use warnings;

our $VERSION = '0.1.0';

use Felloh::TokenManager;
use Felloh::HttpClient;
use Felloh::Error;
use Felloh::Paginator;
use Felloh::Webhooks;
use Felloh::Resource::Organisations;
use Felloh::Resource::Bookings;
use Felloh::Resource::BookingComponents;
use Felloh::Resource::Transactions;
use Felloh::Resource::Customers;
use Felloh::Resource::PaymentLinks;
use Felloh::Resource::Ecommerce;
use Felloh::Resource::Refunds;
use Felloh::Resource::Charges;
use Felloh::Resource::Chargebacks;
use Felloh::Resource::CreditNotes;
use Felloh::Resource::Suppliers;
use Felloh::Resource::Beneficiaries;
use Felloh::Resource::Disbursements;
use Felloh::Resource::Ledger;
use Felloh::Resource::Batches;
use Felloh::Resource::ApiKeys;
use Felloh::Resource::Audit;
use Felloh::Resource::Aisp;
use Felloh::Resource::ScheduledPayments;
use Felloh::Resource::Enums;

sub new {
    my ($class, %config) = @_;

    die "public_key is required"  unless $config{public_key};
    die "private_key is required" unless $config{private_key};

    my $base_url = $config{base_url} // 'https://api.felloh.com';

    my $token_manager = Felloh::TokenManager->new(
        public_key           => $config{public_key},
        private_key          => $config{private_key},
        base_url             => $base_url,
        token_refresh_buffer => $config{token_refresh_buffer} // 60,
    );

    my $http = Felloh::HttpClient->new(
        token_manager => $token_manager,
        base_url      => $base_url,
        timeout       => ($config{timeout} // 30000) / 1000,
        max_retries   => $config{max_retries} // 2,
        logger        => $config{logger},
    );

    my $self = bless {}, $class;

    $self->{organisations}      = Felloh::Resource::Organisations->new(http => $http);
    $self->{bookings}           = Felloh::Resource::Bookings->new(http => $http);
    $self->{booking_components} = Felloh::Resource::BookingComponents->new(http => $http);
    $self->{transactions}       = Felloh::Resource::Transactions->new(http => $http);
    $self->{customers}          = Felloh::Resource::Customers->new(http => $http);
    $self->{payment_links}      = Felloh::Resource::PaymentLinks->new(http => $http);
    $self->{ecommerce}          = Felloh::Resource::Ecommerce->new(http => $http);
    $self->{refunds}            = Felloh::Resource::Refunds->new(http => $http);
    $self->{charges}            = Felloh::Resource::Charges->new(http => $http);
    $self->{chargebacks}        = Felloh::Resource::Chargebacks->new(http => $http);
    $self->{credit_notes}       = Felloh::Resource::CreditNotes->new(http => $http);
    $self->{suppliers}          = Felloh::Resource::Suppliers->new(http => $http);
    $self->{beneficiaries}      = Felloh::Resource::Beneficiaries->new(http => $http);
    $self->{disbursements}      = Felloh::Resource::Disbursements->new(http => $http);
    $self->{ledger}             = Felloh::Resource::Ledger->new(http => $http);
    $self->{batches}            = Felloh::Resource::Batches->new(http => $http);
    $self->{api_keys}           = Felloh::Resource::ApiKeys->new(http => $http);
    $self->{audit}              = Felloh::Resource::Audit->new(http => $http);
    $self->{aisp}               = Felloh::Resource::Aisp->new(http => $http);
    $self->{scheduled_payments} = Felloh::Resource::ScheduledPayments->new(http => $http);
    $self->{enums}              = Felloh::Resource::Enums->new(http => $http);

    return $self;
}

sub organisations      { $_[0]->{organisations} }
sub bookings           { $_[0]->{bookings} }
sub booking_components { $_[0]->{booking_components} }
sub transactions       { $_[0]->{transactions} }
sub customers          { $_[0]->{customers} }
sub payment_links      { $_[0]->{payment_links} }
sub ecommerce          { $_[0]->{ecommerce} }
sub refunds            { $_[0]->{refunds} }
sub charges            { $_[0]->{charges} }
sub chargebacks        { $_[0]->{chargebacks} }
sub credit_notes       { $_[0]->{credit_notes} }
sub suppliers          { $_[0]->{suppliers} }
sub beneficiaries      { $_[0]->{beneficiaries} }
sub disbursements      { $_[0]->{disbursements} }
sub ledger             { $_[0]->{ledger} }
sub batches            { $_[0]->{batches} }
sub api_keys           { $_[0]->{api_keys} }
sub audit              { $_[0]->{audit} }
sub aisp               { $_[0]->{aisp} }
sub scheduled_payments { $_[0]->{scheduled_payments} }
sub enums              { $_[0]->{enums} }

1;

__END__

=head1 NAME

Felloh::Client - Official Perl SDK for the Felloh payment API

=head1 SYNOPSIS

    use Felloh::Client;

    my $felloh = Felloh::Client->new(
        public_key  => 'your-public-key',
        private_key => 'your-private-key',
    );

    # List organisations
    my $response = $felloh->organisations->list();

    # List bookings with pagination
    my $bookings = $felloh->bookings->list(
        organisation => 'org-uuid',
        take         => 10,
    );

    # Auto-paginate through all bookings
    my $all = $felloh->bookings->list_all(
        organisation => 'org-uuid',
    )->all();

=head1 DESCRIPTION

Official Perl SDK for the Felloh payment API. Provides access to all
Felloh API resources including bookings, transactions, payment links,
ecommerce sessions, refunds, and more.

=cut
