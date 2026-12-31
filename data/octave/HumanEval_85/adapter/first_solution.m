function total = add(lst)
%ADD Sum of the even elements at even positions.
%   total = ADD(lst) takes a non-empty row vector of integers lst and
%   returns the sum of the even elements that are at even indices
%   (indices are 1-based: the 2nd, 4th, 6th, ... elements).
%
%   Example:
%       add([4, 2, 6, 7])   % returns 2

    candidates = lst(2:2:end);
    total = sum(candidates(mod(candidates, 2) == 0));
end
