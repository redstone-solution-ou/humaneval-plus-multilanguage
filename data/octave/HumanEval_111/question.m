function result = histogram(test)
%HISTOGRAM Letters with the most repetitions in a space separated string.
%   RESULT = HISTOGRAM(TEST) takes a char row vector TEST that holds
%   lowercase letters separated by spaces. It returns a containers.Map
%   (KeyType 'char', ValueType 'double') that maps the letter with the most
%   repetitions to its count. If several letters have the same highest
%   count, RESULT contains all of them. If TEST has no letters, RESULT is an
%   empty containers.Map.
%
%   TEST can contain non-ASCII text. It is encoded in UTF-8, and a letter is
%   a Unicode code point, not a byte: one letter can take several elements
%   of the char array. Each key of RESULT is the full UTF-8 char row vector
%   of one letter.
%
%   Examples:
%     histogram('a b c')      % map with 'a' -> 1, 'b' -> 1, 'c' -> 1
%     histogram('a b b a')    % map with 'a' -> 2, 'b' -> 2
%     histogram('a b c a b')  % map with 'a' -> 2, 'b' -> 2
%     histogram('b b b b a')  % map with 'b' -> 4
%     histogram('')           % empty map
    error('not implemented');
end
