function check(c, q, w, expected)
    result = will_it_fly(q, w);
    if ~(islogical(result) && isscalar(result) && result == expected)
        error('case %d: got %s (%s), expected %s', c, ...
            strtrim(evalc('disp(result)')), class(result), mat2str(expected));
    end
end
