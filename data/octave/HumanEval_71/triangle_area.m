function area = triangle_area(a, b, c)
%TRIANGLE_AREA Area of a triangle from the lengths of its three sides.
%   AREA = TRIANGLE_AREA(A, B, C) returns the area of the triangle with
%   side lengths A, B and C, rounded to 2 decimal places, if the three
%   sides form a valid triangle. Otherwise it returns -1.
%
%   Three sides make a valid triangle when the sum of any two sides is
%   greater than the third side.
%
%   Examples:
%       triangle_area(3, 4, 5)    % returns 6.00
%       triangle_area(1, 2, 10)   % returns -1

    if a + b <= c || a + c <= b || b + c <= a
        area = -1;
        return;
    end

    % Heron's formula
    s = (a + b + c) / 2;
    area = sqrt(s * (s - a) * (s - b) * (s - c));

    % Decimal formatting rounds the exact value of the double, without the
    % extra rounding error of round(area * 100) / 100.
    area = str2double(sprintf('%.2f', area));
end
