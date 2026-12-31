function tf = same_chars(s0, s1)
%SAME_CHARS Check if two words have the same characters.
%   TF = SAME_CHARS(S0, S1) returns true if the char row vectors S0 and S1
%   contain the same set of characters, regardless of the order and of the
%   number of occurrences of each character, and false otherwise.
%
%   S0 and S1 hold the UTF-8 bytes of the words. A character is a Unicode
%   code point, not a byte.
%
%   Examples:
%      same_chars('eabcdzzzz', 'dddzzzzzzzddeddabc')   % returns true
%      same_chars('abcd', 'dddddddabc')                % returns true
%      same_chars('dddddddabc', 'abcd')                % returns true
%      same_chars('eabcd', 'dddddddabc')               % returns false
%      same_chars('abcd', 'dddddddabce')               % returns false
%      same_chars('eabcdzzzz', 'dddzzzzzzzddddabc')    % returns false

    tf = isequal(unique(code_points(s0)), unique(code_points(s1)));
end

function cps = code_points(s)
%CODE_POINTS Decode the UTF-8 bytes of S to a row vector of code points.
    bytes = double(s);
    cps = zeros(1, numel(bytes));
    n = 0;
    for k = 1:numel(bytes)
        b = bytes(k);
        if b >= 128 && b < 192
            % Continuation byte: it extends the current code point.
            cps(n) = cps(n) * 64 + (b - 128);
        else
            n = n + 1;
            if b < 128
                cps(n) = b;
            elseif b < 224
                cps(n) = b - 192;
            elseif b < 240
                cps(n) = b - 224;
            else
                cps(n) = b - 240;
            end
        end
    end
    cps = cps(1:n);
end
