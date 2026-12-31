package Solution;

use strict;
use warnings;

# correct_bracketing($brackets)
#
# $brackets is a string of "<" and ">".
# Returns a true value if every opening bracket has a corresponding closing
# bracket, and a false value otherwise.
#
#   correct_bracketing("<")       # false
#   correct_bracketing("<>")      # true
#   correct_bracketing("<<><>>")  # true
#   correct_bracketing("><<>")    # false
sub correct_bracketing {
    my ($brackets) = @_;
    my $depth = 0;
    for my $char (split //, $brackets) {
        if ($char eq '<') {
            $depth++;
        }
        elsif ($char eq '>') {
            $depth--;
            return !!0 if $depth < 0;
        }
    }
    return $depth == 0;
}

1;
