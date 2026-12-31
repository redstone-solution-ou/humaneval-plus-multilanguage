function result = split_words(txt)
%SPLIT_WORDS Split a text into words, or count its odd-order letters.
%   RESULT = SPLIT_WORDS(TXT) takes a char row vector TXT that holds words.
%   - If TXT contains whitespace, RESULT is a row cell array of char vectors
%     with the words of TXT split on whitespace.
%   - If TXT contains no whitespace but contains commas ',', RESULT is a row
%     cell array of char vectors with the words of TXT split on commas.
%   - If TXT contains neither, RESULT is the number (a double) of lower-case
%     letters of TXT with odd order in the alphabet, where 'a' has order 0,
%     'b' has order 1, ..., 'z' has order 25.
%
%   Examples:
%     split_words('Hello world!')  returns {'Hello', 'world!'}
%     split_words('Hello,world!')  returns {'Hello', 'world!'}
%     split_words('abcdef')        returns 3

    error('not implemented');
end
