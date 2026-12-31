function count = vowels_count(s)
%VOWELS_COUNT Count the vowels in a word.
%   COUNT = VOWELS_COUNT(S) takes a char row vector S that represents a word
%   and returns the number of vowels in it, as a double.
%   Vowels in this case are 'a', 'e', 'i', 'o', 'u', in lower or upper case.
%   Here, 'y' is also a vowel, but only when it is at the end of the given
%   word.
%
%   Example:
%   >> vowels_count('abcde')
%   ans = 2
%   >> vowels_count('ACEDY')
%   ans = 3
    if isempty(s)
        count = 0;
        return;
    end
    count = sum(ismember(s, 'aeiouAEIOU'));
    if s(end) == 'y' || s(end) == 'Y'
        count = count + 1;
    end
end
