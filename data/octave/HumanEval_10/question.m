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

    error('not implemented');
end
