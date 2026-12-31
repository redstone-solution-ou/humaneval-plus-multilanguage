function result = unique_digits(x)
%UNIQUE_DIGITS Sorted elements that have no even digit.
%   RESULT = UNIQUE_DIGITS(X) takes a row vector X of positive integers and
%   returns a row vector with all the elements of X that do not have any
%   even digit. When there is no such element, RESULT is zeros(1, 0).
%
%   Note: RESULT is sorted in increasing order.
%
%   For example:
%   >> unique_digits([15, 33, 1422, 1])
%   ans = [1, 15, 33]
%   >> unique_digits([152, 323, 1422, 10])
%   ans = zeros(1, 0)

    keep = false(1, numel(x));
    for k = 1:numel(x)
        keep(k) = has_only_odd_digits(x(k));
    end
    result = sort(reshape(x(keep), 1, []));
end

function tf = has_only_odd_digits(n)
%HAS_ONLY_ODD_DIGITS True when no decimal digit of N is even.
    digits = sprintf('%d', n) - '0';
    tf = all(mod(digits, 2) == 1);
end
