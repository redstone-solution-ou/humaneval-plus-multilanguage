package Solution;

use strict;
use warnings;

# cycpattern_check($word, $pattern)
#
# You are given two words (strings). Return true if the second word, or any
# of its rotations, is a substring of the first word, and false otherwise.
# An empty second word is a substring of every word.
#
#   cycpattern_check("abcd", "abd")       # => false
#   cycpattern_check("hello", "ell")      # => true
#   cycpattern_check("whassup", "psus")   # => false
#   cycpattern_check("abab", "baa")       # => true
#   cycpattern_check("efef", "eeff")      # => false
#   cycpattern_check("himenss", "simen")  # => true
sub cycpattern_check {
    my ($word, $pattern) = @_;
    my $len = length $pattern;
    return !!1 if $len == 0;
    return !!0 if $len > length $word;

    # Each rotation is a window of length $len in the doubled pattern.
    my $doubled = $pattern . $pattern;
    for my $i (0 .. $len - 1) {
        return !!1 if index($word, substr($doubled, $i, $len)) >= 0;
    }
    return !!0;
}

1;
