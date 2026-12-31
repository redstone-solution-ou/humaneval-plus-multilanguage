package Solution;

use strict;
use warnings;
use feature 'unicode_strings';

# True if the capital sigma at index $i of $string is at the end of a word
# (the Final_Sigma condition of Unicode).
sub _is_final_sigma {
    my ($string, $i) = @_;
    my $before = substr($string, 0, $i);
    my $after  = substr($string, $i + 1);
    return $before =~ /(?!\p{Case_Ignorable})\p{Cased}\p{Case_Ignorable}*+\z/
        && $after !~ /\A\p{Case_Ignorable}*+\p{Cased}/;
}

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
    my $result = '';
    my $i = 0;
    for my $char (split //, $string) {
        if ($char eq "\x{3A3}") {
            $result .= _is_final_sigma($string, $i) ? "\x{3C2}" : "\x{3C3}";
        }
        elsif ($char =~ /\p{Uppercase}/) {
            $result .= lc $char;
        }
        elsif ($char =~ /\p{Lowercase}/) {
            $result .= uc $char;
        }
        else {
            $result .= $char;
        }
        $i++;
    }
    return $result;
}

1;
