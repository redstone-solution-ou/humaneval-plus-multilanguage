function words = select_words(s, n)
%SELECT_WORDS Words of a string that have exactly n consonants.
%   WORDS = SELECT_WORDS(S, N) takes a char row vector S and a natural
%   number N, and returns a row cell array of char row vectors with all the
%   words of S that contain exactly N consonants, in the order in which
%   these words appear in S.
%
%   If S is empty, or if no word matches, the result is an empty cell array.
%
%   Note: you may assume that S contains only letters and spaces.
%
%   Examples:
%     select_words('Mary had a little lamb', 4)  returns  {'little'}
%     select_words('Mary had a little lamb', 3)  returns  {'Mary', 'lamb'}
%     select_words('simple white space', 2)      returns  {}
%     select_words('Hello world', 4)             returns  {'world'}
%     select_words('Uncle sam', 3)               returns  {'Uncle'}

    words = cell(1, 0);
    if isempty(s)
        return;
    end
    candidates = regexp(s, '\S+', 'match');
    for k = 1:numel(candidates)
        if count_consonants(candidates{k}) == n
            words{end + 1} = candidates{k};
        end
    end
end

function count = count_consonants(word)
    count = sum(~ismember(lower(word), 'aeiou'));
end
