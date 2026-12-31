package Solution;

use strict;
use warnings;
use feature 'signatures';

# Returns true if all parentheses in the string are balanced.
sub _is_balanced ($s) {
    my $depth = 0;
    for my $char (split //, $s) {
        $depth += $char eq '(' ? 1 : -1;
        return 0 if $depth < 0;
    }
    return $depth == 0;
}

# match_parens($lst)
#
# You are given a reference to an array of two strings, both strings consist
# of open parentheses '(' or close parentheses ')' only.
# Your job is to check if it is possible to concatenate the two strings in
# some order, that the resulting string will be good.
# A string S is considered to be good if and only if all parentheses in S
# are balanced. For example: the string '(())()' is good, while the string
# '())' is not.
# Return 'Yes' if there's a way to make a good string, and return 'No'
# otherwise.
#
# Examples:
#
#   match_parens(['()(', ')'])    # returns 'Yes'
#   match_parens([')', ')'])      # returns 'No'
sub match_parens ($lst) {
    my ($first, $second) = @$lst;
    return _is_balanced($first . $second) || _is_balanced($second . $first)
        ? 'Yes'
        : 'No';
}

1;
