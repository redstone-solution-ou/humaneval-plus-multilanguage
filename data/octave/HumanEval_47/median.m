function m = median(l)
%MEDIAN Return the median of the elements in the vector l.
%   M = MEDIAN(L) returns the middle value of the sorted elements of the
%   non-empty numeric row vector L. When L has an even number of elements,
%   M is the mean of the two middle values.
%
%   Examples:
%     median([3, 1, 2, 4, 5])
%     % ans = 3
%
%     median([-10, 4, 6, 1000, 10, 20])
%     % ans = 8

    s = sort(l);
    n = numel(s);
    mid = floor(n / 2);
    if mod(n, 2) == 1
        m = s(mid + 1);
    else
        m = (s(mid) + s(mid + 1)) / 2;
    end
end
