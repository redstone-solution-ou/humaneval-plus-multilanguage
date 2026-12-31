function result = check_if_last_char_is_a_letter(txt)
%CHECK_IF_LAST_CHAR_IS_A_LETTER Test for a single letter at the end of a text.
%   RESULT = CHECK_IF_LAST_CHAR_IS_A_LETTER(TXT) returns true if the last
%   character of the char row vector TXT is an alphabetical character
%   (a-z or A-Z) and is not a part of a word, and false otherwise.
%   RESULT is a logical scalar.
%
%   Note: a "word" is a group of characters separated by space (' ').
%
%   Examples:
%       check_if_last_char_is_a_letter('apple pie')    % returns false
%       check_if_last_char_is_a_letter('apple pi e')   % returns true
%       check_if_last_char_is_a_letter('apple pi e ')  % returns false
%       check_if_last_char_is_a_letter('')             % returns false

    if isempty(txt)
        result = false;
        return;
    end

    last = txt(end);
    isAlpha = (last >= 'a' && last <= 'z') || (last >= 'A' && last <= 'Z');
    standsAlone = numel(txt) == 1 || txt(end - 1) == ' ';
    result = isAlpha && standsAlone;
end
