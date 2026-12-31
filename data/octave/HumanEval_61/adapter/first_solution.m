function result = correct_bracketing(brackets)
%CORRECT_BRACKETING True if the brackets are correctly balanced.
%   RESULT = CORRECT_BRACKETING(BRACKETS) takes a char row vector BRACKETS
%   of '(' and ')' characters. RESULT is a logical scalar: true if every
%   opening bracket has a corresponding closing bracket, and false otherwise.
%
%   Examples:
%      correct_bracketing('(')        % returns false
%      correct_bracketing('()')       % returns true
%      correct_bracketing('(()())')   % returns true
%      correct_bracketing(')(()')     % returns false

    depth = 0;
    for k = 1:numel(brackets)
        if brackets(k) == '('
            depth = depth + 1;
        elseif brackets(k) == ')'
            depth = depth - 1;
            if depth < 0
                result = false;
                return;
            end
        end
    end
    result = (depth == 0);
end
