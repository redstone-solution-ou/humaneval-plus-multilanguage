package Solution;

use strict;
use warnings;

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
    die "not implemented\n";
}

1;
