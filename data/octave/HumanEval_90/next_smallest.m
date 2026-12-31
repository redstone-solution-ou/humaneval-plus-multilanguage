function result = next_smallest(lst)
%NEXT_SMALLEST Second smallest element of a vector of integers.
%   RESULT = NEXT_SMALLEST(LST) returns the 2nd smallest distinct element
%   of LST, a row vector of integers (stored as doubles).
%   RESULT is empty, [], if there is no such element.
%
%   Examples:
%       next_smallest([1, 2, 3, 4, 5])  % returns 2
%       next_smallest([5, 1, 4, 3, 2])  % returns 2
%       next_smallest([])               % returns []
%       next_smallest([1, 1])           % returns []

    values = unique(lst);
    if numel(values) < 2
        result = [];
    else
        result = values(2);
    end
end
