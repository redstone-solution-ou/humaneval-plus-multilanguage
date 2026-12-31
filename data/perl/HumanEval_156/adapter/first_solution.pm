package Solution;

use strict;
use warnings;

# int_to_mini_roman($number)
#
# Given a positive integer, returns its Roman numeral equivalent as a
# lowercase string.
#
# Restrictions: 1 <= $number <= 1000
#
# Examples:
#   int_to_mini_roman(19)     # 'xix'
#   int_to_mini_roman(152)    # 'clii'
#   int_to_mini_roman(426)    # 'cdxxvi'
sub int_to_mini_roman {
    my ($number) = @_;
    my @numerals = (
        [1000, 'm'], [900, 'cm'], [500, 'd'], [400, 'cd'],
        [100,  'c'], [90,  'xc'], [50,  'l'], [40,  'xl'],
        [10,   'x'], [9,   'ix'], [5,   'v'], [4,   'iv'],
        [1,    'i'],
    );
    my $roman = '';
    for my $pair (@numerals) {
        my ($value, $symbol) = @$pair;
        while ($number >= $value) {
            $roman .= $symbol;
            $number -= $value;
        }
    }
    return $roman;
}

1;
