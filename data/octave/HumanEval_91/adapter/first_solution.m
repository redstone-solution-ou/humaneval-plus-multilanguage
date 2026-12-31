function count = is_bored(S)
%IS_BORED Count the number of boredoms in a string of words.
%   COUNT = IS_BORED(S) takes a string of words S (a char row vector) and
%   returns the number of boredoms. A boredom is a sentence that starts with
%   the word 'I'. Sentences are delimited by '.', '?' or '!'.
%
%   For example:
%   >> is_bored('Hello world')
%   ans = 0
%   >> is_bored('The sky is blue. The sun is shining. I love this weather')
%   ans = 1

    sentences = regexp(S, '[.?!]\s*', 'split');
    count = sum(strncmp(sentences, 'I ', 2));
end
