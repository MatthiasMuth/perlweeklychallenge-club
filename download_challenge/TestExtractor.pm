#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       The Test Data Extraction Machine (tm).
#
#       Perl solution by Matthias Muth.
#

use strict;
use warnings;
use feature 'say';
use feature 'signatures';
no warnings 'experimental::signatures';

package TestExtractor;
use Exporter 'import';
our @EXPORT = qw(
    run_tests
    run_tests_for_subs
    $verbose %options vprint vsay
    %debug dprint dsay
    done_testing
    pp carp croak
    pp_quoted
);

use Data::Dump qw( pp );
use Getopt::Long;
use Cwd qw( abs_path );
use File::Basename;
use Scalar::Util qw( looks_like_number );
use List::Util qw( any all );
use Carp;
use Test2::V0 qw( -no_srand );
use Carp;
no warnings 'experimental::signatures';

use Verbose;
use Dsay;

my $local_tests;	# Tests read from main's __DATA__ section.
                        # Sort of 'memoizing' those tests, so we won't need to
                        # read *DATA more than once.

sub extract_and_run_tests( $sub_name ) {

    $| = 1;

    GetOptions(
        "v|verbose!" => \$verbose,
        "g|generate!" => \$options{GENERATE},
    ) or do { say "usage!"; exit 2 };

    # 'Local' tests are read from main's __DATA__ section.
    # We are sort of 'memoizing' those tests, so we won't need to read *DATA
    # more than once.
    # Local tests are not linked to any task number (1 or 2).
    # We also won't get back a task description.
    ( undef, $local_tests ) = read_task( *::DATA, undef )
        if ! $local_tests && fileno *::DATA;

    # For extracting the tests from the challenge description, first get the
    # challenge number and the task number (1 or 2) from the script's path.
    my $dir = dirname abs_path $0;
    my ( $challenge, $task ) =
        abs_path( $0 ) =~ m{challenge-(\d+) .* (\d+)[^[/\\]*$}x;
    unless ( $challenge && $task ) {
        say STDERR "ERROR: ",
            "Cannot determine challenge number or task number. Exiting.";
        exit 1;
    }

    my ( $task_title, $task_description ) =
        read_task( "$dir/challenge-${challenge}.txt", $task );
        # vsay $task_title;

    vsay pp $task_description;

    my @tests = (
        $local_tests      ? extract_tests( $local_tests )      : (),
        $task_description ? extract_tests( $task_description ) : (),
    );
    # vsay pp( @tests );

    # If the name of the subroutine to call is not given as a parameter, we
    # generate it from the task title.
    ( $sub_name //= lc $task_title ) =~ s/\W+/_/g;
    my $sub = \&{"::$sub_name"};

    my $n_failures = 0;

    my @generated_code;
    for ( @tests ) {
        my @input_params =
            @{$_->{INPUT}} == 1
            ? ( ref $_->{INPUT}[0] eq 'ARRAY'
                && ! grep( ref $_, @{$_->{INPUT}[0]} ) )
                ? @{$_->{INPUT}[0]}
                : $_->{INPUT}[0]
            : @{$_->{INPUT}};
        my $expected = $_->{OUTPUT};
        my $diag =
            "$sub_name( " . pp( @input_params ) . " ) "
            . ( ( @$expected == 1 && $expected->[0] =~ /^(?:(true)|false)/ )
                ? "is $expected->[0]"
                : ( "== " . pp( @{$_->{OUTPUT}} ) ) );

        my $name = "$_->{TEST}";
        $name .= ": $diag"
            if $_->{TEST} =~ /^(Test|Example)(?:\s+\d+)?$/;
        $diag = "test: $diag";

        if ( @$expected == 1 && $expected->[0] =~ /^(?:(true)|false)/ ) {
            # push @test_calls, join( " ",
            if ( $options{GENERATE} ) {
                push @generated_code, join( "",
                    "ok", $1 ? "" : " !",
                        " $sub_name( ",
                            join( ", ", map( pp( $_ ), @input_params ) ),
                            " ),\n",
                        "    '$name'",
                        defined $diag ? ",\n    '$diag'" : "", ";"
                    );
            }
            else {
                my @output = $sub->( @input_params );
                ok $1 ? $output[0] : ! $output[0], $name, $diag // ()
                    or ++$n_failures;
            }
        }
        else {
            if ( $options{GENERATE} ) {
                push @generated_code, join( "",
                    "is [ $sub_name( ",
                            join( ", ", map( pp( $_ ), @input_params ) ),
                            " ) ], [ ", map( pp( $_ ), @$expected ), " ],\n",
                        "    '$name'",
                        defined $diag ? ",\n    '$diag'" : "", ";"
                    );
            }
            else {
                my @output = $sub->( @input_params );
                is \@output, $expected, $name, $diag // ()
                    or ++$n_failures;
            }
        }

        # vsay "";

    }
    if ( @generated_code ) {
        say $_
            for (
                "use Test2::V0 qw( -no_srand );",
                @generated_code,
                "done_testing;",
            );
    };

    return $n_failures;
}

sub generate_tests( $sub_name, @tests ) {
    local $d_area = "tests";
    vsay "generate_tests( '$sub_name', ", pp( @tests ), " )";
    my ( @generated_code, @generated_test_cases );

    my $result_is_array =
        ! $tests[0] || any { scalar $_->{OUTPUT}->@* > 1 } @tests;

    my %messages_given;
    for ( @tests ) {

        $_->{INPUT} or do {
            my $message =
                join "", "WARNING: ",
                    "Cannot determine input parameters",
                    $_->{TEST} ? " for test '$_->{TEST}'" : "", ".";
            say STDERR $message
                unless $messages_given{$message};
            $messages_given{$message} = 1;
        };
        # Cases for input parameters:
        # - Single scalar => single parameter.
        # - Single array ref, containing only scalars => extend parameters.
        # - Single array ref, containing refs => pass the array ref.
        # - Multiple values => multiple parameters.
        my @input_params =
            exists $_->{INPUT}
            ? @{$_->{INPUT}} == 1
                ? ( ref $_->{INPUT}[0] eq 'ARRAY'
                    && ! grep( ref $_, @{$_->{INPUT}[0]} ) )
                    ? @{$_->{INPUT}[0]}
                    : $_->{INPUT}[0]
                : @{$_->{INPUT}}
            : ();
        %debug and dsay "  input_params: ", pp( @input_params );

        $_->{OUTPUT} or do {
            my $message =
                join "", "WARNING: ",
                    "Cannot determine expected output",
                    $_->{TEST} ? " for test '$_->{TEST}'" : "", ".";
            say STDERR $message
                unless $messages_given{$message};
            $messages_given{$message} = 1;
        };

        my $expected = $_->{OUTPUT} // [ "..." ];
        my $test_entry =
            "[ "
                . " [ " . join( ", ", map( pp( $_ ), @input_params ) )
                . " ] "
            . ( @$expected == 1
                ? ( looks_like_number( $expected->[0] )
                        ? "== $expected->[0]" :
                    $expected->[0] =~ /^(?:(true)|false)/
                        ? "is $expected->[0]"
                        : ( "eq " . pp( $expected->[0] ) ) )
                : ( "=> " . pp( @{$_->{OUTPUT}} ) ) );
        my $diag =
            "$sub_name( "
                . join( ", ", map( pp( $_ ), @input_params ) )
                . " ) "
            . ( @$expected == 1
                ? ( looks_like_number( $expected->[0] )
                        ? "== $expected->[0]" :
                    $expected->[0] =~ /^(?:(true)|false)/
                        ? "is $expected->[0]"
                        : ( "eq " . pp( $expected->[0] ) ) )
                : ( " => " . pp( @{$_->{OUTPUT}} ) ) );

        my $name = "$_->{TEST}";
        $name .= ": $diag"
            if $_->{TEST} =~ /^(Test|Example)(?:\s+\d+)?$/;
        $diag = "test: $diag";

        if ( @$expected == 1 && $expected->[0] =~ /^(?:(true)|false)/ ) {
            push @generated_code, join "",
                "is $sub_name( ",
		    join( ", ", map( pp( $_ ), @input_params ) ),
                " ), ", uc( substr $expected->[0], 0, 1 ), ",\n",
                "    '$name'",
                # defined $diag ? ",\n    '$diag'" : "",
                ";";
        }
        else {
            push @generated_code, join "",
                $result_is_array
                ? ( "is [ $sub_name( ",
                    join( ", ", map( pp( $_ ), @input_params ) ),
                    " ) ], [ ",
                    join( ", ", map( pp( $_ ), @$expected ) ), " ],\n", )
                : ( "is $sub_name( ",
                    join( ", ", map( pp( $_ ), @input_params ) ),
                    " ), ",
                    join( ", ", map( pp( $_ ), @$expected ) ), ",\n", ),
                    "    '$name'",
                # defined $diag ? ",\n    '$diag'" : "",
                ";";
        }
    }
    my $generated_tests = join "\n",
        "use Test2::V0 qw( -no_srand );",
        "",
        @generated_code,
        "",
        "done_testing;";
    %debug and dsay pp $generated_tests;
    return $generated_tests;
}

sub run_tests( @sub_names ) {
    my $n_failures = 0;
    my $add_newline = 0;
    for my $sub ( @sub_names ? @sub_names : ( undef ) ) {
        $add_newline ? say "" : ( $add_newline = 1 );
        say "Running tests for '$sub':"
            if $sub;
        $n_failures += extract_and_run_tests( $sub );
    }
    done_testing;
    return $n_failures == 0;
}

sub read_task( $fd_or_filename, $wanted_task = undef ) {
    local $d_area = "task";

    my $fd;
    if ( ref \$fd_or_filename eq 'SCALAR' ) {
        open $fd, "<", $fd_or_filename
            or die "ERROR: cannot open '$fd_or_filename': $!\n";
    }
    else {
        # non-SCALARs, like __DATA__ GLOB.
        $fd = $fd_or_filename;
    }

    my ( $task, $task_title, $task_text ) = ( -1, undef );
    while ( <$fd> ) {
        /^Task (\d+):\s*(.*?)\s*$/ and do {
            $task = $1;
            $task_title = $2
                if $wanted_task && $task == $wanted_task;
            next;
        };

        next
            if $wanted_task && $task != $wanted_task;

        $task_text .= $_;
        %debug and dsay "task text added:", pp $task_text;
    }

    return $task_title, $task_text;
}

# These regular expressions are used for extracting input or output
# test data.
my $var_name      = qr/ [\@\$]\w+ /x;
my $q_string      = qr/ ' (?: [^'\\]++  | \\. )* ' /x;
my $qq_string     = qr/ " (?: [^"\\]++  | \\. )* " /x;
my $qw_string     = qr/ qw\( (?: [^\\\)]++ | \\. )* \) /x;
my $number        = qr/ (?<![\w.]) [+-]?\d+(?:\.\d+)? (?![\w.]) /x;
my $literal       = qr/ $qq_string | $q_string | $qw_string
                        | $number | undef /x;
my $bracketed     = qr/ \[ [^\[]*? \] /xs;
my $parenthesized = qr/ \( [^\[]*? \) /xs;
my $entry         = qr/ $literal | $bracketed | $parenthesized /x;
my $list          = qr/ $entry (?: \s*,\s* $entry )* \s*,? /xs;

# The combination of what we expect as input or output data.
# Capture unparenthesized lists for special handling.
my $data_re = qr/ (?<lit>      $literal )
                | (?<br_list>     \[ \s* (?:$list)? \s* \] )
                | (?<par_list>    \( \s* (?:$list)? \s* \) )
                | (?<no_paren> $list ) /x;

sub extract_tests( $task_text ) {
    local $d_area = "tests";
    %debug and dsay "extract_tests( ", pp( $task_text ), " )";

    my @tests;
    my %messages_given;
    while ( $task_text =~
        /^((?:Example|Test).*?)\s*:?\s*$ .*?
            ^ \s* Input: \s* ( .*? ) \s*
            ^ \s* Out?put: \s* ( .*? ) \s*? (?=(?: ^$ | ^\S | \Z ))
        /xmsg )
    {
        my ( $test, $input, $output) = ( $1, $2, $3 );
        %debug and dsay "test:\n", pp $test;
        %debug and dsay "input:", pp $input;
        %debug and dsay "output:", pp $output;

        push @tests, { TEST => $test, OUTPUT => [] };

        # Check whether the Input: part contains any variable sigils.
        # If not, we try to convert '<Sequence of Words> = ...'
        # into '$sequence_of_words = ...'.
        # This is for specification like
        # Input: Year = 2024, Month = 4, Weekday of month = 3, day of week = 2
        unless ( $input =~ /[\$\@]\w+/ ) {
            if ( $input =~ s{(\w+?(?: \w+?)*?)(\s*=)}{
                    my ( $var_name, $equals ) = ( $1, $2 );
                    '$' . lc ( $var_name =~ s/ /_/gr ) . $equals;
                }eg )
            {
                my $message =
                    join "", "INFO ",
                        "No variables found in input specification.",
                        " Trying alternative input format.";
                say STDERR $message
                    unless $messages_given{$message};
                $messages_given{$message} = 1;
                %debug and dsay "changed \$input to '$input'";
            }
            else {
                my $message =
                    join "", "WARNING: ",
                        "Cannot determine any input variable names.",
                        " Using '\@input' instead.";
                say STDERR $message
                    unless $messages_given{$message};
                $messages_given{$message} = 1;
                $input = "\@input = $input";
            }
        }

        for ( $input, $output ) {
            %debug and dsay "processing '$_'";
            # To avoid misinterpretations of '@' or '$' within strings when the
            # data is 'eval'ed, we escape those characters.
            s< $qq_string >{
                %debug and dsay "\$&: '$&'";
                $& =~ s/\$/\\\$/gr =~ s/\@/\\\@/gr
            }xeg;

            # Replace qw(...) by a sequence of values, with parentheses.
            %debug and dsay "checking $_";
            %debug and dsay m<\bqw\(\s*(.*?)\s*\)> ? "found qw" : "no qw";
            s<\bqw\(\s*(.*?)\s*\)>{
                %debug and dsay "found qw( $1 )";
                "( " . join( ", ", map "'$_'", split " ", $1 ) . " )"
            }e;

            # We convert 'barewords' into quoted strings.
            # These patterns will be recognized, but skipped without
            # changing them:
            #  * 'Input:', 'Output:' at the beginning of the string,
            #  * recognized literals (including 'undef'),
            #  * variable names having a $ or @ sigil.
            # After we are sure it's none of those, we also check unquoted
            # 'grmblmx' (combinations of any letters, digits and '_')
            # and enclose them in single quotes.
            my $variable = qr/ [[\$\@] [a-z_][a-z0-9_]* \b /ix;
            my $grmblmx = qr/ \w+ /ix;
            %debug and dsay "\$_: ", pp $_;
            while ( / ^Input: | ^Output: | $literal | $variable
                    | ( $grmblmx ) /xg )
            {
                %debug and dsay "  \$&: ", pp $&;
                %debug and dsay "    ^CAPTURE: ", pp @{^CAPTURE};
                %debug and dsay "    \$1: ", pp $1;
                if ( $1 ) {
                    # Quote the unrecognized 'grmblmx' sequence.
                    %debug and dsay "    \$1 is <$1>";
                    my $p = pos();
                    substr $_, $p - length( $1 ), length( $1 ), "'$1'";
                    pos = $p + 2;
                }
            }

            # As all arrays will be stored as array references, we just
            # convert parentheses (...) to angle brackets [...].
            # s/\(/\[/g;
            # s/\)/\]/g;

            %debug and dsay "before adding commas: $_";
            # Add missing commas between literals.
            while ( /$literal/g ) {
                my $p = pos;
                s{\G \s+ ($literal)}{
                    $p += 2 + length($1);
                    ", $1"
                }xeg;
                pos = $p;
            }
            %debug and dsay "after adding commas: $_";
        }

        while ( $input =~ / ($var_name) \s* =? \s* ($data_re) /xg ) {

            # Experiment: remove outer parentheses, if present.
            my ( $var_name, $data ) = ( $1, $2 );
            %debug and dsay "var_name '$var_name', data ", pp $data;
            if ( $+{par_list} ) {
                %debug and dsay ":assign",
                    "experiment: remove outer parenthesis";
                %debug and dsay ":assign", "from: $data";
                $data =~ s/\((.*)\)/$1/;
                %debug and dsay ":assign", "  to: $data";
            }

            my $eval_string =
                ( $+{no_paren} || $+{par_list} ) ? "[ $data ]" : $data;
            %debug and dsay "input eval ", pp( $eval_string );
            push @{$tests[-1]{VARIABLE_NAMES}}, $var_name;
            push @{$tests[-1]{INPUT_SOURCE}}, $eval_string;
            push @{$tests[-1]{INPUT}}, eval( $eval_string );
        };

        sub no_yes { $_[0] ? "yes" : "no" }
        %debug and do {
            dsay "output: ", pp $output;
            dsay "output matches \$number: ", no_yes( $output =~ /$number/ );
            dsay "output matches \$literal ", no_yes( $output =~ /$literal/ );
            dsay "output matches \$data_re ", no_yes( $output =~ /$data_re/ );
            # dsay "pattern: ", pp qr/^\s* ($data_re) $/x;
            dsay "output matches pattern: ",
                no_yes( $output =~ /^\s* ($data_re) $/x );
        };

        while ( $output =~ /^\s* ($data_re) $/xg ) {
            %debug and dsay "output match for \$data_re: ", pp $1;
            # local $d_area = "assign";
            local $_ = $1;
            %debug and do {
                %debug and dsay "assigning output for $_";
                %debug and dsay "data_re found ", pp_hash %{^CAPTURE};
            };

            # Special case:  ( (1,2),(3,4),(5,6) )
            # should become: [1,2],[3,4],[5,6]
            # Experiment: remove outer parentheses if there are
            # parenthesized or bracketed objects inside.
            if ( $+{par_list} && /^ \( .* [([] /x ) {
                %debug and dsay "experiment: remove outer parenthesis";
                %debug and dsay "from: $_";
                s/\((.*)\)/$1/;
                %debug and dsay "REPLACE from $_";
                # vsay "found special case <$_>";
                s/\(/\[/g;
                s/\)/\]/g;
                %debug and dsay "          to $_";
                my $eval_string = $+{no_paren} ? "( $_ )" : $_;
                %debug and dsay
                    "output eval (list of lists) ", pp( $eval_string );
                push @{$tests[-1]{OUTPUT_SOURCE}}, $eval_string;
                push @{$tests[-1]{OUTPUT}}, eval( $eval_string );
                next;
            }

            # Special case:  (1,2),(3,4),(5,6)
            # should become: [1,2],[3,4],[5,6]
            if ( 1 || $+{no_paren} && /$parenthesized/ ) {
                %debug and dsay "REPLACE from $_";
                s<( '(?: [^'\\] | \\. )*' | "(?: [^"\\] | \\. )*" ) | ( [()] )>{
                    defined( $1 ) ? $1 : ( $2 eq '(' ? '[' : ']' )
                }xge;
                %debug and dsay "          to $_";
            }

            my $eval_string = $+{no_paren} ? "( $_ )" : $_;
            %debug and dsay "output eval ", pp( $eval_string );
            unless ( $_ eq '[]' ) {
                push @{$tests[-1]{OUTPUT_SOURCE}}, $eval_string;
                push @{$tests[-1]{OUTPUT}}, eval( $eval_string );
            }
        };
        %debug and dsay "test data after extraction:\n", pp $tests[-1]; 
    }

    unless ( @tests ) {
        # Try an alternative description format:
        # <input...> => <output...>
        my $n_examples = 0;
        while ( $task_text =~ /^( .*? ) \s* => \s* ( .* )$/xmg ) {
            # vsay pp @{^CAPTURE};
            push @tests, {
                TEST => "Example " . ++$n_examples,
                INPUT => [ split " ", $1 ],
                INPUT_SOURCE => "[ $1 ]",
                OUTPUT => [ $2 ],
                OUTPUT_SOURCE => "[ $2 ]",
                VARIABLE_NAMES => [ '@input' ],
            }
        }
        %debug and dsay "\@tests after alternative analysis: ", pp @tests; 
    }

    %debug and dsay " all tests: ", pp @tests; 
    return @tests;
}

use Data::Dump::Filtered qw( dump_filtered );

sub extract_literals( @data ) {
    return map /$literal/g, @data;
}

sub pp_quoted( $obj, $source //= "" ) {
    local $d_area = "quoted";
    %debug and dsay "pp_quoted( ", pp( $obj ), ", ", pp( $source ), " )";

    # Enumerate all literals, and tag them with their representation type.
    my @quote_types;
    for ( extract_literals( ref $source eq "ARRAY" ? $source->@* : $source ) ) {
        m/(?<q>   ' ) (?: [^'\\]*+  | \\. )* '
        | (?<q> " ) (?: [^"\\]*+  | \\. )* "
        | (?<q>   ) [+-]?\d+(?:\.\d+)? /x;
        push @quote_types, $+{q};
    }
    %debug and dsay "    quote types: ", pp @quote_types;

    my $i = 0;
    my $filter = sub ( $ctx, $obj ) {
        if ( $ctx->is_scalar ) {
            my $quote = $quote_types[ $i++ ];
            %debug and dsay "    filter: <$$obj> quote <$quote>";
            %debug and dsay "        returning $quote$$obj$quote";
            return { dump => "$quote$$obj$quote" };
        }
        # %debug and dsay "    unfiltered: ", pp $obj;
        return undef;
    };

    my $result = dump_filtered( $obj, $filter );
    %debug and dsay "pp_quoted returns '$result'";
    return $result;
}


1;
