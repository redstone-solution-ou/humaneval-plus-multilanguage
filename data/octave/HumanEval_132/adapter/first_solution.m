function tf = is_nested(str)
%IS_NESTED True if a bracket string contains a nested valid subsequence.
%   TF = IS_NESTED(STR) takes a char row vector STR that contains only square
%   brackets. TF is the logical value true if and only if there is a valid
%   subsequence of brackets where at least one bracket in the subsequence is
%   nested.
%
%   Examples:
%       is_nested('[[]]')            % returns true
%       is_nested('[]]]]]]][[[[[]')  % returns false
%       is_nested('[][]')            % returns false
%       is_nested('[]')              % returns false
%       is_nested('[[][]]')          % returns true
%       is_nested('[[]][[')          % returns true

    % A nested valid subsequence exists exactly when '[[]]' is a subsequence:
    % at least two closing brackets must follow the second opening bracket.
    opening = find(str == '[', 2);
    if numel(opening) < 2
        tf = false;
        return;
    end
    tf = sum(str(opening(2)+1:end) == ']') >= 2;
end
