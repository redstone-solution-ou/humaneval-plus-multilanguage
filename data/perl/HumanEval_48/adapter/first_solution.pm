package Solution;

use strict;
use warnings;

# is_palindrome($text)
#
# Checks if the given string is a palindrome, that is, if it reads the same
# forwards and backwards. Returns a true value if it is, and a false value
# otherwise.
#
#   is_palindrome("")       # true
#   is_palindrome("aba")    # true
#   is_palindrome("aaaaa")  # true
#   is_palindrome("zbcd")   # false
sub is_palindrome {
    my ($text) = @_;
    return $text eq reverse($text) ? !!1 : !!0 if length($text) < 2;
    my $reversed = reverse $text;
    return $text eq $reversed;
}

1;
