package Solution;

use strict;
use warnings;

# Lower bounds (exclusive) of the letter grades, from the highest to the lowest.
my @THRESHOLDS = (
    [3.7, 'A'],
    [3.3, 'A-'],
    [3.0, 'B+'],
    [2.7, 'B'],
    [2.3, 'B-'],
    [2.0, 'C+'],
    [1.7, 'C'],
    [1.3, 'C-'],
    [1.0, 'D+'],
    [0.7, 'D'],
    [0.0, 'D-'],
);

sub _letter_for {
    my ($gpa) = @_;
    return 'A+' if $gpa == 4.0;
    for my $entry (@THRESHOLDS) {
        my ($bound, $letter) = @$entry;
        return $letter if $gpa > $bound;
    }
    return 'E';
}

# numerical_letter_grade($grades)
#
# It is the last week of the semester and the teacher has to give the grades
# to students. The teacher has been making her own algorithm for grading.
# The only problem is, she has lost the code she used for grading.
# She has given you a reference to an array of GPAs (numbers) for some
# students, and you have to write a sub that returns a reference to an array
# of letter grades (strings), in the same order, using the following table:
#
#          GPA       |    Letter grade
#           4.0                A+
#         > 3.7                A
#         > 3.3                A-
#         > 3.0                B+
#         > 2.7                B
#         > 2.3                B-
#         > 2.0                C+
#         > 1.7                C
#         > 1.3                C-
#         > 1.0                D+
#         > 0.7                D
#         > 0.0                D-
#           0.0                E
#
# Example:
#   numerical_letter_grade([4.0, 3, 1.7, 2, 3.5])
#   # returns ['A+', 'B', 'C-', 'C', 'A-']
sub numerical_letter_grade {
    my ($grades) = @_;
    return [map { _letter_for($_) } @$grades];
}

1;
