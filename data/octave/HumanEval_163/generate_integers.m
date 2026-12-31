function digits = generate_integers(a, b)
%GENERATE_INTEGERS Even digits between two positive integers.
%   DIGITS = GENERATE_INTEGERS(A, B) returns the even digits between the
%   positive integers A and B, in ascending order, as a row vector. When
%   there are no such digits, DIGITS is an empty row vector, zeros(1, 0).
%
%   For example:
%   generate_integers(2, 8)    % returns [2, 4, 6, 8]
%   generate_integers(8, 2)    % returns [2, 4, 6, 8]
%   generate_integers(10, 14)  % returns zeros(1, 0)

    evens = [2, 4, 6, 8];
    digits = evens(evens >= min(a, b) & evens <= max(a, b));
end
