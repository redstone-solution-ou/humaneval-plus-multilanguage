function n = count_upper(s)
%COUNT_UPPER Count the uppercase vowels at odd positions of a string.
%   n = COUNT_UPPER(s) returns the number of uppercase vowels ('A', 'E',
%   'I', 'O', 'U') among the first, third, fifth, ... characters of the
%   char row vector s (positions 1, 3, 5, ... with 1-based indexing).
%
%   s holds the UTF-8 bytes of the text. Positions count characters
%   (code points), not bytes. The result n is a double.
%
%   Examples:
%     count_upper('aBCdEf')   % returns 1
%     count_upper('abcdefg')  % returns 0
%     count_upper('dBBE')     % returns 0

    % Keep only the first byte of each character: UTF-8 continuation
    % bytes have the form 10xxxxxx.
    bytes = double(s);
    leads = bytes(bitand(bytes, 192) ~= 128);
    n = nnz(ismember(leads(1:2:end), double('AEIOU')));
end
