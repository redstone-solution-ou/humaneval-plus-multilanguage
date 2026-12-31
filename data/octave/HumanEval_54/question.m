function tf = same_chars(s0, s1)
%SAME_CHARS Check if two words have the same characters.
%   TF = SAME_CHARS(S0, S1) returns true if the char row vectors S0 and S1
%   contain the same set of characters, regardless of the order and of the
%   number of occurrences of each character, and false otherwise.
%
%   S0 and S1 hold the UTF-8 bytes of the words. A character is a Unicode
%   code point, not a byte.
%
%   Examples:
%      same_chars('eabcdzzzz', 'dddzzzzzzzddeddabc')   % returns true
%      same_chars('abcd', 'dddddddabc')                % returns true
%      same_chars('dddddddabc', 'abcd')                % returns true
%      same_chars('eabcd', 'dddddddabc')               % returns false
%      same_chars('abcd', 'dddddddabce')               % returns false
%      same_chars('eabcdzzzz', 'dddzzzzzzzddddabc')    % returns false

    error('not implemented');
end
