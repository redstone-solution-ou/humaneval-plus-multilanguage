package Solution;

use strict;
use warnings;
use feature qw(signatures unicode_strings);

# Swaps the case of one character if it is a letter with case.
sub _swap_case ($ch) {
    return $ch    if $ch !~ /\p{L}/;
    return lc $ch if $ch =~ /\p{Uppercase}/;
    return uc $ch if $ch =~ /\p{Lowercase}/;
    return $ch;
}

# solve($s)
#
# Takes a string $s and returns a new string.
#
# If $s contains at least one letter, the case of each letter is swapped
# (lowercase to uppercase, and uppercase to lowercase), and every other
# character is kept as it is.
# If $s contains no letters, the string is returned reversed.
#
# $s is a string of characters: each character is a Unicode code point, not a
# byte or a UTF-16 unit, and the string can contain non-ASCII text. A letter is
# any character that matches \p{L}. A letter that is neither uppercase nor
# lowercase (for example a CJK ideograph) still counts as a letter, and stays
# unchanged. Case is swapped one character at a time with the full Unicode
# mappings, so one letter can become several characters ("\x{DF}" becomes "SS").
#
# Examples:
#   solve('1234')   # returns '4321'
#   solve('ab')     # returns 'AB'
#   solve('#a@C')   # returns '#A@c'
sub solve ($s) {
    return scalar reverse $s if $s !~ /\p{L}/;
    return join '', map { _swap_case($_) } split //, $s;
}

1;
