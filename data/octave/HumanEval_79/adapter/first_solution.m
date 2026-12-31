function binary = decimal_to_binary(decimal)
%DECIMAL_TO_BINARY Convert a decimal number to a delimited binary string.
%   BINARY = DECIMAL_TO_BINARY(DECIMAL) converts the nonnegative integer
%   DECIMAL (a double scalar, at most 2^53) to binary format. The result is
%   a char row vector in which each character represents a binary digit,
%   '0' or '1'.
%
%   There are an extra couple of characters 'db' at the beginning and at
%   the end of the char vector. The extra characters are there to help with
%   the format.
%
%   Examples:
%       decimal_to_binary(15)   % returns 'db1111db'
%       decimal_to_binary(32)   % returns 'db100000db'

    digits = char('0' + mod(decimal, 2));
    decimal = floor(decimal / 2);
    while decimal > 0
        digits = [char('0' + mod(decimal, 2)), digits];
        decimal = floor(decimal / 2);
    end
    binary = ['db', digits, 'db'];
end
