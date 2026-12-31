function [a, b] = largest_smallest_integers(lst)
%LARGEST_SMALLEST_INTEGERS Largest negative and smallest positive integers.
%   [a, b] = LARGEST_SMALLEST_INTEGERS(lst) returns in a the largest of the
%   negative integers, and in b the smallest of the positive integers, in the
%   row vector lst.
%   If there are no negative integers, a is empty ([]). If there are no
%   positive integers, b is empty ([]).
%
%   Examples:
%     [a, b] = largest_smallest_integers([2, 4, 1, 3, 5, 7])  % a = [], b = 1
%     [a, b] = largest_smallest_integers([])                  % a = [], b = []
%     [a, b] = largest_smallest_integers([0])                 % a = [], b = []
    a = [];
    b = [];
    negatives = lst(lst < 0);
    positives = lst(lst > 0);
    if ~isempty(negatives)
        a = max(negatives);
    end
    if ~isempty(positives)
        b = min(positives);
    end
end
