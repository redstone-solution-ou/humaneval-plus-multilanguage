package Solution;

use strict;
use warnings;

use Math::BigInt;

# do_algebra($operators, $operands)
#
# Given two array references, $operators and $operands: the first holds basic
# algebra operations (as strings), and the second holds integers. Use the two
# lists to build the algebraic expression, and return the value of this
# expression as a Math::BigInt (the value may not fit in a native integer).
#
# The basic algebra operations:
#   Addition       ( '+' )
#   Subtraction    ( '-' )
#   Multiplication ( '*' )
#   Floor division ( '//' )
#   Exponentiation ( '**' )
#
# The usual precedence applies: '**' binds tightest and is right-associative,
# then come '*' and '//', then '+' and '-', which are all left-associative.
# Note that '//' means floor division here, not Perl's defined-or.
#
# Example:
#   my $operators = ['+', '*', '-'];
#   my $operands  = [2, 3, 4, 5];
#   # result = 2 + 3 * 4 - 5
#   do_algebra($operators, $operands);    # => 9
#
# Notes:
#   - The length of @$operators is equal to the length of @$operands minus one.
#   - @$operands holds non-negative integers.
#   - @$operators has at least one operator, and @$operands has at least two
#     operands.
sub do_algebra {
    my ($operators, $operands) = @_;
    die "not implemented\n";
}

1;
