package Solution;

use strict;
use warnings;

# Returns the deepest level of nesting in a single group of parentheses.
sub _max_depth {
    my ($group) = @_;
    my ($depth, $max) = (0, 0);
    for my $char (split //, $group) {
        if ($char eq '(') {
            $depth++;
            $max = $depth if $depth > $max;
        }
        elsif ($char eq ')') {
            $depth--;
        }
    }
    return $max;
}

# parse_nested_parens($paren_string)
#
# $paren_string is a string that holds multiple groups of nested parentheses,
# separated by spaces. For each group, find the deepest level of nesting of
# the parentheses. Returns a reference to an array of these levels, in the
# order of the groups.
#
# For example, (()()) has a maximum of two levels of nesting, while ((()))
# has three.
#
#   parse_nested_parens('(()()) ((())) () ((())()())')   # [2, 3, 1, 3]
#
sub parse_nested_parens {
    my ($paren_string) = @_;
    return [ map { _max_depth($_) } grep { length } split / /, $paren_string ];
}

1;
