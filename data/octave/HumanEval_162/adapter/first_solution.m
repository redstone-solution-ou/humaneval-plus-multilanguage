function digest = string_to_md5(text)
%STRING_TO_MD5 MD5 hash of a string.
%   DIGEST = STRING_TO_MD5(TEXT) returns the MD5 hash of the char row TEXT as
%   a char row of 32 lowercase hexadecimal digits. Each element of TEXT is one
%   byte of the (UTF-8 encoded) string.
%   If TEXT is empty, DIGEST is the empty numeric array [].
%
%   Example:
%       string_to_md5('Hello world')
%       % returns '3e25960a79dbc69b674cd4ec67a72c62'

    if isempty(text)
        digest = [];
        return;
    end

    % Pad the message to a multiple of 64 bytes, with its length in bits.
    bytes = double(text(:).');
    n = numel(bytes);
    lengthBytes = mod(floor(8 * n ./ 256 .^ (0:7)), 256);
    message = [bytes, 128, zeros(1, mod(55 - n, 64)), lengthBytes];

    % Little-endian 32-bit words, one column for each block.
    words = [1, 256, 65536, 16777216] * reshape(message, 4, []);
    blocks = reshape(words, 16, []);

    % The words are doubles that hold integers in [0, 2^32).
    K = floor(abs(sin(1:64)) * 2^32);
    shifts = [repmat([7, 12, 17, 22], 1, 4), repmat([5, 9, 14, 20], 1, 4), ...
              repmat([4, 11, 16, 23], 1, 4), repmat([6, 10, 15, 21], 1, 4)];
    state = [hex2dec('67452301'), hex2dec('efcdab89'), ...
             hex2dec('98badcfe'), hex2dec('10325476')];

    for k = 1:size(blocks, 2)
        state = mod(state + process_block(state, blocks(:, k), K, shifts), 2^32);
    end

    digestBytes = mod(floor([state; state / 256; state / 65536; state / 16777216]), 256);
    digest = sprintf('%02x', digestBytes(:));
end

function out = process_block(state, block, K, shifts)
% Apply the 64 steps of MD5 to one block of 16 words.
    a = state(1);
    b = state(2);
    c = state(3);
    d = state(4);
    mask = 2^32 - 1;
    for i = 0:63
        if i < 16
            f = bitor(bitand(b, c), bitand(mask - b, d));
            g = i;
        elseif i < 32
            f = bitor(bitand(d, b), bitand(mask - d, c));
            g = mod(5 * i + 1, 16);
        elseif i < 48
            f = bitxor(bitxor(b, c), d);
            g = mod(3 * i + 5, 16);
        else
            f = bitxor(c, bitor(b, mask - d));
            g = mod(7 * i, 16);
        end
        total = mod(a + f + K(i + 1) + block(g + 1), 2^32);
        a = d;
        d = c;
        c = b;
        b = mod(b + rotate_left(total, shifts(i + 1)), 2^32);
    end
    out = [a, b, c, d];
end

function y = rotate_left(x, s)
% Rotate the 32-bit word x to the left by s bits.
    base = 2^(32 - s);
    high = floor(x / base);
    y = (x - high * base) * 2^s + high;
end
