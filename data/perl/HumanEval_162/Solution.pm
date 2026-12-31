package Solution;

use strict;
use warnings;

use Digest::MD5 qw(md5_hex);
use Encode qw(encode);

# string_to_md5($text)
#
# Given a string $text, return the MD5 hash of its UTF-8 encoding, as a
# string of 32 lowercase hexadecimal digits.
# If $text is an empty string, return undef.
#
#   string_to_md5("Hello world")  # returns "3e25960a79dbc69b674cd4ec67a72c62"
sub string_to_md5 {
    my ($text) = @_;
    return undef if $text eq '';
    return md5_hex(encode('UTF-8', $text));
}

1;
