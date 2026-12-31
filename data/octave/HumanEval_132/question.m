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

    error('not implemented');
end
