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

    # A nested bracket exists exactly when "[[]]" is a subsequence.
    my @wanted = ('[', '[', ']', ']');
    my $pos = 0;
    for my $bracket (@wanted) {
        my $found = index($string, $bracket, $pos);
        return !!0 if $found < 0;
        $pos = $found + 1;
    }
    return !!1;
}

1;
