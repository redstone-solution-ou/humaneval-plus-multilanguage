function vowel = get_closest_vowel(word)
%GET_CLOSEST_VOWEL Find the closest vowel between two consonants.
%   VOWEL = GET_CLOSEST_VOWEL(WORD) returns the vowel that stands between
%   two consonants and is closest to the right side of the char row vector
%   WORD (case sensitive).
%
%   Vowels at the beginning and at the end of the word do not count. VOWEL is
%   an empty char array ('') if no vowel meets the above condition.
%
%   You may assume that WORD contains English letters only.
%
%   Examples:
%       get_closest_vowel('yogurt')  % returns 'u'
%       get_closest_vowel('FULL')    % returns 'U'
%       get_closest_vowel('quick')   % returns ''
%       get_closest_vowel('ab')      % returns ''

    vowel = '';
    isVowel = ismember(word, 'aeiouAEIOU');
    for i = numel(word)-1:-1:2
        if isVowel(i) && ~isVowel(i-1) && ~isVowel(i+1)
            vowel = word(i);
            return;
        end
    end
end
