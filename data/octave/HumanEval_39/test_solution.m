function test_solution()
  chunk_0000();
  disp('OK');
end

function chunk_0000()
  check(0, 1, '2');
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 2, '3');
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 3, '5');
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 4, '13');
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 5, '89');
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 6, '233');
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 7, '1597');
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 8, '28657');
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 9, '514229');
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, 10, '433494437');
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, 11, '2971215073');
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, 12, '99194853094755497');
  printf("ok 11 HEP_OK_TOKEN\n");
end

function check(c, n, expected_digits)
% expected_digits holds the decimal digits of the expected int64 value,
% so that no precision is lost above flintmax.
    expected = int64(0);
    for k = 1:numel(expected_digits)
        digit = int64(double(expected_digits(k)) - double('0'));
        expected = expected * int64(10) + digit;
    end
    result = prime_fib(n);
    if ~(isa(result, 'int64') && isscalar(result) && result == expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: prime_fib(%d) returned %s (class %s), expected %s (class int64)', ...
              c, n, shown, class(result), expected_digits);
    end
end
