function tf = cycpattern_check(a, b)
%CYCPATTERN_CHECK Check whether a word contains a rotation of another word.
%   TF = CYCPATTERN_CHECK(A, B) returns true if the char row B, or any of
%   its rotations, is a substring of the char row A, and false otherwise.
%   The words are char arrays that hold UTF-8 bytes; a rotation moves whole
%   characters (code points), not single bytes.
%
%   Examples:
%      cycpattern_check('abcd', 'abd')       % returns false
%      cycpattern_check('hello', 'ell')      % returns true
%      cycpattern_check('whassup', 'psus')   % returns false
%      cycpattern_check('abab', 'baa')       % returns true
%      cycpattern_check('efef', 'eeff')      % returns false
%      cycpattern_check('himenss', 'simen')  % returns true
    error('not implemented');
end
