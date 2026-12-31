function s = decode_cyclic(t)
%DECODE_CYCLIC Decode a string that was encoded with ENCODE_CYCLIC.
%   S = DECODE_CYCLIC(T) takes as input the char row vector T, a string
%   encoded with the local function ENCODE_CYCLIC (below), and returns the
%   decoded string S as a char row vector.
%
%   The strings hold UTF-8 bytes. The groups are made of characters (code
%   points), not of bytes: SPLIT_CHARS (below) splits a string into its
%   characters.
    chars = split_chars(t);
    % Move the last character of each full group back to the front.
    for k = 1:3:numel(chars) - 2
        chars(k:k + 2) = chars([k + 2, k, k + 1]);
    end
    s = ['', chars{:}];
end

function t = encode_cyclic(s)
%ENCODE_CYCLIC Encode a string by cycling groups of three characters.
%   T = ENCODE_CYCLIC(S) returns the encoded string.
    chars = split_chars(s);
    % Cycle the elements of each group of three characters.
    % A last group with fewer than three characters does not change.
    for k = 1:3:numel(chars) - 2
        chars(k:k + 2) = chars([k + 1, k + 2, k]);
    end
    t = ['', chars{:}];
end

function chars = split_chars(s)
%SPLIT_CHARS Split a UTF-8 string into a row cell array of its characters.
    % The continuation bytes of UTF-8 are 128 to 191.
    starts = find(floor(double(s) / 64) ~= 2);
    n = numel(starts);
    chars = cell(1, n);
    for k = 1:n
        if k < n
            last = starts(k + 1) - 1;
        else
            last = numel(s);
        end
        chars{k} = s(starts(k):last);
    end
end
