package Solution;

use strict;
use warnings;

# is_palindrome($string)
#
# Test if the given string is a palindrome.
# Returns a true value if it is, and a false value otherwise.
sub is_palindrome {
    my ($string) = @_;
    return $string eq reverse($string);
}

# make_palindrome($string)
#
# Find the shortest palindrome that begins with the supplied string,
# and return it.
#
# The idea of the algorithm is simple:
#   - Find the longest suffix of the supplied string that is a palindrome.
#   - Append to the end of the string the reverse of the prefix that comes
#     before the palindromic suffix.
#
# Examples:
#   make_palindrome('')        # ''
#   make_palindrome('cat')     # 'catac'
#   make_palindrome('cata')    # 'catac'
sub make_palindrome {
    my ($string) = @_;
    my $start = 0;
    $start++ while !is_palindrome(substr($string, $start));
    my $suffix = reverse(substr($string, 0, $start));
    return $string . $suffix;
}

1;
