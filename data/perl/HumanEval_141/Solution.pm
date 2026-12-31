package Solution;

use strict;
use warnings;

# file_name_check($file_name)
#
# Takes a string representing a file's name, and returns the string 'Yes' if
# the file's name is valid, and the string 'No' otherwise.
#
# A file's name is considered to be valid if and only if all the following
# conditions are met:
#   - There are no more than three digits ('0'-'9') in the file's name.
#   - The file's name contains exactly one dot '.'.
#   - The substring before the dot is not empty, and it starts with a letter
#     from the Latin alphabet ('a'-'z' and 'A'-'Z').
#   - The substring after the dot is one of these: 'txt', 'exe', 'dll'.
#
# $file_name is a string of characters (Unicode code points, not bytes), and
# it may contain non-ASCII characters.
#
# Examples:
#   file_name_check("example.txt")   # => 'Yes'
#   file_name_check("1example.dll")  # => 'No' (the name should start with a
#                                    #    letter of the Latin alphabet)
sub file_name_check {
    my ($file_name) = @_;
    my $digits = ($file_name =~ tr/0-9//);
    return 'No' if $digits > 3;
    return $file_name =~ /\A[A-Za-z][^.]*\.(?:txt|exe|dll)\z/ ? 'Yes' : 'No';
}

1;
