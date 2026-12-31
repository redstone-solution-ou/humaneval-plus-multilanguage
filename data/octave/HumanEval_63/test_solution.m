function test_solution()
  chunk_0000();
  chunk_0001();
  disp('OK');
end

function chunk_0000()
  check(0, 2, 1);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, 1, 0);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, 5, 4);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, 8, 24);
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, 10, 81);
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, 12, 274);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, 14, 927);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, 20, 35890);
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, 0, 0);
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, 15, 1705);
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, 23, 223317);
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, 21, 66012);
  printf("ok 11 HEP_OK_TOKEN\n");
  check(12, 25, 755476);
  printf("ok 12 HEP_OK_TOKEN\n");
  check(13, 13, 504);
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, 19, 19513);
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, 57, 222332455004452);
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, 22, 121415);
  printf("ok 16 HEP_OK_TOKEN\n");
  check(17, 24, 410744);
  printf("ok 17 HEP_OK_TOKEN\n");
  check(18, 56, 120879712950776);
  printf("ok 18 HEP_OK_TOKEN\n");
  check(19, 18, 10609);
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, 0, 0);
  printf("ok 20 HEP_OK_TOKEN\n");
  check(21, 1, 0);
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, 58, 408933139743937);
  printf("ok 22 HEP_OK_TOKEN\n");
  check(23, 11, 149);
  printf("ok 23 HEP_OK_TOKEN\n");
  check(24, 26, 1389537);
  printf("ok 24 HEP_OK_TOKEN\n");
  check(25, 60, 1383410902447554);
  printf("ok 25 HEP_OK_TOKEN\n");
  check(26, 4, 2);
  printf("ok 26 HEP_OK_TOKEN\n");
  check(27, 59, 752145307699165);
  printf("ok 27 HEP_OK_TOKEN\n");
  check(28, 16, 3136);
  printf("ok 28 HEP_OK_TOKEN\n");
  check(29, 27, 2555757);
  printf("ok 29 HEP_OK_TOKEN\n");
  check(30, 28, 4700770);
  printf("ok 30 HEP_OK_TOKEN\n");
  check(31, 3, 1);
  printf("ok 31 HEP_OK_TOKEN\n");
  check(32, 17, 5768);
  printf("ok 32 HEP_OK_TOKEN\n");
  check(33, 61, 2544489349890656);
  printf("ok 33 HEP_OK_TOKEN\n");
  check(34, 62, 4680045560037375);
  printf("ok 34 HEP_OK_TOKEN\n");
  check(35, 29, 8646064);
  printf("ok 35 HEP_OK_TOKEN\n");
  check(36, 30, 15902591);
  printf("ok 36 HEP_OK_TOKEN\n");
  check(37, 31, 29249425);
  printf("ok 37 HEP_OK_TOKEN\n");
  check(38, 32, 53798080);
  printf("ok 38 HEP_OK_TOKEN\n");
  check(39, 48, 922906855808);
  printf("ok 39 HEP_OK_TOKEN\n");
  check(40, 47, 501774317241);
  printf("ok 40 HEP_OK_TOKEN\n");
  check(41, 46, 272809183135);
  printf("ok 41 HEP_OK_TOKEN\n");
  check(42, 55, 65720971788709);
  printf("ok 42 HEP_OK_TOKEN\n");
  check(43, 49, 1697490356184);
  printf("ok 43 HEP_OK_TOKEN\n");
  check(44, 50, 3122171529233);
  printf("ok 44 HEP_OK_TOKEN\n");
  check(45, 51, 5742568741225);
  printf("ok 45 HEP_OK_TOKEN\n");
  check(46, 52, 10562230626642);
  printf("ok 46 HEP_OK_TOKEN\n");
  check(47, 53, 19426970897100);
  printf("ok 47 HEP_OK_TOKEN\n");
  check(48, 54, 35731770264967);
  printf("ok 48 HEP_OK_TOKEN\n");
  check(49, 33, 98950096);
  printf("ok 49 HEP_OK_TOKEN\n");
end

function chunk_0001()
  check(51, 34, 181997601);
  printf("ok 51 HEP_OK_TOKEN\n");
  check(52, 63, 8607945812375585);
  printf("ok 52 HEP_OK_TOKEN\n");
  check(53, 45, 148323355432);
  printf("ok 53 HEP_OK_TOKEN\n");
  check(59, 43, 43844049029);
  printf("ok 59 HEP_OK_TOKEN\n");
  check(60, 9, 44);
  printf("ok 60 HEP_OK_TOKEN\n");
  check(61, 35, 334745777);
  printf("ok 61 HEP_OK_TOKEN\n");
  check(62, 44, 80641778674);
  printf("ok 62 HEP_OK_TOKEN\n");
end

function check(c, n, expected)
    result = fibfib(n);
    if ~(isnumeric(result) && isequal(result, expected))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result, 17);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: fibfib(%d) returned %s, expected %s', ...
            c, n, shown, mat2str(expected, 17));
    end
end
