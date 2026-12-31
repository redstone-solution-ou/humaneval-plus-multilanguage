package Solution;

use strict;
use warnings;

# vowels_count($s)
#
# Takes a string $s representing a word and returns the number of vowels
# in the string. Vowels in this case are 'a', 'e', 'i', 'o', 'u', in lower
# or upper case. Here, 'y' is also a vowel, but only when it is at the end
# of the given word.
#
# Example:
#   vowels_count("abcde")    # returns 2
#   vowels_count("ACEDY")    # returns 3
sub vowels_count {
    my ($s) = @_;
    my $count = ($s =~ tr/aeiouAEIOU//);
    $count++ if $s =~ /[yY]\z/;
    return $count;
}

1;
