package Solution;

use strict;
use warnings;

# bf($planet1, $planet2)
#
# There are eight planets in our solar system: the closest to the Sun is
# Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
# Neptune.
#
# Write a function that takes two planet names as strings, $planet1 and
# $planet2. The function should return a reference to an array containing all
# planets whose orbits are located between the orbit of $planet1 and the orbit
# of $planet2, sorted by their proximity to the Sun.
#
# The function should return a reference to an empty array if $planet1 or
# $planet2 is not a correct planet name.
#
# Examples:
#   bf("Jupiter", "Neptune")  # ["Saturn", "Uranus"]
#   bf("Earth", "Mercury")    # ["Venus"]
#   bf("Mercury", "Uranus")   # ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
sub bf {
    my ($planet1, $planet2) = @_;
    my @planets = qw(Mercury Venus Earth Mars Jupiter Saturn Uranus Neptune);
    my %index;
    @index{@planets} = 0 .. $#planets;

    return [] unless exists $index{$planet1} && exists $index{$planet2};

    my ($low, $high) = sort { $a <=> $b } @index{$planet1, $planet2};
    return [ @planets[$low + 1 .. $high - 1] ];
}

1;
