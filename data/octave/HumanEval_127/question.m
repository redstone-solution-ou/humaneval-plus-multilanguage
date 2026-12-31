function result = intersection(interval1, interval2)
%INTERSECTION Check whether the intersection of two intervals has prime length.
%   RESULT = INTERSECTION(INTERVAL1, INTERVAL2) takes two intervals, where
%   each interval is a 1-by-2 row vector of integers. For example,
%   interval = [start, end] = [1, 2].
%   The given intervals are closed, which means that the interval
%   [start, end] includes both start and end.
%   For each given interval, it is assumed that its start is less than or
%   equal to its end.
%
%   Your task is to determine whether the length of the intersection of
%   these two intervals is a prime number.
%   For example, the intersection of the intervals [1, 3] and [2, 4] is
%   [2, 3], whose length is 1, which is not a prime number.
%
%   If the length of the intersection is a prime number, return the char
%   row vector 'YES', otherwise return 'NO'.
%   If the two intervals don't intersect, return 'NO'.
%
%   Examples:
%       intersection([1, 2], [2, 3])     % returns 'NO'
%       intersection([-1, 1], [0, 4])    % returns 'NO'
%       intersection([-3, -1], [-5, 5])  % returns 'YES'
    error('not implemented');
end
