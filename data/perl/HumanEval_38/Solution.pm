package Solution;

use strict;
use warnings;

# encode_cyclic($s)
#
# Returns the encoded string by cycling groups of three characters.
sub encode_cyclic {
    my ($s) = @_;

    # Split the string into groups, each of length 3 (the last may be shorter).
    my @groups = $s =~ /(.{1,3})/gs;

    # Cycle the characters in each group, unless the group has fewer than 3.
    return join '', map { length($_) == 3 ? substr($_, 1) . substr($_, 0, 1) : $_ } @groups;
}

# decode_cyclic($s)
#
# Takes as input a string encoded with the encode_cyclic function.
# Returns the decoded string.
sub decode_cyclic {
    my ($s) = @_;

    # Move the last character of each full group back to the front.
    return $s =~ s/(..)(.)/$2$1/gsr;
}

1;
