package Solution;

use strict;
use warnings;

# same_chars($s0, $s1)
#
# Check if two words have the same characters.
# Returns a true value if they do, and a false value otherwise.
#
#   same_chars('eabcdzzzz', 'dddzzzzzzzddeddabc')  # true
#   same_chars('abcd', 'dddddddabc')               # true
#   same_chars('dddddddabc', 'abcd')               # true
#   same_chars('eabcd', 'dddddddabc')              # false
#   same_chars('abcd', 'dddddddabce')              # false
#   same_chars('eabcdzzzz', 'dddzzzzzzzddddabc')   # false
sub same_chars {
    my ($s0, $s1) = @_;
    my %in_s0 = map { $_ => 1 } split //, $s0;
    my %in_s1 = map { $_ => 1 } split //, $s1;

    return !!0 if keys(%in_s0) != keys(%in_s1);
    for my $char (keys %in_s0) {
        return !!0 unless exists $in_s1{$char};
    }
    return !!1;
}

1;
