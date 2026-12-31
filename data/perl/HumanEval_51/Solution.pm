package Solution;

use strict;
use warnings;

# remove_vowels($text)
#
# Takes a string and returns the string without its vowels
# (a, e, i, o, u, in lower case and in upper case).
#
#   remove_vowels('')                  # ''
#   remove_vowels("abcdef\nghijklm")   # "bcdf\nghjklm"
#   remove_vowels('abcdef')            # 'bcdf'
#   remove_vowels('aaaaa')             # ''
#   remove_vowels('aaBAA')             # 'B'
#   remove_vowels('zbcd')              # 'zbcd'
sub remove_vowels {
    my ($text) = @_;
    return $text =~ tr/aeiouAEIOU//dr;
}

1;
