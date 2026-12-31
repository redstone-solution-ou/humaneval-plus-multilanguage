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
    n = numel(b);
    if n == 0
        % The empty word is a substring of every word.
        tf = true;
        return;
    end
    tf = false;
    if n > numel(a)
        return;
    end
    % Rotate only at the first byte of a character: the UTF-8
    % continuation bytes are 128 to 191.
    codes = double(b);
    starts = find(codes < 128 | codes > 191);
    doubled = [b, b];
    for k = starts
        if ~isempty(strfind(a, doubled(k:k + n - 1)))
            tf = true;
            return;
        end
    end
end
