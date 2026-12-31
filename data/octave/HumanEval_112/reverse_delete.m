function [result, isPalindrome] = reverse_delete(s, c)
%REVERSE_DELETE Delete characters from a string and check for a palindrome.
%   [result, isPalindrome] = REVERSE_DELETE(s, c) deletes all the characters
%   in the char row vector s that are equal to any character in the char row
%   vector c, then checks if the resulting string is a palindrome.
%   A string is called a palindrome if it reads the same backward as forward.
%
%   result is the char row vector that remains after the deletion, and
%   isPalindrome is a logical scalar: true if result is a palindrome, and
%   false otherwise.
%
%   The char arrays hold UTF-8 bytes: a character is a Unicode code point,
%   which can take more than one element of the array.
%
%   Examples:
%     [result, isPalindrome] = reverse_delete('abcde', 'ae')
%     % result = 'bcd', isPalindrome = false
%
%     [result, isPalindrome] = reverse_delete('abcdef', 'b')
%     % result = 'acdef', isPalindrome = false
%
%     [result, isPalindrome] = reverse_delete('abcdedcba', 'ab')
%     % result = 'cdedc', isPalindrome = true
    sChars = splitCharacters(s);
    cChars = splitCharacters(c);

    keep = true(1, numel(sChars));
    for k = 1:numel(cChars)
        keep = keep & ~strcmp(sChars, cChars{k});
    end
    kept = sChars(keep);

    if isempty(kept)
        result = '';
        isPalindrome = true;
    else
        result = [kept{:}];
        isPalindrome = all(strcmp(kept, fliplr(kept)));
    end
end

function chars = splitCharacters(str)
%SPLITCHARACTERS Split UTF-8 text into a row cell array of its code points.
    if isempty(str)
        chars = cell(1, 0);
        return;
    end
    % Each byte that is not a continuation byte (10xxxxxx) starts a character.
    starts = find(bitand(double(str), 192) ~= 128);
    stops = [starts(2:end) - 1, numel(str)];
    chars = cell(1, numel(starts));
    for k = 1:numel(starts)
        chars{k} = str(starts(k):stops(k));
    end
end
