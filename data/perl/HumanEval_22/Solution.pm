package Solution;

use strict;
use warnings;

use B ();

# True if the scalar holds a native integer: it has an integer value, and it
# is not a string, a boolean (which also has a string value) or a float.
sub _is_integer {
    my ($ref) = @_;
    return 0 if !defined $$ref || ref $$ref;
    my $flags = B::svref_2object($ref)->FLAGS;
    return 0 if $flags & (B::SVf_POK() | B::SVf_NOK());
    return $flags & B::SVf_IOK() ? 1 : 0;
}

# filter_integers($values)
#
# Takes a reference to an array of arbitrary Perl values and returns a
# reference to a new array with only the integers, in their original order.
#
# Only native integer scalars count as integers. Strings (even those that
# look like integers, such as "5"), floating-point numbers (even those with
# an integral value, such as 3.0), booleans (!!1, !!0), undef and references
# are all left out. Nested arrays and hashes are not searched.
#
#   filter_integers(['a', 3.14, 5])              # returns [5]
#   filter_integers([1, 2, 3, 'abc', {}, []])    # returns [1, 2, 3]
#
sub filter_integers {
    my ($values) = @_;
    return [ grep { _is_integer(\$_) } @$values ];
}

1;
