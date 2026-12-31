package Solution;

use strict;
use warnings;

my @WORDS = qw(zero one two three four five six seven eight nine);
my %VALUE_OF = map { $WORDS[$_] => $_ } 0 .. $#WORDS;

# sort_numbers($numbers)
#
# Takes a space-delimited string of number words from 'zero' to 'nine'.
# Valid words are 'zero', 'one', 'two', 'three', 'four', 'five', 'six',
# 'seven', 'eight' and 'nine'.
# Returns the string with the numbers sorted from smallest to largest.
#
#   sort_numbers('three one five')    # returns 'one three five'
sub sort_numbers {
    my ($numbers) = @_;
    return join ' ',
        sort { $VALUE_OF{$a} <=> $VALUE_OF{$b} }
        split ' ', $numbers;
}

1;
