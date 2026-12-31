function test_solution()
  chunk_0000();
  disp('OK');
end

function chunk_0000()
  check(0, 5, [1, 2, 6, 24, 15]);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 7, [1, 2, 6, 24, 15, 720, 28]);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 1, [1]);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 3, [1, 2, 6]);
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 0, zeros(1, 0));
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 2, [1, 2]);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 4, [1, 2, 6, 24]);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 6, [1, 2, 6, 24, 15, 720]);
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 8, [1, 2, 6, 24, 15, 720, 28, 40320]);
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, 10, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800]);
  printf("ok 9 HEP_OK_TOKEN\n");
  check(11, 15, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120]);
  printf("ok 11 HEP_OK_TOKEN\n");
  check(13, 12, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600]);
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, 11, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66]);
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, 9, [1, 2, 6, 24, 15, 720, 28, 40320, 45]);
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, 19, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000, 190]);
  printf("ok 16 HEP_OK_TOKEN\n");
  check(21, 13, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91]);
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, 18, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000]);
  printf("ok 22 HEP_OK_TOKEN\n");
  check(28, 16, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000]);
  printf("ok 28 HEP_OK_TOKEN\n");
  check(32, 17, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153]);
  printf("ok 32 HEP_OK_TOKEN\n");
  check(33, 14, [1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200]);
  printf("ok 33 HEP_OK_TOKEN\n");
end

function check(c, n, expected)
    result = f(n);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: f(%d) returned %s, expected %s', ...
            c, n, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
