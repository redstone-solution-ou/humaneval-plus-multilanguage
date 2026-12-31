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

    % A subsequence takes any brackets of STR in their order: a nested one
    % exists exactly when '[[]]' is a subsequence, that is when the second
    % opening bracket is before the second-to-last closing bracket.
    opening = find(str == '[');
    closing = find(str == ']');
    tf = numel(opening) >= 2 && numel(closing) >= 2 ...
        && opening(2) < closing(end - 1);
end
