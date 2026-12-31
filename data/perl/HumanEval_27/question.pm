package Solution;

use strict;
use warnings;
use feature 'unicode_strings';

# flip_case($string)
#
# For a given string, flip lowercase characters to uppercase and uppercase
# to lowercase. Returns the new string.
#
#     flip_case('Hello')    # returns 'hELLO'
#
# The string is a string of characters: each character is a Unicode code
# point, not a byte or a UTF-16 unit. The text can be non-ASCII:
#
#   - Uppercase and lowercase are the Unicode properties of these names. All
#     other characters, titlecase letters included, stay unchanged.
#   - The full Unicode case mappings apply, so one character can become
#     several: flip_case("Stra\x{DF}e") returns 'sTRASSE'.
#   - A capital sigma (U+03A3) becomes a final sigma (U+03C2) at the end of a
#     word (the Final_Sigma condition of Unicode), and U+03C3 elsewhere.
sub flip_case {
    my ($string) = @_;
    die "not implemented\n";
}

1;
