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
    error('not implemented');
end
