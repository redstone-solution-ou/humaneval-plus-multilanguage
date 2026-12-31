function result = remove_vowels(text)
%REMOVE_VOWELS Remove the vowels from a string.
%   RESULT = REMOVE_VOWELS(TEXT) takes a char row vector TEXT and returns
%   it without its vowels (lowercase and uppercase).
%
%   Examples:
%     remove_vowels('')                            % returns ''
%     remove_vowels(sprintf('abcdef\nghijklm'))    % returns sprintf('bcdf\nghjklm')
%     remove_vowels('abcdef')                      % returns 'bcdf'
%     remove_vowels('aaaaa')                       % returns ''
%     remove_vowels('aaBAA')                       % returns 'B'
%     remove_vowels('zbcd')                        % returns 'zbcd'
    result = text(~ismember(text, 'aeiouAEIOU'));
end
