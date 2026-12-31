package Solution;

use strict;
use warnings;

# get_closest_vowel($word)
#
# You are given a word. Your task is to find the closest vowel that stands
# between two consonants from the right side of the word (case sensitive).
#
# Vowels at the beginning and at the end of the word don't count. Return the
# empty string if no vowel meets the above condition.
#
# You may assume that the given string contains English letters only.
#
# Examples:
#   get_closest_vowel("yogurt")  # returns "u"
#   get_closest_vowel("FULL")    # returns "U"
#   get_closest_vowel("quick")   # returns ""
#   get_closest_vowel("ab")      # returns ""
sub get_closest_vowel {
    my ($word) = @_;
    for my $i (reverse 1 .. length($word) - 2) {
        return substr($word, $i, 1)
            if substr($word, $i - 1, 3) =~ /\A[^aeiouAEIOU][aeiouAEIOU][^aeiouAEIOU]\z/;
    }
    return "";
}

1;
