function test_solution()
  chunk_0000();
  disp('OK');
end

function chunk_0000()
  check(0, 10, '55');
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 1, '1');
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 8, '21');
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 11, '89');
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 12, '144');
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 0, '0');
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 0, '0');
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 1, '1');
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 16, '987');
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, 2, '1');
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, 17, '1597');
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, 15, '610');
  printf("ok 11 HEP_OK_TOKEN\n");
  check(12, 14, '377');
  printf("ok 12 HEP_OK_TOKEN\n");
  check(13, 63, '6557470319842');
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, 64, '10610209857723');
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, 13, '233');
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, 3, '2');
  printf("ok 16 HEP_OK_TOKEN\n");
  check(17, 71, '308061521170129');
  printf("ok 17 HEP_OK_TOKEN\n");
  check(18, 72, '498454011879264');
  printf("ok 18 HEP_OK_TOKEN\n");
  check(19, 70, '190392490709135');
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, 35, '9227465');
  printf("ok 20 HEP_OK_TOKEN\n");
  check(21, 62, '4052739537881');
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, 69, '117669030460994');
  printf("ok 22 HEP_OK_TOKEN\n");
  check(23, 36, '14930352');
  printf("ok 23 HEP_OK_TOKEN\n");
  check(24, 34, '5702887');
  printf("ok 24 HEP_OK_TOKEN\n");
  check(25, 61, '2504730781961');
  printf("ok 25 HEP_OK_TOKEN\n");
  check(26, 67, '44945570212853');
  printf("ok 26 HEP_OK_TOKEN\n");
  check(27, 4, '3');
  printf("ok 27 HEP_OK_TOKEN\n");
  check(28, 5, '5');
  printf("ok 28 HEP_OK_TOKEN\n");
  check(29, 66, '27777890035288');
  printf("ok 29 HEP_OK_TOKEN\n");
  check(30, 65, '17167680177565');
  printf("ok 30 HEP_OK_TOKEN\n");
  check(31, 74, '1304969544928657');
  printf("ok 31 HEP_OK_TOKEN\n");
  check(32, 73, '806515533049393');
  printf("ok 32 HEP_OK_TOKEN\n");
  check(33, 75, '2111485077978050');
  printf("ok 33 HEP_OK_TOKEN\n");
  check(34, 44, '701408733');
  printf("ok 34 HEP_OK_TOKEN\n");
  check(35, 28, '317811');
  printf("ok 35 HEP_OK_TOKEN\n");
  check(36, 18, '2584');
  printf("ok 36 HEP_OK_TOKEN\n");
  check(37, 6, '8');
  printf("ok 37 HEP_OK_TOKEN\n");
  check(38, 45, '1134903170');
  printf("ok 38 HEP_OK_TOKEN\n");
  check(39, 68, '72723460248141');
  printf("ok 39 HEP_OK_TOKEN\n");
  check(40, 29, '514229');
  printf("ok 40 HEP_OK_TOKEN\n");
  check(41, 7, '13');
  printf("ok 41 HEP_OK_TOKEN\n");
  check(42, 27, '196418');
  printf("ok 42 HEP_OK_TOKEN\n");
  check(43, 86, '420196140727489673');
  printf("ok 43 HEP_OK_TOKEN\n");
  check(44, 60, '1548008755920');
  printf("ok 44 HEP_OK_TOKEN\n");
end

function check(c, n, expected_text)
    % The expected value is a decimal string, so that no digit is lost
    % above flintmax.
    expected = parse_int64(expected_text);
    result = fib(n);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: got %s, expected %s', c, shown, expected_text);
    end
end

function value = parse_int64(text)
    negative = text(1) == '-';
    if negative
        text = text(2:end);
    end
    value = int64(0);
    for k = 1:numel(text)
        digit = int64(double(text(k)) - double('0'));
        if negative
            value = value * int64(10) - digit;
        else
            value = value * int64(10) + digit;
        end
    end
end
