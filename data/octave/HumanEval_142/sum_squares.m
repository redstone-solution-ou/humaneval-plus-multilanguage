function total = sum_squares(lst)
%SUM_SQUARES Sum the entries of a list after squaring or cubing some of them.
%   TOTAL = SUM_SQUARES(LST) takes a row vector LST of integers. The index of
%   an entry is counted from 0: LST(1) has index 0, LST(2) has index 1, and
%   so on.
%
%   The function squares an entry if its index is a multiple of 3, and cubes
%   an entry if its index is a multiple of 4 and not a multiple of 3. It does
%   not change the entries whose indexes are not a multiple of 3 or 4. TOTAL
%   is the sum of all the resulting entries, and it is 0 for an empty LST.
%
%   Examples:
%      sum_squares([1, 2, 3])             % returns 6
%      sum_squares([])                    % returns 0
%      sum_squares([-1, -5, 2, -1, -5])   % returns -126

    idx = 0:numel(lst) - 1;
    squared = mod(idx, 3) == 0;
    cubed = mod(idx, 4) == 0 & ~squared;
    unchanged = ~squared & ~cubed;

    total = sum(lst(squared).^2) + sum(lst(cubed).^3) + sum(lst(unchanged));
end
