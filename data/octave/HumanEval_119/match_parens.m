function result = match_parens(lst)
%MATCH_PARENS Check if two strings of parentheses can form a good string.
%   RESULT = MATCH_PARENS(LST) takes a cell array LST of two char vectors,
%   both of which consist of open parentheses '(' or close parentheses ')'
%   only. The job is to check if it is possible to concatenate the two
%   char vectors in some order, so that the resulting string is good.
%
%   A string S is considered to be good if and only if all parentheses in S
%   are balanced. For example: the string '(())()' is good, while the string
%   '())' is not.
%
%   RESULT is the char vector 'Yes' if there is a way to make a good string,
%   and 'No' otherwise.
%
%   Examples:
%       match_parens({'()(', ')'})   % returns 'Yes'
%       match_parens({')', ')'})     % returns 'No'

    if is_good([lst{1}, lst{2}]) || is_good([lst{2}, lst{1}])
        result = 'Yes';
    else
        result = 'No';
    end
end

function tf = is_good(s)
%IS_GOOD True if all parentheses in S are balanced.
    depth = cumsum((s == '(') - (s == ')'));
    tf = isempty(depth) || (all(depth >= 0) && depth(end) == 0);
end
