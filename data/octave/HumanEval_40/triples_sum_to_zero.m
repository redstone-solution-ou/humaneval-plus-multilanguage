function result = triples_sum_to_zero(l)
%TRIPLES_SUM_TO_ZERO Check whether three elements of a vector sum to zero.
%   RESULT = TRIPLES_SUM_TO_ZERO(L) takes a row vector L of integers (stored
%   as doubles, possibly empty). It returns true if there are three distinct
%   elements in L (elements at three different positions) that sum to zero,
%   and false otherwise. RESULT is a logical scalar.
%
%   Examples:
%      triples_sum_to_zero([1, 3, 5, 0])         % returns false
%      triples_sum_to_zero([1, 3, -2, 1])        % returns true
%      triples_sum_to_zero([1, 2, 3, 7])         % returns false
%      triples_sum_to_zero([2, 4, -5, 3, 9, 7])  % returns true
%      triples_sum_to_zero(1)                    % returns false

    result = false;
    sorted = sort(l);
    n = numel(sorted);
    for i = 1:n-2
        lo = i + 1;
        hi = n;
        while lo < hi
            total = sorted(i) + sorted(lo) + sorted(hi);
            if total == 0
                result = true;
                return;
            elseif total < 0
                lo = lo + 1;
            else
                hi = hi - 1;
            end
        end
    end
end
