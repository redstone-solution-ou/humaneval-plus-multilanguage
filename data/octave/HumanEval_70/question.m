function result = strange_sort_list(lst)
%STRANGE_SORT_LIST Sort a vector of integers in strange order.
%   RESULT = STRANGE_SORT_LIST(LST) returns the elements of the row vector
%   LST in strange order, as a row vector. LST holds integers, stored as
%   doubles.
%
%   Strange sorting is when you start with the minimum value, then take the
%   maximum of the remaining integers, then the minimum, and so on.
%
%   The result for an empty input is an empty vector.
%
%   Examples:
%     strange_sort_list([1, 2, 3, 4])   % returns [1, 4, 2, 3]
%     strange_sort_list([5, 5, 5, 5])   % returns [5, 5, 5, 5]
%     strange_sort_list(zeros(1, 0))    % returns zeros(1, 0)

    error('not implemented');
end
