function s = string_sequence(n)
%STRING_SEQUENCE Space-delimited sequence of the integers from 0 to n.
%   S = STRING_SEQUENCE(N) returns a char row vector that contains the
%   integers from 0 up to N inclusive, separated by single spaces.
%   N is a nonnegative integer (a double).
%
%   Examples:
%      string_sequence(0)
%      % returns '0'
%
%      string_sequence(5)
%      % returns '0 1 2 3 4 5'

    s = ['0', sprintf(' %d', 1:n)];
    if n < 1
        s = '0';
    end
end
