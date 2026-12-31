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

    sentences = regexp(S, '[.?!]', 'split');
    count = 0;
    for k = 1:numel(sentences)
        sentence = sentences{k};
        codes = double(sentence);
        solid = find(~((codes >= 9 & codes <= 13) | (codes >= 28 & codes <= 32)));
        if isempty(solid)
            continue;
        end
        % The sentence without the whitespace at its two ends.
        sentence = sentence(solid(1):solid(end));
        if strncmp(sentence, 'I ', 2)
            count = count + 1;
        end
    end
end
