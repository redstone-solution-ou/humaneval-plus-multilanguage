function total = solution(lst)
%SOLUTION Sum of the odd elements that are in even positions.
%   total = SOLUTION(lst) takes a non-empty row vector of integers lst and
%   returns the sum of all of the odd elements that are in even positions.
%   Positions are counted from zero, so the even positions are the
%   MATLAB indices 1, 3, 5, ...
%
%   Examples:
%       solution([5, 8, 7, 1])       % returns 12
%       solution([3, 3, 3, 3, 3])    % returns 9
%       solution([30, 13, 24, 321])  % returns 0

    candidates = lst(1:2:end);
    total = sum(candidates(mod(candidates, 2) == 1));
end
