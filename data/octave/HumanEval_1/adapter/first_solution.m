function groups = separate_paren_groups(paren_string)
%SEPARATE_PAREN_GROUPS Split a string into its top-level parenthesis groups.
%   GROUPS = SEPARATE_PAREN_GROUPS(PAREN_STRING) takes a char row vector
%   containing multiple groups of nested parentheses, separates those groups
%   into separate char row vectors, and returns them in a row cell array
%   (a 1-by-0 cell array when there are no groups).
%
%   Separate groups are balanced (each open brace is properly closed) and
%   not nested within each other. Ignore any spaces in the input.
%
%   Example:
%       separate_paren_groups('( ) (( )) (( )( ))')
%       % returns {'()', '(())', '(()())'}

    parens = paren_string(paren_string == '(' | paren_string == ')');
    groups = cell(1, 0);
    depth = 0;
    first = 1;
    for k = 1:numel(parens)
        if parens(k) == '('
            depth = depth + 1;
        else
            depth = depth - 1;
            if depth == 0
                groups{end + 1} = parens(first:k);
                first = k + 1;
            end
        end
    end
end
