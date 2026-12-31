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
    error('not implemented');
end
