function result = sort_third(l)
%SORT_THIRD Sort the elements at every third position of a row vector.
%   RESULT = SORT_THIRD(L) takes a numeric row vector L and returns a row
%   vector RESULT of the same size. Counting positions from zero (the first
%   element is at position 0), RESULT is identical to L at the positions that
%   are not divisible by three, while its values at the positions that are
%   divisible by three (the MATLAB indices 1, 4, 7, ...) are the values of L
%   at those same positions, but sorted in ascending order.
%   If L is empty (1x0), RESULT is empty too.
%
%   Examples:
%     sort_third([1, 2, 3])
%     % returns [1, 2, 3]
%
%     sort_third([5, 6, 3, 4, 8, 9, 2])
%     % returns [2, 6, 3, 4, 8, 9, 5]

    result = l;
    idx = 1:3:numel(l);
    result(idx) = sort(l(idx));
end
