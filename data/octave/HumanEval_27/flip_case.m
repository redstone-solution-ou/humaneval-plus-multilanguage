function flipped = flip_case(str)
%FLIP_CASE Swap the case of every letter of a string.
%   FLIPPED = FLIP_CASE(STR) returns the char row vector STR with its
%   lowercase characters converted to uppercase and its uppercase
%   characters converted to lowercase. Other characters are unchanged.
%
%   STR and FLIPPED hold UTF-8 text: each element of the char array is one
%   byte. A character of the problem is a Unicode code point, not a byte or
%   a UTF-16 unit, so a non-ASCII character spans several elements.
%   The full Unicode case mappings apply to non-ASCII letters: one character
%   can become several (U+00DF, sharp s, becomes 'SS'), a capital sigma at
%   the end of a word becomes the final small sigma (U+03C2), and titlecase
%   characters (such as U+01C5) are unchanged.
%
%   Example:
%       flip_case('Hello')
%       % returns 'hELLO'

    if isempty(str)
        flipped = '';
        return;
    end

    % Split the bytes into characters: continuation bytes are 10xxxxxx.
    starts = find(bitand(double(str), 192) ~= 128);
    stops = [starts(2:end) - 1, numel(str)];
    n = numel(starts);
    chars = cell(1, n);
    codes = zeros(1, n);
    for k = 1:n
        chars{k} = str(starts(k):stops(k));
        codes(k) = decode_utf8(chars{k});
    end

    special = special_mappings();
    parts = cell(1, n);
    for k = 1:n
        ch = chars{k};
        code = codes(k);
        if code == 931
            if is_final_sigma(chars, codes, k)
                parts{k} = encode_utf8(962);
            else
                parts{k} = encode_utf8(963);
            end
        elseif isKey(special, code)
            parts{k} = encode_utf8(special(code));
        elseif is_titlecase(code)
            parts{k} = ch;
        else
            low = lower(ch);
            if strcmp(low, ch)
                parts{k} = upper(ch);
            else
                parts{k} = low;
            end
        end
    end
    flipped = [parts{:}];
end

function code = decode_utf8(ch)
% Code point of one UTF-8 character.
    b = double(ch);
    switch numel(b)
        case 1
            code = b(1);
        case 2
            code = (b(1) - 192) * 64 + (b(2) - 128);
        case 3
            code = (b(1) - 224) * 4096 + (b(2) - 128) * 64 + (b(3) - 128);
        otherwise
            code = (b(1) - 240) * 262144 + (b(2) - 128) * 4096 ...
                + (b(3) - 128) * 64 + (b(4) - 128);
    end
end

function text = encode_utf8(codes)
% UTF-8 bytes of a row of code points.
    bytes = [];
    for c = codes
        if c < 128
            b = c;
        elseif c < 2048
            b = [192 + floor(c / 64), 128 + mod(c, 64)];
        elseif c < 65536
            b = [224 + floor(c / 4096), 128 + mod(floor(c / 64), 64), ...
                 128 + mod(c, 64)];
        else
            b = [240 + floor(c / 262144), 128 + mod(floor(c / 4096), 64), ...
                 128 + mod(floor(c / 64), 64), 128 + mod(c, 64)];
        end
        bytes = [bytes, b]; %#ok<AGROW>
    end
    text = char(bytes);
end

function tf = is_titlecase(code)
    tf = any(code == [453, 456, 459, 498, 8124, 8140, 8188]) ...
        || (code >= 8072 && code <= 8079) ...
        || (code >= 8088 && code <= 8095) ...
        || (code >= 8104 && code <= 8111);
end

function tf = is_final_sigma(chars, codes, k)
% A sigma is final when a cased letter precedes it and none follows it,
% case-ignorable characters being skipped.
    j = k - 1;
    while j >= 1 && is_case_ignorable(codes(j))
        j = j - 1;
    end
    tf = j >= 1 && is_cased(chars{j}, codes(j));
    if tf
        j = k + 1;
        while j <= numel(codes) && is_case_ignorable(codes(j))
            j = j + 1;
        end
        tf = j > numel(codes) || ~is_cased(chars{j}, codes(j));
    end
end

function tf = is_cased(ch, code)
    tf = any(code == [170, 186, 312]) || is_titlecase(code) ...
        || isKey(special_mappings(), code) ...
        || ~strcmp(lower(ch), ch) || ~strcmp(upper(ch), ch);
end

function tf = is_case_ignorable(code)
% Marks, modifiers, format characters and word-internal punctuation.
    persistent ranges
    if isempty(ranges)
        ranges = sscanf(['27 27 2E 2E 3A 3A 5E 5E 60 60 A8 A8 AD AD ' ...
            'AF AF B4 B4 B7 B8 2B0 36F 374 375 37A 37A 384 385 387 387 ' ...
            '483 489 559 559 55F 55F 591 5BD 5BF 5BF 5C1 5C2 5C4 5C5 ' ...
            '5C7 5C7 5F4 5F4 600 605 610 61A 61C 61C 640 640 64B 65F ' ...
            '670 670 6D6 6DD 6DF 6E8 6EA 6ED 1AB0 1ACE 1D2C 1D6A ' ...
            '1D78 1D78 1D9B 1DFF 1FBD 1FBD 1FBF 1FC1 1FCD 1FCF ' ...
            '1FDD 1FDF 1FED 1FEF 1FFD 1FFE 200B 200F 2018 2019 ' ...
            '2024 2024 2027 2027 202A 202E 2060 2064 2066 206F ' ...
            '2071 2071 207F 207F 2090 209C 20D0 20F0 2C7C 2C7D ' ...
            '2DE0 2DFF 302A 302D 3099 309C A66F A672 A674 A67D ' ...
            'FE00 FE0F FE13 FE13 FE20 FE2F FE52 FE52 FE55 FE55 ' ...
            'FEFF FEFF FF07 FF07 FF0E FF0E FF1A FF1A FF3E FF3E ' ...
            'FF40 FF40 1F3FB 1F3FF E0001 E0001 E0020 E007F ' ...
            'E0100 E01EF'], '%x', [2, Inf]);
    end
    tf = any(code >= ranges(1, :) & code <= ranges(2, :));
end

function map = special_mappings()
% Case mappings that change the number of UTF-8 bytes. The functions LOWER
% and UPPER do not convert these characters.
    persistent table
    if isempty(table)
        table = containers.Map('KeyType', 'double', 'ValueType', 'any');

        % Pairs of an uppercase and a lowercase character, in both ways.
        pairs = sscanf(['23A 2C65 23E 2C66 2C62 26B 2C64 27D 2C6D 251 ' ...
            '2C6E 271 2C6F 250 2C70 252 2C7E 23F 2C7F 240 A78D 265 ' ...
            'A7AA 266 A7AB 25C A7AC 261 A7AD 26C A7AE 26A A7B0 29E ' ...
            'A7B1 287 A7B2 29D A7C5 282'], '%x', [2, Inf]);
        for k = 1:size(pairs, 2)
            table(pairs(1, k)) = pairs(2, k);
            table(pairs(2, k)) = pairs(1, k);
        end

        % A character, then the characters of its image, in one way.
        rows = { ...
            '130 69 307', '1E9E DF', '2126 3C9', '212A 6B', '212B E5', ...
            '131 49', '17F 53', '149 2BC 4E', '1F0 4A 30C', ...
            '390 399 308 301', '3B0 3A5 308 301', '587 535 552', ...
            '1C80 412', '1C81 414', '1C82 41E', '1C83 421', ...
            '1C84 422', '1C85 422', '1C86 42A', '1C87 462', ...
            '1F50 3A5 313', '1F52 3A5 313 300', '1F54 3A5 313 301', ...
            '1F56 3A5 313 342', '1FB6 391 342', '1FC6 397 342', ...
            '1FD6 399 342', '1FE6 3A5 342', '1FF6 3A9 342', ...
            '1FE4 3A1 313', '1FB7 391 342 399', '1FC7 397 342 399', ...
            '1FF7 3A9 342 399', '1FD2 399 308 300', ...
            '1FD3 399 308 301', '1FD7 399 308 342', ...
            '1FE2 3A5 308 300', '1FE3 3A5 308 301', ...
            '1FE7 3A5 308 342', '1FB3 391 399', '1FC3 397 399', ...
            '1FF3 3A9 399', '1FB2 1FBA 399', '1FB4 386 399', ...
            '1FC2 1FCA 399', '1FC4 389 399', '1FF2 1FFA 399', ...
            '1FF4 38F 399', '1FBE 399', 'FB00 46 46', 'FB01 46 49', ...
            'FB02 46 4C', 'FB05 53 54', 'FB06 53 54', ...
            'FB13 544 546', 'FB14 544 535', 'FB15 544 53B', ...
            'FB16 54E 546', 'FB17 544 53D'};
        for k = 1:numel(rows)
            v = reshape(sscanf(rows{k}, '%x'), 1, []);
            table(v(1)) = v(2:end);
        end

        % Greek small vowels with an iota subscript.
        for k = 0:7
            table(8064 + k) = [7944 + k, 921];
            table(8080 + k) = [7976 + k, 921];
            table(8096 + k) = [8040 + k, 921];
        end
    end
    map = table;
end
