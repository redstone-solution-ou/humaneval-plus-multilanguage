function test_solution()
  chunk_0000();
  chunk_0001();
  disp('OK');
end

function chunk_0000()
  check(0, 5, 4);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 8, 28);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 10, 104);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 12, 386);
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 1, 0);
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 2, 2);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 3, 0);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 4, 2);
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 6, 8);
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, 7, 14);
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, 9, 54);
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, 11, 200);
  printf("ok 11 HEP_OK_TOKEN\n");
  check(12, 15, 2764);
  printf("ok 12 HEP_OK_TOKEN\n");
  check(13, 20, 73552);
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, 19, 38158);
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, 21, 141776);
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, 16, 5328);
  printf("ok 16 HEP_OK_TOKEN\n");
  check(17, 17, 10270);
  printf("ok 17 HEP_OK_TOKEN\n");
  check(18, 14, 1434);
  printf("ok 18 HEP_OK_TOKEN\n");
  check(19, 18, 19796);
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, 22, 273282);
  printf("ok 20 HEP_OK_TOKEN\n");
  check(21, 0, 0);
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, 13, 744);
  printf("ok 22 HEP_OK_TOKEN\n");
  check(23, 23, 526768);
  printf("ok 23 HEP_OK_TOKEN\n");
  check(24, 24, 1015378);
  printf("ok 24 HEP_OK_TOKEN\n");
  check(25, 41, 71083647136);
  printf("ok 25 HEP_OK_TOKEN\n");
  check(26, 25, 1957204);
  printf("ok 26 HEP_OK_TOKEN\n");
  check(28, 26, 3772632);
  printf("ok 28 HEP_OK_TOKEN\n");
  check(29, 27, 7271982);
  printf("ok 29 HEP_OK_TOKEN\n");
  check(33, 40, 36877489824);
  printf("ok 33 HEP_OK_TOKEN\n");
  check(37, 39, 19131675294);
  printf("ok 37 HEP_OK_TOKEN\n");
  check(39, 28, 14017196);
  printf("ok 39 HEP_OK_TOKEN\n");
  check(40, 29, 27019014);
  printf("ok 40 HEP_OK_TOKEN\n");
  check(44, 30, 52080824);
  printf("ok 44 HEP_OK_TOKEN\n");
  check(47, 31, 100389016);
  printf("ok 47 HEP_OK_TOKEN\n");
  check(48, 32, 193506050);
  printf("ok 48 HEP_OK_TOKEN\n");
  check(49, 33, 372994904);
  printf("ok 49 HEP_OK_TOKEN\n");
  check(50, 34, 718970794);
  printf("ok 50 HEP_OK_TOKEN\n");
  check(51, 42, 137018135298);
  printf("ok 51 HEP_OK_TOKEN\n");
  check(52, 43, 264110947552);
  printf("ok 52 HEP_OK_TOKEN\n");
  check(57, 38, 9925323044);
  printf("ok 57 HEP_OK_TOKEN\n");
  check(62, 37, 5149158974);
  printf("ok 62 HEP_OK_TOKEN\n");
  check(63, 44, 509090219810);
  printf("ok 63 HEP_OK_TOKEN\n");
  check(64, 35, 1385860764);
  printf("ok 64 HEP_OK_TOKEN\n");
  check(65, 45, 981302949796);
  printf("ok 65 HEP_OK_TOKEN\n");
  check(68, 36, 2671332512);
  printf("ok 68 HEP_OK_TOKEN\n");
  check(74, 50, 26112283777288);
  printf("ok 74 HEP_OK_TOKEN\n");
  check(75, 46, 1891522252456);
  printf("ok 75 HEP_OK_TOKEN\n");
  check(76, 49, 13546793363542);
  printf("ok 76 HEP_OK_TOKEN\n");
  check(77, 51, 50333045302120);
  printf("ok 77 HEP_OK_TOKEN\n");
end

function chunk_0001()
  check(78, 47, 3646026369614);
  printf("ok 78 HEP_OK_TOKEN\n");
  check(81, 52, 97020064234626);
  printf("ok 81 HEP_OK_TOKEN\n");
  check(82, 48, 7027941791676);
  printf("ok 82 HEP_OK_TOKEN\n");
  check(83, 53, 187012186677576);
  printf("ok 83 HEP_OK_TOKEN\n");
  check(86, 54, 360477579991610);
  printf("ok 86 HEP_OK_TOKEN\n");
  check(97, 55, 694842876205932);
  printf("ok 97 HEP_OK_TOKEN\n");
end

function check(c, n, expected)
    result = fib4(n);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
