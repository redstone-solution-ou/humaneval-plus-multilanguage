package Solution;

use strict;
use warnings;

# Returns the number of uppercase letters minus the number of lowercase
# letters in the given name.
sub _strength {
    my ($name) = @_;
    my $cap = () = $name =~ /\p{Uppercase}/g;
    my $sm  = () = $name =~ /\p{Lowercase}/g;
    return $cap - $sm;
}

# strongest_extension($class_name, $extensions)
#
# You will be given the name of a class (a string) and a reference to an
# array of extension names (strings). The extensions are to be used to load
# additional classes to the class. The strength of an extension is as follows:
# let CAP be the number of uppercase letters in the extension's name, and let
# SM be the number of lowercase letters in the extension's name; the strength
# is given by the difference CAP - SM.
#
# Find the strongest extension and return a string in this format:
# ClassName.StrongestExtensionName
#
# If there are two or more extensions with the same strength, choose the one
# that comes first in the list.
#
# For example, if you are given "Slices" as the class and the extensions
# ['SErviNGSliCes', 'Cheese', 'StuFfed'], then you should return
# 'Slices.SErviNGSliCes', since 'SErviNGSliCes' is the strongest extension
# (its strength is -1).
#
# Example:
#   strongest_extension('my_class', ['AA', 'Be', 'CC'])  # returns 'my_class.AA'
sub strongest_extension {
    my ($class_name, $extensions) = @_;
    my ($best, $best_strength);
    for my $extension (@$extensions) {
        my $strength = _strength($extension);
        if (!defined $best_strength || $strength > $best_strength) {
            $best          = $extension;
            $best_strength = $strength;
        }
    }
    return "$class_name.$best";
}

1;
