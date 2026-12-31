function result = words_in_sentence(sentence)
%WORDS_IN_SENTENCE Keep the words of a sentence whose lengths are prime.
%   RESULT = WORDS_IN_SENTENCE(SENTENCE) takes a char row vector SENTENCE
%   that contains some words separated by a space, and returns a char row
%   vector that contains the words of SENTENCE whose lengths are prime
%   numbers, separated by a space. The order of the words in RESULT is the
%   same as in SENTENCE. RESULT is an empty char array when there is no
%   such word.
%
%   Example 1:
%       words_in_sentence('This is a test')
%       % returns 'is'
%
%   Example 2:
%       words_in_sentence('lets go for swimming')
%       % returns 'go for'
%
%   Constraints:
%       * 1 <= numel(sentence) <= 100
%       * sentence contains only letters (and the spaces between words)
    result = '';
    words = regexp(sentence, '\S+', 'match');
    if isempty(words)
        return;
    end
    kept = words(isprime(cellfun(@numel, words)));
    if ~isempty(kept)
        result = strjoin(kept, ' ');
    end
end
