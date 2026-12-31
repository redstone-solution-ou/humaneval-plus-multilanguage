function result = make_palindrome(str)
%MAKE_PALINDROME Find the shortest palindrome that begins with a given string.
%   RESULT = MAKE_PALINDROME(STR) returns the shortest palindrome that begins
%   with the char row vector STR.
%
%   The algorithm idea is simple:
%   - Find the longest suffix of STR that is a palindrome.
%   - Append to the end of STR the reverse of the prefix that comes before
%     this palindromic suffix.
%
%   STR and RESULT hold text as UTF-8 bytes. A character of the text is a
%   Unicode code point, which can take several elements of the char array:
%   reverse the order of the characters, not the bytes inside a character.
%
%   Examples:
%       make_palindrome('')      % returns ''
%       make_palindrome('cat')   % returns 'catac'
%       make_palindrome('cata')  % returns 'catac'

    result = str;
    if isempty(str)
        return;
    end

    isStart = character_starts(str);
    reversed = reverse_characters(str, isStart);
    n = numel(str);

    % The reverse of a suffix of str is the prefix of the same length of
    % the reversed string.
    for first = find(isStart)
        len = n - first + 1;
        if isequal(str(first:n), reversed(1:len))
            result = [str, reversed(len+1:n)];
            return;
        end
    end
end

function isStart = character_starts(str)
%CHARACTER_STARTS True for each byte that starts a UTF-8 character.
    bytes = double(str);
    isStart = bytes < 128 | bytes >= 192;
end

function reversed = reverse_characters(str, isStart)
%REVERSE_CHARACTERS Reverse the characters, keeping the bytes of each in order.
    charIndex = cumsum(double(isStart));
    [~, order] = sort(-charIndex);  % sort is stable
    reversed = str(order);
end
