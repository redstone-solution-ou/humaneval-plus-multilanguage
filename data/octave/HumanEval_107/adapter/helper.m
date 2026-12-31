function check(c, n, expected)
    [evenCount, oddCount] = even_odd_palindrome(n);
    ok = isnumeric(evenCount) && isnumeric(oddCount) ...
        && isequal(evenCount, expected(1)) && isequal(oddCount, expected(2));
    if ~ok
        error('case %d: got evenCount = %s, oddCount = %s, expected evenCount = %d, oddCount = %d', ...
            c, show_value(evenCount), show_value(oddCount), expected(1), expected(2));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = sprintf('<%s>', class(v));
    end
end
