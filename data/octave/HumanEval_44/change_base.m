function result = change_base(x, base)
%CHANGE_BASE Change the numerical base of the input number x to base.
%   RESULT = CHANGE_BASE(X, BASE) returns the representation of the
%   non-negative integer X in base BASE, as a char row vector.
%   Base numbers are less than 10.
%
%   Examples:
%       change_base(8, 3)
%       % ans = '22'
%       change_base(8, 2)
%       % ans = '1000'
%       change_base(7, 2)
%       % ans = '111'

    if x == 0
        result = '0';
        return;
    end
    result = '';
    while x > 0
        digit = mod(x, base);
        result = [char('0' + digit), result];
        x = (x - digit) / base;
    end
end
