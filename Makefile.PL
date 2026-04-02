use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME             => 'Felloh::Client',
    VERSION_FROM     => 'lib/Felloh/Client.pm',
    ABSTRACT         => 'Official Perl SDK for the Felloh payment API',
    AUTHOR           => 'Felloh <support@felloh.com>',
    LICENSE          => 'mit',
    MIN_PERL_VERSION => '5.020',
    PREREQ_PM        => {
        'HTTP::Tiny'     => '0.076',
        'JSON::PP'       => '4.00',
        'MIME::Base64'   => '3.15',
        'Digest::SHA'    => '6.00',
        'Time::HiRes'    => '1.9764',
        'Carp'           => '0',
        'Scalar::Util'   => '0',
    },
    TEST_REQUIRES => {
        'Test::More'      => '0.98',
        'Test::Exception' => '0.43',
        'Test::Deep'      => '1.130',
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        resources   => {
            repository => {
                type => 'git',
                url  => 'https://github.com/felloh-org/pearl-sdk.git',
                web  => 'https://github.com/felloh-org/pearl-sdk',
            },
            bugtracker => {
                web => 'https://github.com/felloh-org/pearl-sdk/issues',
            },
        },
    },
    test => { TESTS => 't/unit/*.t t/resources/*.t' },
);
