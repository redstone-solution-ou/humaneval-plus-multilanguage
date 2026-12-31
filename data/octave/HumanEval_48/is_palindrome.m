function result = is_palindrome(text)
%IS_PALINDROME Check whether a string is a palindrome.
%   RESULT = IS_PALINDROME(TEXT) returns true if the char row vector TEXT
%   reads the same forwards and backwards, and false otherwise.
%
%   TEXT holds the UTF-8 bytes of the string. The comparison is made on
%   characters (Unicode code points), not on single bytes.
%
%   Examples:
%     is_palindrome('')
%     % ans = 1 (true)
%     is_palindrome('aba')
%     % ans = 1 (true)
%     is_palindrome('aaaaa')
%     % ans = 1 (true)
%     is_palindrome('zbcd')
%     % ans = 0 (false)
    bytes = double(text(:).');
    result = isequal(bytes, reverse_characters(bytes));
end

function reversed = reverse_characters(bytes)
% Reverse the order of the UTF-8 characters, keeping the byte order in each.
    is_start = bytes < 128 | bytes >= 192;
    char_index = cumsum(double(is_start));
    % The sort is stable, so the bytes of one character stay in order.
    [~, order] = sort(-char_index);
    reversed = bytes(order);
end
