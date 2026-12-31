function result = sort_even(l)
%SORT_EVEN Sort the values at every other position of a row vector.
%   result = SORT_EVEN(l) takes a numeric row vector l and returns a row
%   vector of the same size. The result is identical to l at the even
%   indices (2, 4, 6, ...), while its values at the odd indices
%   (1, 3, 5, ...) are the values of l at the odd indices, but sorted in
%   ascending order. Indices are 1-based, so the first element is one of
%   the sorted values. If l is empty (1x0), the result is empty.
%
%   Examples:
%     sort_even([1, 2, 3])
%     % returns [1, 2, 3]
%
%     sort_even([5, 6, 3, 4])
%     % returns [3, 6, 5, 4]

    result = l;
    idx = 1:2:numel(l);
    result(idx) = sort(l(idx));
end
