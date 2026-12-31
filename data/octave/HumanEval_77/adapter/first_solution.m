function tf = iscube(a)
%ISCUBE True if an integer is a perfect cube.
%   TF = ISCUBE(A) takes an integer A, stored as a double scalar, and
%   returns true if A is the cube of some integer, and false otherwise.
%   A can be negative or zero, and its magnitude is at most 2^53.
%
%   Note: you may assume the input is always valid.
%
%   Examples:
%       iscube(1)     % returns true
%       iscube(2)     % returns false
%       iscube(-1)    % returns true
%       iscube(64)    % returns true
%       iscube(0)     % returns true
%       iscube(180)   % returns false

    % Round the real cube root to the nearest integer, then check it exactly.
    r = round(nthroot(a, 3));
    tf = (r * r * r == a);
end
