function result = solve(s)
%SOLVE Swap the case of the letters of a string, or reverse the string.
%   RESULT = SOLVE(S) takes a char row vector S. Each character of S that is
%   a letter has its case reversed, from lower to upper or vice versa, and
%   every other character is kept as it is. If S contains no letters, RESULT
%   is S with its characters in reverse order.
%
%   S and RESULT hold UTF-8 encoded text. A character is a Unicode code
%   point, not a byte or a UTF-16 unit, so it can span several elements of
%   the char array. A letter is any code point of the Unicode categories
%   L* (Lu, Ll, Lt, Lm, Lo). A letter that is neither uppercase nor lowercase
%   (for example a CJK ideograph or a titlecase letter) counts as a letter
%   and is kept as it is. Each letter is converted on its own, with the full
%   Unicode case mapping, which can give more than one character (for
%   example, U+00DF becomes 'SS').
%
%   Examples:
%      solve('1234')   % returns '4321'
%      solve('ab')     % returns 'AB'
%      solve('#a@C')   % returns '#A@c'
    if isempty(s)
        result = '';
        return;
    end

    % toupper and tolower warn when a conversion changes the byte count.
    state = warning('off', 'Octave:multi_byte_char_length');
    restore = onCleanup(@() warning(state));

    chars = split_chars(s);
    has_letter = false;
    swapped = chars;
    for k = 1:numel(chars)
        if is_letter(chars{k})
            has_letter = true;
            swapped{k} = swap_case(chars{k});
        end
    end

    if has_letter
        result = [swapped{:}];
    else
        result = [chars{end:-1:1}];
    end
end

function chars = split_chars(s)
% Split UTF-8 text into a cell array with one code point per cell.
    bytes = double(uint8(s));
    first = find(bytes < 128 | bytes >= 192);
    last = [first(2:end) - 1, numel(s)];
    chars = cell(1, numel(first));
    for k = 1:numel(first)
        chars{k} = s(first(k):last(k));
    end
end

function tf = is_letter(c)
    if numel(c) == 1
        tf = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
    else
        tf = ~isempty(regexp(c, '\p{L}', 'match'));
    end
end

function out = swap_case(c)
    if numel(c) == 1
        if c >= 'a'
            out = upper(c);
        else
            out = lower(c);
        end
        return;
    end
    % U+0131 loses one byte in uppercase, and U+0250 gains one.
    up = convert(@toupper, c, char([196 177]), char([201 144]));
    % U+2126 loses one byte in lowercase, and U+023A gains one.
    lo = convert(@tolower, c, char([226 132 166]), char([200 186]));
    if strcmp(up, c)
        out = lo;
    elseif strcmp(lo, c)
        out = up;
    else
        out = c;    % a titlecase letter has both mappings
    end
end

function out = convert(fcn, c, shrinking, growing)
% Convert the case of one code point. toupper and tolower only convert
% multibyte text when the total byte count stays the same, so characters
% with the opposite change of length are appended to compensate, and their
% converted form is then removed.
    out = fcn(c);
    if ~strcmp(out, c)
        return;
    end
    pads = {shrinking, growing};
    change = [-1, 1];
    for k = 1:4
        for p = 1:2
            text = [c, repmat(pads{p}, 1, k)];
            converted = fcn(text);
            if ~strcmp(converted, text)
                pad_length = k * (numel(pads{p}) + change(p));
                out = converted(1:end - pad_length);
                return;
            end
        end
    end
end
