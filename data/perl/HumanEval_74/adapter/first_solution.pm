package Solution;

use strict;
use warnings;

# total_match($lst1, $lst2)
#
# Accepts two references to arrays of strings and returns the array reference
# whose strings have the smaller total number of characters.
#
# If the two lists have the same total number of characters, returns the first
# list.
#
# The strings are decoded character strings and may hold non-ASCII text: a
# character is a Unicode code point, not a byte or a UTF-16 unit.
#
# Examples:
#   total_match([], [])                                               # => []
#   total_match(['hi', 'admin'], ['hI', 'Hi'])                        # => ['hI', 'Hi']
#   total_match(['hi', 'admin'], ['hi', 'hi', 'admin', 'project'])    # => ['hi', 'admin']
#   total_match(['hi', 'admin'], ['hI', 'hi', 'hi'])                  # => ['hI', 'hi', 'hi']
#   total_match(['4'], ['1', '2', '3', '4', '5'])                     # => ['4']
sub total_match {
    my ($lst1, $lst2) = @_;
    return _total_length($lst1) <= _total_length($lst2) ? $lst1 : $lst2;
}

# Total number of characters in all the strings of an array reference.
sub _total_length {
    my ($strings) = @_;
    my $total = 0;
    $total += length($_) for @$strings;
    return $total;
}

1;
