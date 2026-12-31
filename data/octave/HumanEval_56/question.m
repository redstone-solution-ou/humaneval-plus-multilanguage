function tf = correct_bracketing(brackets)
%CORRECT_BRACKETING True if every opening bracket has a matching closing bracket.
%   TF = CORRECT_BRACKETING(BRACKETS) takes a char row vector BRACKETS that
%   consists of '<' and '>'. It returns the logical value true if every
%   opening bracket has a corresponding closing bracket, and false otherwise.
%
%   Examples:
%       correct_bracketing('<')       % returns false
%       correct_bracketing('<>')      % returns true
%       correct_bracketing('<<><>>')  % returns true
%       correct_bracketing('><<>')    % returns false

    error('not implemented');
end
