function test_solution()
  chunk_0000();
  disp('OK');
end

function chunk_0000()
  check(0, 1, 1);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 2, 18);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 3, 180);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 4, 1800);
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 5, 18000);
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 6, 180000);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 10, 1800000000);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 12, 180000000000);
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 15, 180000000000000);
  printf("ok 8 HEP_OK_TOKEN\n");
  check(11, 8, 18000000);
  printf("ok 11 HEP_OK_TOKEN\n");
  check(16, 14, 18000000000000);
  printf("ok 16 HEP_OK_TOKEN\n");
  check(19, 13, 1800000000000);
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, 9, 180000000);
  printf("ok 20 HEP_OK_TOKEN\n");
  check(25, 7, 1800000);
  printf("ok 25 HEP_OK_TOKEN\n");
  check(28, 16, 1800000000000000);
  printf("ok 28 HEP_OK_TOKEN\n");
  check(33, 11, 18000000000);
  printf("ok 33 HEP_OK_TOKEN\n");
end

function check(c, n, expected)
    result = starts_one_ends(n);
    if ~(isnumeric(result) && isequal(result, expected))
        if isnumeric(result) && isscalar(result)
            shown = sprintf('%.17g', result);
        else
            shown = sprintf('a %s value of size [%s]', class(result), num2str(size(result)));
        end
        error('case %d: got %s, expected %.17g', c, shown, expected);
    end
end
