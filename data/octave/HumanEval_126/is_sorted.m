function tf = is_sorted(lst)
%IS_SORTED True if a list of numbers is sorted in ascending order.
%   TF = IS_SORTED(LST) returns true if the elements of the row vector LST
%   are sorted in ascending order, and false otherwise. If LST has more
%   than 1 duplicate of the same number, TF is false. Assume no negative
%   numbers and only integers. LST may be empty.
%
%   Examples:
%       is_sorted(5)                      % returns true
%       is_sorted([1, 2, 3, 4, 5])        % returns true
%       is_sorted([1, 3, 2, 4, 5])        % returns false
%       is_sorted([1, 2, 3, 4, 5, 6])     % returns true
%       is_sorted([1, 2, 3, 4, 5, 6, 7])  % returns true
%       is_sorted([1, 3, 2, 4, 5, 6, 7])  % returns false
%       is_sorted([1, 2, 2, 3, 3, 4])     % returns true
%       is_sorted([1, 2, 2, 2, 3, 4])     % returns false

    ascending = all(lst(2:end) >= lst(1:end-1));
    % In a sorted list, three equal numbers are always adjacent.
    no_triples = all(lst(3:end) ~= lst(1:end-2));
    tf = ascending && no_triples;
end
