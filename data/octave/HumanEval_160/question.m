function result = do_algebra(operator, operand)
%DO_ALGEBRA Build an algebraic expression from two lists and evaluate it.
%   RESULT = DO_ALGEBRA(OPERATOR, OPERAND) takes OPERATOR, a row cell array
%   of char vectors that hold basic algebra operations, and OPERAND, a row
%   vector of integers. It places the operations between the operands, in
%   order, and returns the value of the resulting expression.
%
%   The basic algebra operations:
%     Addition       ( '+' )
%     Subtraction    ( '-' )
%     Multiplication ( '*' )
%     Floor division ( '//' )
%     Exponentiation ( '**' )
%
%   The usual precedence applies: '**' binds tightest and is evaluated from
%   right to left, then '*' and '//' from left to right, then '+' and '-'
%   from left to right.
%
%   Example:
%     operator = {'+', '*', '-'};
%     operand = [2, 3, 4, 5];
%     result = do_algebra(operator, operand)   % 2 + 3 * 4 - 5
%     % result = 9
%
%   Notes:
%     The length of OPERATOR is equal to the length of OPERAND minus one.
%     OPERAND holds non-negative integers.
%     OPERATOR has at least one operation, and OPERAND has at least two
%     operands.
%     RESULT is a double that holds the exact integer value. Its magnitude
%     is at most 2^53, but intermediate values can be larger than that.

    error('not implemented');
end
