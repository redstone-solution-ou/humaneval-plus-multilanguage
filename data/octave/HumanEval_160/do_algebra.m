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

    % Intermediate values are non-negative big integers: row vectors of
    % base 1e6 limbs, least significant first, with no leading zero limbs.
    values = cell(1, numel(operand));
    for k = 1:numel(operand)
        values{k} = big_from_double(double(operand(k)));
    end

    % Exponentiation, from right to left.
    for k = numel(operator):-1:1
        if strcmp(operator{k}, '**')
            values{k} = big_power(values{k}, values{k + 1});
            values(k + 1) = [];
            operator(k) = [];
        end
    end

    % Products and floor divisions form terms. The added terms and the
    % subtracted terms are summed separately, so no value is negative.
    totals = {zeros(1, 0), zeros(1, 0)};
    side = 1;
    term = values{1};
    for k = 1:numel(operator)
        switch operator{k}
            case '*'
                term = big_multiply(term, values{k + 1});
            case '//'
                term = big_divide(term, values{k + 1});
            case {'+', '-'}
                totals{side} = big_add(totals{side}, term);
                term = values{k + 1};
                if strcmp(operator{k}, '+')
                    side = 1;
                else
                    side = 2;
                end
            otherwise
                error('unknown operator: %s', operator{k});
        end
    end
    totals{side} = big_add(totals{side}, term);

    if big_compare(totals{1}, totals{2}) >= 0
        result = big_to_double(big_subtract(totals{1}, totals{2}));
    else
        result = -big_to_double(big_subtract(totals{2}, totals{1}));
    end
end

function limbs = big_from_double(x)
    limbs = zeros(1, 0);
    while x > 0
        limbs(end + 1) = mod(x, 1e6);
        x = floor(x / 1e6);
    end
end

function x = big_to_double(limbs)
    x = 0;
    for k = numel(limbs):-1:1
        x = x * 1e6 + limbs(k);
    end
end

function limbs = big_normalize(limbs)
% Propagate the carries (or borrows) and remove the leading zero limbs.
    carry = 0;
    for k = 1:numel(limbs)
        v = limbs(k) + carry;
        carry = floor(v / 1e6);
        limbs(k) = v - carry * 1e6;
    end
    while carry > 0
        limbs(end + 1) = mod(carry, 1e6);
        carry = floor(carry / 1e6);
    end
    last = find(limbs, 1, 'last');
    if isempty(last)
        limbs = zeros(1, 0);
    else
        limbs = limbs(1:last);
    end
end

function order = big_compare(a, b)
    if numel(a) ~= numel(b)
        order = sign(numel(a) - numel(b));
        return;
    end
    k = find(a ~= b, 1, 'last');
    if isempty(k)
        order = 0;
    else
        order = sign(a(k) - b(k));
    end
end

function c = big_add(a, b)
    n = max(numel(a), numel(b));
    c = big_normalize([a, zeros(1, n - numel(a))] + [b, zeros(1, n - numel(b))]);
end

function c = big_subtract(a, b)
% Requires a >= b.
    c = big_normalize(a - [b, zeros(1, numel(a) - numel(b))]);
end

function c = big_multiply(a, b)
    if isempty(a) || isempty(b)
        c = zeros(1, 0);
        return;
    end
    n = numel(b);
    c = zeros(1, numel(a) + n);
    for k = 1:numel(a)
        c(k:k + n - 1) = c(k:k + n - 1) + a(k) * b;
    end
    c = big_normalize(c);
end

function quotient = big_divide(a, b)
% Floor division by long division, one limb at a time.
    if isempty(b)
        error('division by zero');
    end
    quotient = zeros(1, numel(a));
    remainder = zeros(1, 0);
    low = max(1, numel(b) - 2);
    lead = big_to_double(b(low:end));
    for k = numel(a):-1:1
        remainder = big_normalize([a(k), remainder]);
        % Estimate the limb from the leading limbs, then correct it.
        q = floor(big_to_double(remainder(low:end)) / lead);
        product = big_normalize(q * b);
        while big_compare(product, remainder) > 0
            q = q - 1;
            product = big_subtract(product, b);
        end
        remainder = big_subtract(remainder, product);
        while big_compare(remainder, b) >= 0
            q = q + 1;
            remainder = big_subtract(remainder, b);
        end
        quotient(k) = q;
    end
    quotient = big_normalize(quotient);
end

function c = big_power(base, exponent)
    if isempty(exponent)
        c = 1;
        return;
    end
    if isempty(base) || isequal(base, 1)
        c = base;
        return;
    end
    e = big_to_double(exponent);
    c = 1;
    while e > 0
        if mod(e, 2) == 1
            c = big_multiply(c, base);
        end
        e = floor(e / 2);
        if e > 0
            base = big_multiply(base, base);
        end
    end
end
