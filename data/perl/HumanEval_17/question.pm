package Solution;

use strict;
use warnings;

# parse_music($music_string)
#
# The input is a string representing musical notes in a special ASCII format,
# with the notes separated by spaces. Parse this string and return a reference
# to an array of integers, where each integer is the number of beats that the
# corresponding note lasts.
#
# Here is a legend:
#   'o'  - whole note, lasts four beats
#   'o|' - half note, lasts two beats
#   '.|' - quarter note, lasts one beat
#
# Example:
#   parse_music('o o| .| o| o| .| .| .| .| o o')
#   # returns [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
sub parse_music {
    my ($music_string) = @_;
    die "not implemented\n";
}

1;
