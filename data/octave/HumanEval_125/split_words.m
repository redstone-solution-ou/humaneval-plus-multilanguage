function result = split_words(txt)
%SPLIT_WORDS Split a text into words, or count its odd-order letters.
%   RESULT = SPLIT_WORDS(TXT) takes a char row vector TXT that holds words.
%   - If TXT contains whitespace, RESULT is a row cell array of char vectors
%     with the words of TXT split on whitespace. A run of whitespace is one
%     separator, and there are no empty words (the cell array is 1-by-0 when
%     TXT holds only whitespace).
%   - If TXT contains no whitespace but contains commas ',', RESULT is a row
%     cell array of char vectors with the words of TXT split on commas. A
%     run of commas is one separator, and there are no empty words.
%   - If TXT contains neither, RESULT is the number (a double) of lower-case
%     letters of TXT with odd order in the alphabet, where 'a' has order 0,
%     'b' has order 1, ..., 'z' has order 25.
%
%   Examples:
%     split_words('Hello world!')  returns {'Hello', 'world!'}
%     split_words('Hello,world!')  returns {'Hello', 'world!'}
%     split_words('abcdef')        returns 3

    codes = double(txt);
    is_white = (codes >= 9 & codes <= 13) | (codes >= 28 & codes <= 32);
    is_comma = codes == double(',');
    if any(codes == 32 | codes == 9 | codes == 10 | codes == 13)
        result = split_runs(txt, is_white);
    elseif any(is_comma)
        result = split_runs(txt, is_comma);
    else
        order = codes - double('a');
        result = nnz(order >= 0 & order <= 25 & mod(order, 2) == 1);
    end
end

function words = split_runs(txt, is_separator)
%SPLIT_RUNS Non-empty pieces of TXT between the runs of separators.
    inside = [false, ~is_separator, false];
    first = find(~inside(1:end-1) & inside(2:end));
    last = find(inside(1:end-1) & ~inside(2:end)) - 1;
    words = cell(1, numel(first));
    for k = 1:numel(first)
        words{k} = txt(first(k):last(k));
    end
end
