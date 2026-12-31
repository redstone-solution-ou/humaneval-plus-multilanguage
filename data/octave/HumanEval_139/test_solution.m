function test_solution()
  chunk_0000();
  disp('OK');
end

function chunk_0000()
  check(0, 4, 288);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 5, 34560);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 7, 125411328000);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 1, 1);
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 2, 2);
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 3, 12);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 6, 24883200);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 8, 5056584744960000);
  printf("ok 7 HEP_OK_TOKEN\n");
end

function check(c, n, expected)
    result = special_factorial(n);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        error('case %d: special_factorial(%d) returned %s, expected %s', ...
            c, n, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
