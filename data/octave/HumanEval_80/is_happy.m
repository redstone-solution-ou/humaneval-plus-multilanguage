function tf = is_happy(s)
%IS_HAPPY Check whether a string is happy.
%   TF = IS_HAPPY(S) returns true if the char row vector S is happy, and
%   false otherwise. A string is happy if its length is at least 3 and
%   every 3 consecutive letters are distinct.
%
%   S holds the UTF-8 bytes of the string. A letter is a whole character
%   (a code point), which can take more than one byte.
%
%   TF is a logical scalar.
%
%   Examples:
%      is_happy('a')     returns false
%      is_happy('aa')    returns false
%      is_happy('abcd')  returns true
%      is_happy('aabb')  returns false
%      is_happy('adb')   returns true
%      is_happy('xyy')   returns false

    k = character_keys(s);
    tf = numel(k) >= 3 ...
        && all(k(1:end-1) ~= k(2:end)) ...
        && all(k(1:end-2) ~= k(3:end));
end

function keys = character_keys(s)
%CHARACTER_KEYS Map each UTF-8 character of S to a distinct number.
    bytes = double(s);
    keys = zeros(1, numel(bytes));
    n = 0;
    for i = 1:numel(bytes)
        b = bytes(i);
        if n > 0 && b >= 128 && b < 192
            % Continuation byte: extend the current character.
            keys(n) = keys(n) * 64 + (b - 128);
        else
            n = n + 1;
            keys(n) = b;
        end
    end
    keys = keys(1:n);
end
