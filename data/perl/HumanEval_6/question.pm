package Solution;

use strict;
use warnings;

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
    die "not implemented\n";
}

1;
