function tf = right_angle_triangle(a, b, c)
%RIGHT_ANGLE_TRIANGLE True if three side lengths form a right-angled triangle.
%   TF = RIGHT_ANGLE_TRIANGLE(A, B, C) takes the lengths A, B and C of the
%   three sides of a triangle, as double scalars in any order. It returns
%   logical true if the three sides form a right-angled triangle, and logical
%   false otherwise. The side lengths are compared exactly, without a
%   tolerance.
%
%   A right-angled triangle is a triangle in which one angle is a right angle,
%   or 90 degrees.
%
%   Examples:
%       right_angle_triangle(3, 4, 5)   % returns true
%       right_angle_triangle(1, 2, 3)   % returns false

    a2 = a * a;
    b2 = b * b;
    c2 = c * c;
    tf = a2 + b2 == c2 || a2 + c2 == b2 || b2 + c2 == a2;
end
