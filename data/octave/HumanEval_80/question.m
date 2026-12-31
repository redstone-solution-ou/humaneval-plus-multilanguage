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

    error('not implemented');
end
