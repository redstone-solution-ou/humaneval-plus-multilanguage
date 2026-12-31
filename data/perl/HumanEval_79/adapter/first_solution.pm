package Solution;

use strict;
use warnings;

use Math::BigInt;

# decimal_to_binary($decimal)
#
# You will be given a non-negative integer in decimal form, as a Math::BigInt
# object (it can be larger than a native 64-bit integer), and your task is to
# convert it to binary format. The function should return a string, with each
# character representing a binary digit. Each of these characters will be
# '0' or '1'.
#
# There will be an extra couple of characters 'db' at the beginning and at the
# end of the string. The extra characters are there to help with the format.
#
# Examples:
#   decimal_to_binary(Math::BigInt->new(15))   # returns "db1111db"
#   decimal_to_binary(Math::BigInt->new(32))   # returns "db100000db"
sub decimal_to_binary {
    my ($decimal) = @_;
    my $bits = Math::BigInt->new($decimal)->as_bin;
    $bits =~ s/^0b//;
    return "db${bits}db";
}

1;
