function total = digitSum(s)
%DIGITSUM Sum of the ASCII codes of the uppercase characters of a string.
%   total = DIGITSUM(s) takes a char row vector s and returns the sum of
%   the ASCII codes of its uppercase characters only, as a double. The
%   result is 0 when s has no uppercase characters.
%
%   Examples:
%       digitSum('')         % returns 0
%       digitSum('abAB')     % returns 131
%       digitSum('abcCd')    % returns 67
%       digitSum('helloE')   % returns 69
%       digitSum('woArBld')  % returns 131
%       digitSum('aAaaaXa')  % returns 153

    codes = double(s(:));
    total = sum(codes(codes >= 65 & codes <= 90));
end
