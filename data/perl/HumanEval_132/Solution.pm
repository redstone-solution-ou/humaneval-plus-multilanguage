package Solution;

use strict;
use warnings;

# is_nested($string)
#
# Takes a string that contains only square brackets.
# Returns true if and only if there is a valid subsequence of brackets
# in which at least one bracket is nested, and false otherwise.
#
#   is_nested('[[]]')          # => true
#   is_nested('[]]]]]]][[[[[]')  # => false
#   is_nested('[][]')          # => false
#   is_nested('[]')            # => false
#   is_nested('[[][]]')        # => true
#   is_nested('[[]][[')        # => true
sub is_nested {
    my ($string) = @_;

    # A subsequence keeps the order of the brackets, but they need not be
    # adjacent. A valid subsequence with a nested bracket holds '[[]]', so
    # the answer is true exactly when '[[]]' is a subsequence of the string:
    # two opening brackets, then two closing brackets.
    return $string =~ /\[.*\[.*\].*\]/s ? !!1 : !!0;
}

1;
