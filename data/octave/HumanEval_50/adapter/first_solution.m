function decoded = decode_shift(s)
%DECODE_SHIFT Decode a string that was encoded with encode_shift.
%   DECODED = DECODE_SHIFT(S) takes as input a char row vector S encoded with
%   encode_shift, and returns the decoded string as a char row vector.
%
%   encode_shift shifts every character by 5 in the alphabet 'a' to 'z',
%   wrapping around at the end. It replaces a character of code point c with
%   the character of code point
%
%       mod(c + 5 - 97, 26) + 97        (97 is the code of 'a')
%
%   decode_shift applies the opposite shift, by -5, with the same formula, to
%   every character of S, whether or not it is a lowercase letter. The result
%   thus has one letter from 'a' to 'z' for each character of S.
%
%   S may hold non-ASCII text. A character is a Unicode code point, not a byte
%   or a UTF-16 unit. In GNU Octave, a char array holds the UTF-8 bytes of the
%   text, so one character may take several elements of S.
%
%   Examples:
%       decode_shift('tantywccpjkimslotpzs')   % 'oviotrxxkefdhngjokun'
%       decode_shift('clknfxdnox')             % 'xgfiasyijs'

    codes = utf8_code_points(s);
    decoded = char(mod(codes - 5 - 97, 26) + 97);
end

function codes = utf8_code_points(s)
%UTF8_CODE_POINTS Code points of a char array that holds UTF-8 bytes.
    bytes = double(s(:).');
    codes = zeros(1, numel(bytes));
    n = 0;
    for k = 1:numel(bytes)
        b = bytes(k);
        if b >= 128 && b < 192
            % Continuation byte: 6 more bits for the current code point.
            codes(n) = codes(n) * 64 + (b - 128);
        else
            n = n + 1;
            if b < 128
                codes(n) = b;
            elseif b < 224
                codes(n) = b - 192;
            elseif b < 240
                codes(n) = b - 224;
            else
                codes(n) = b - 240;
            end
        end
    end
    codes = codes(1:n);
end
