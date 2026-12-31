function result = concatenate(strings)
%CONCATENATE Concatenate a cell array of strings into a single string.
%   RESULT = CONCATENATE(STRINGS) joins the elements of STRINGS, in order and
%   with no separator, into one char row vector.
%
%   STRINGS is a row cell array of char row vectors, and it may be empty.
%   RESULT is a char row vector, or an empty char array when there is no text.
%
%   The text can be non-ASCII. A character is a Unicode code point, not a byte
%   or a UTF-16 unit: a char array holds the UTF-8 bytes of the text, so one
%   character can take several elements of the array.
%
%   Examples:
%     concatenate({})
%     % ans = ''
%     concatenate({'a', 'b', 'c'})
%     % ans = 'abc'

    % The leading '' keeps the result a char array when strings is empty.
    result = ['', strings{:}];
end
