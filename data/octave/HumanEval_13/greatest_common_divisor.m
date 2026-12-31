function d = greatest_common_divisor(a, b)
%GREATEST_COMMON_DIVISOR Greatest common divisor of two integers.
%   D = GREATEST_COMMON_DIVISOR(A, B) returns the greatest common divisor
%   of the integers A and B. A, B and D are double scalars that hold
%   integers.
%
%   Examples:
%       greatest_common_divisor(3, 5)    % returns 1
%       greatest_common_divisor(25, 15)  % returns 5
    a = abs(a);
    b = abs(b);
    while b ~= 0
        r = rem(a, b);
        a = b;
        b = r;
    end
    d = a;
end
