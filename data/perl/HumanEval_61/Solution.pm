package Solution;

use strict;
use warnings;

# correct_bracketing($brackets)
#
# $brackets is a string of "(" and ")".
# Returns true if every opening bracket has a corresponding closing bracket,
# and false otherwise.
#
#   correct_bracketing("(")        # false
#   correct_bracketing("()")       # true
#   correct_bracketing("(()())")   # true
#   correct_bracketing(")(()")     # false
sub correct_bracketing {
    my ($brackets) = @_;
    my $depth = 0;
    for my $char (split //, $brackets) {
        $depth += $char eq '(' ? 1 : -1;
        return !!0 if $depth < 0;
    }
    return $depth == 0;
}

1;
