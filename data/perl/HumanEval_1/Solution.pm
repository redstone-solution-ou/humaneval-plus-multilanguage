package Solution;

use strict;
use warnings;

# separate_paren_groups($paren_string)
#
# The input is a string containing multiple groups of nested parentheses.
# Separate those groups into separate strings and return a reference to an
# array of those strings, in order.
#
# Separate groups are balanced (each open parenthesis is properly closed) and
# not nested within each other. Ignore any spaces in the input string.
#
#   separate_paren_groups('( ) (( )) (( )( ))')
#   # returns ['()', '(())', '(()())']
sub separate_paren_groups {
    my ($paren_string) = @_;
    my @groups;
    my $current = '';
    my $depth   = 0;

    for my $char (split //, $paren_string) {
        if ($char eq '(') {
            $depth++;
            $current .= $char;
        }
        elsif ($char eq ')') {
            $depth--;
            $current .= $char;
            if ($depth == 0) {
                push @groups, $current;
                $current = '';
            }
        }
    }

    return \@groups;
}

1;
