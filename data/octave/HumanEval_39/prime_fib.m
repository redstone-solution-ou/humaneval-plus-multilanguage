function f = prime_fib(n)
%PRIME_FIB  N-th number that is both a Fibonacci number and prime.
%   F = PRIME_FIB(N) returns the N-th number that is a Fibonacci number
%   and is also prime. N is a positive integer (a double), and F is an
%   int64 scalar, because F can be greater than flintmax.
%
%   Examples:
%       prime_fib(1)   % returns int64(2)
%       prime_fib(2)   % returns int64(3)
%       prime_fib(3)   % returns int64(5)
%       prime_fib(4)   % returns int64(13)
%       prime_fib(5)   % returns int64(89)

    previous = int64(1);
    f = int64(2);
    count = 0;
    while true
        if is_prime_int64(f)
            count = count + 1;
            if count == n
                return;
            end
        end
        next = previous + f;
        previous = f;
        f = next;
    end
end

function tf = is_prime_int64(m)
% Deterministic Miller-Rabin test for an int64 scalar.
    bases = int64([2 3 5 7 11 13 17 19 23 29 31 37]);
    tf = false;
    if m < 2
        return;
    end
    for k = 1:numel(bases)
        if m == bases(k)
            tf = true;
            return;
        end
        if mod(m, bases(k)) == 0
            return;
        end
    end

    two = int64(2);
    d = m - int64(1);
    s = 0;
    while mod(d, two) == 0
        d = d / two;
        s = s + 1;
    end

    for k = 1:numel(bases)
        x = pow_mod(bases(k), d, m);
        if x == 1 || x == m - int64(1)
            continue;
        end
        composite = true;
        for r = 1:(s - 1)
            x = mul_mod(x, x, m);
            if x == m - int64(1)
                composite = false;
                break;
            end
        end
        if composite
            return;
        end
    end
    tf = true;
end

function r = pow_mod(b, e, m)
% b^e modulo m, with int64 scalars.
    two = int64(2);
    r = int64(1);
    b = mod(b, m);
    while e > 0
        bit = mod(e, two);
        if bit == 1
            r = mul_mod(r, b, m);
        end
        e = (e - bit) / two;
        if e > 0
            b = mul_mod(b, b, m);
        end
    end
end

function r = mul_mod(a, b, m)
% a*b modulo m by doubling and adding, without overflow for m < 2^62.
    two = int64(2);
    r = int64(0);
    while b > 0
        bit = mod(b, two);
        if bit == 1
            r = r + a;
            if r >= m
                r = r - m;
            end
        end
        a = a + a;
        if a >= m
            a = a - m;
        end
        b = (b - bit) / two;
    end
end
