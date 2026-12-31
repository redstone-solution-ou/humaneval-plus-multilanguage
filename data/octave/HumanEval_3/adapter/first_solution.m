function result = below_zero(operations)
%BELOW_ZERO Detect whether a bank account balance ever falls below zero.
%   RESULT = BELOW_ZERO(OPERATIONS) takes a row vector OPERATIONS of deposit
%   (positive) and withdrawal (negative) operations on a bank account that
%   starts with zero balance. RESULT is the logical scalar true if at any
%   point the balance of the account falls below zero, and false otherwise.
%   OPERATIONS can be empty (zeros(1, 0)).
%
%   Examples:
%       below_zero([1, 2, 3])
%       % returns false
%
%       below_zero([1, 2, -4, 5])
%       % returns true

    result = false;
    balance = 0;
    for k = 1:numel(operations)
        balance = balance + operations(k);
        if balance < 0
            result = true;
            return;
        end
    end
end
