function depths = parse_nested_parens(paren_string)
%PARSE_NESTED_PARENS Deepest nesting level of each group of parentheses.
%   DEPTHS = PARSE_NESTED_PARENS(PAREN_STRING) takes a char row vector that
%   holds multiple groups of nested parentheses separated by spaces. For each
%   group, it outputs the deepest level of nesting of parentheses. DEPTHS is
%   a row vector of doubles with one element per group, or zeros(1, 0) when
%   there are no groups.
%
%   E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
%
%   Example:
%       parse_nested_parens('(()()) ((())) () ((())()())')
%       % returns [2, 3, 1, 3]

    groups = regexp(paren_string, '[^ ]+', 'match');
    depths = zeros(1, numel(groups));
    for k = 1:numel(groups)
        depths(k) = max_depth(groups{k});
    end
end

function d = max_depth(group)
%MAX_DEPTH Deepest nesting level of a single group.
    steps = double(group == '(') - double(group == ')');
    d = max([0, cumsum(steps)]);
end
