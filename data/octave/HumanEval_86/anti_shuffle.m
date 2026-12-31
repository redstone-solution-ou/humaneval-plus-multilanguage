function result = anti_shuffle(s)
%ANTI_SHUFFLE Return an ordered version of a string.
%   RESULT = ANTI_SHUFFLE(S) takes a char row vector S and returns its
%   ordered version: a char row vector where every word (words are separated
%   by spaces) is replaced by a new word whose characters are arranged in
%   ascending order based on ASCII value.
%
%   Note: You should keep the order of words and blank spaces in the sentence.
%
%   S holds UTF-8 text. A character outside ASCII takes several consecutive
%   elements of S: keep them together, and order such characters by their
%   Unicode code point.
%
%   Examples:
%       anti_shuffle('Hi')              % returns 'Hi'
%       anti_shuffle('hello')           % returns 'ehllo'
%       anti_shuffle('Hello World!!!')  % returns 'Hello !!!Wdlor'

    result = s;
    bounds = [0, find(s == ' '), numel(s) + 1];
    for k = 1:numel(bounds) - 1
        range = bounds(k) + 1:bounds(k + 1) - 1;
        if ~isempty(range)
            result(range) = sort_word(s(range));
        end
    end
end

function sorted = sort_word(word)
%SORT_WORD Sort the UTF-8 characters of a nonempty word by code point.
    bytes = double(word);
    if all(bytes < 128)
        sorted = sort(word);
        return;
    end
    % Every byte except a continuation byte (128 to 191) starts a character.
    starts = find(bytes < 128 | bytes >= 192);
    stops = [starts(2:end) - 1, numel(bytes)];
    keys = zeros(1, numel(starts));
    chars = cell(1, numel(starts));
    for k = 1:numel(starts)
        range = starts(k):stops(k);
        % The big-endian value of the bytes has the order of the code points.
        keys(k) = polyval(bytes(range), 256);
        chars{k} = word(range);
    end
    [~, order] = sort(keys);
    sorted = [chars{order}];
end
