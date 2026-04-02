# Felloh::Client

[![CI](https://github.com/felloh-org/pearl-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/felloh-org/pearl-sdk/actions/workflows/ci.yml)
[![CPAN](https://img.shields.io/cpan/v/Felloh-Client)](https://metacpan.org/pod/Felloh::Client)

Official Perl SDK for the [Felloh](https://www.felloh.com) payments API.

[API Documentation](https://developers.felloh.com) | [GitHub](https://github.com/felloh-org/pearl-sdk)

## Installation

```sh
cpanm Felloh::Client
```

Requires Perl 5.20 or later.

## Quick Start

```perl
use Felloh::Client;

my $client = Felloh::Client->new(
    public_key  => $ENV{FELLOH_PUBLIC_KEY},
    private_key => $ENV{FELLOH_PRIVATE_KEY},
);

my $bookings = $client->bookings->list(
    organisation => 'your-org-id',
);
print $bookings->{data}[0]{booking_reference};
```

## Configuration

```perl
my $client = Felloh::Client->new(
    public_key           => 'your-public-key',      # required
    private_key          => 'your-private-key',      # required
    base_url             => 'https://api.felloh.com', # optional, default shown
    timeout              => 30000,                    # optional, request timeout in ms
    max_retries          => 2,                        # optional, retries on 5xx/network errors
    token_refresh_buffer => 60,                       # optional, seconds before expiry to refresh token
    logger               => sub {                     # optional, called after every request
        my ($entry) = @_;
        printf "%s %s %s %dms\n",
            $entry->{method}, $entry->{url}, $entry->{status_code}, $entry->{duration_ms};
    },
);
```

## Usage

### Bookings

```perl
# List (with filters)
my $bookings = $client->bookings->list(
    organisation => 'org-id',
    keyword      => 'james@example.com',
    take         => 20,
);

# Auto-paginate (collect all)
my $all = $client->bookings->list_all(organisation => 'org-id')->all();

# Auto-paginate (iterate one by one)
$client->bookings->list_all(organisation => 'org-id')->each(sub {
    my ($booking) = @_;
    print $booking->{id}, "\n";
});

# Get single
my $booking = $client->bookings->get('booking-id');

# Create
my $created = $client->bookings->create(
    organisation      => 'org-id',
    booking_reference => 'REF-001',
    customer_name     => 'James Dean',
    email             => 'james@example.com',
    currency          => 'GBX',
    gross_amount      => 100000,  # amounts in lowest denomination (pence)
);

# Update
$client->bookings->update('booking-id', customer_name => 'Jane Dean');

# Delete
$client->bookings->delete('booking-id');
```

### Transactions

```perl
# List with filters
my $transactions = $client->transactions->list(
    organisation => 'org-id',
    statuses     => ['COMPLETE'],
    date_from    => '2024-01-01',
    date_to      => '2024-12-31',
);

# Refund
$client->transactions->refund('transaction-id', amount => 5000);

# Complete pre-auth
$client->transactions->complete('transaction-id');

# Reverse pre-auth
$client->transactions->reverse('transaction-id');

# Re-assign to different booking
$client->transactions->reassign('transaction-id', booking_id => 'booking-id');
```

### Payment Links

```perl
my $link = $client->payment_links->create(
    customer_name => 'John Doe',
    email         => 'john@example.com',
    organisation  => 'org-id',
    amount        => 50000,
    type          => 'CARD',
);
```

### Customers

```perl
my $customer = $client->customers->create(
    organisation  => 'org-id',
    customer_name => 'Jane Smith',
    email         => 'jane@example.com',
    address_1     => '123 High Street',
    city          => 'London',
    county        => 'Greater London',
    post_code     => 'SW1A 1AA',
);
```

### All Resources

| Resource | Accessor |
|---|---|
| Organisations | `$client->organisations` |
| Bookings | `$client->bookings` |
| Booking Components | `$client->booking_components` |
| Transactions | `$client->transactions` |
| Customers | `$client->customers` |
| Payment Links | `$client->payment_links` |
| Ecommerce | `$client->ecommerce` |
| Refunds | `$client->refunds` |
| Charges | `$client->charges` |
| Chargebacks | `$client->chargebacks` |
| Credit Notes | `$client->credit_notes` |
| Suppliers | `$client->suppliers` |
| Beneficiaries | `$client->beneficiaries` |
| Disbursements | `$client->disbursements` |
| Ledger | `$client->ledger` |
| Acquirer Settlement | `$client->batches` |
| API Keys | `$client->api_keys` |
| Audit | `$client->audit` |
| AISP | `$client->aisp` |
| Scheduled Payments | `$client->scheduled_payments` |
| Enums | `$client->enums` |

## Pagination

All list endpoints support manual pagination via `skip` and `take` parameters:

```perl
my $page = $client->bookings->list(organisation => 'org-id', skip => 0, take => 20);
print $page->{meta}{count};  # total count
```

Most resources also provide a `list_all()` method that returns a paginator for automatic pagination:

```perl
# Collect all into an array ref
my $all = $client->bookings->list_all(organisation => 'org-id')->all();

# Or iterate one by one
$client->bookings->list_all(organisation => 'org-id')->each(sub {
    my ($booking) = @_;
    print $booking->{id}, "\n";
});
```

## Webhook Verification

```perl
use Felloh::Webhooks qw(verify_webhook_signature assert_webhook_signature);

# Returns boolean
my $is_valid = verify_webhook_signature(
    payload   => $raw_request_body,
    signature => $request_headers->{'x-signature'},
    secret    => 'your-webhook-secret',
);

# Or die on failure
assert_webhook_signature(
    payload   => $raw_request_body,
    signature => $request_headers->{'x-signature'},
    secret    => 'your-webhook-secret',
);
```

## Error Handling

The SDK throws typed error objects for different HTTP status codes:

```perl
use Felloh::Error;

eval {
    $client->bookings->get('non-existent');
};
if (my $err = $@) {
    if ($err->isa('Felloh::Error::NotFound')) {
        print "Booking not found\n";
    }
    if ($err->isa('Felloh::Error')) {
        print $err->status_code, "\n";  # HTTP status code
        print $err->errors, "\n";       # API error details
        print $err->request_id, "\n";   # request ID for debugging
    }
}
```

| Error Class | Status Code |
|---|---|
| `Felloh::Error::Authentication` | 401 |
| `Felloh::Error::Forbidden` | 403 |
| `Felloh::Error::NotFound` | 404 |
| `Felloh::Error::Validation` | 422 |
| `Felloh::Error::RateLimit` | 429 |
| `Felloh::Error::Server` | 5xx |
| `Felloh::Error::Network` | Network failures |

## Logging

Pass a `logger` callback to observe every HTTP request:

```perl
my $client = Felloh::Client->new(
    public_key  => '...',
    private_key => '...',
    logger      => sub {
        my ($entry) = @_;
        printf "%s %s -> %s (%dms)\n",
            $entry->{method}, $entry->{url},
            $entry->{status_code}, $entry->{duration_ms};
    },
);
```

Each log entry includes `method`, `url`, `status_code`, `duration_ms`, and `attempt` (retry count).

## Token Management

The SDK automatically handles JWT token acquisition and refresh. Tokens are cached and proactively refreshed before expiry. No manual token management is needed.

## Development

```sh
# Install dependencies
cpanm --installdeps .

# Run unit tests
prove -l t/unit/ t/resources/

# Run integration tests (requires sandbox credentials)
FELLOH_PUBLIC_KEY=... FELLOH_PRIVATE_KEY=... prove -l t/integration/

# Build distribution
perl Makefile.PL && make && make dist
```

## Other SDKs

- [Node.js SDK](https://github.com/felloh-org/node-sdk) - `npm install @felloh-org/node-sdk`
- [Python SDK](https://github.com/felloh-org/python-sdk) - `pip install felloh`
- [PHP SDK](https://github.com/felloh-org/php-sdk) - `composer require felloh/php-sdk`
- [C# SDK](https://github.com/felloh-org/csharp-sdk) - `dotnet add package Felloh`

## License

MIT - see [LICENSE](LICENSE) for details.
