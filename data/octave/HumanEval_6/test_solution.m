function test_solution()
  chunk_0000();
  chunk_0001();
  disp('OK');
end

function chunk_0000()
  check(0, '(()()) ((())) () ((())()())', [2, 3, 1, 3]);
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, '() (()) ((())) (((())))', [1, 2, 3, 4]);
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, '(()(())((())))', [4]);
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, '', zeros(1, 0));
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, '((()))', [3]);
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, '(())(()())', [2]);
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, '(())(()(()))((()()))', [3]);
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, '(()()(((())))(()(())))()', [5]);
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, '()((()))', [3]);
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, '(())', [2]);
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, '()()()', [1]);
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, '()(())', [2]);
  printf("ok 11 HEP_OK_TOKEN\n");
  check(12, '(((())(()(()))((()()))))(()(()))((()()))', [5]);
  printf("ok 12 HEP_OK_TOKEN\n");
  check(13, '(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()', [8]);
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, '((()(())(()(()))((()()))))', [5]);
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, '(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()', [7]);
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, '((()()(((())))(()(())))())((()()))', [6]);
  printf("ok 16 HEP_OK_TOKEN\n");
  check(17, '(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()', [9]);
  printf("ok 17 HEP_OK_TOKEN\n");
  check(18, '()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))', [7]);
  printf("ok 18 HEP_OK_TOKEN\n");
  check(19, '((()(())((()(()))((()())))))', [6]);
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, '((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))', [11]);
  printf("ok 20 HEP_OK_TOKEN\n");
  check(21, '((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()', [10]);
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, '()()()()()()', [1]);
  printf("ok 22 HEP_OK_TOKEN\n");
  check(23, '((((((()))(()()((()))))(()))))', [8]);
  printf("ok 23 HEP_OK_TOKEN\n");
  check(24, '(((())))', [4]);
  printf("ok 24 HEP_OK_TOKEN\n");
  check(25, '((()())()())', [3]);
  printf("ok 25 HEP_OK_TOKEN\n");
  check(26, '()()()()()', [1]);
  printf("ok 26 HEP_OK_TOKEN\n");
  check(27, '((((())()))()(()))(())', [5]);
  printf("ok 27 HEP_OK_TOKEN\n");
  check(28, '((())()()()((((())(())))))', [6]);
  printf("ok 28 HEP_OK_TOKEN\n");
  check(29, '(((((((()()()((()))(())()((()))((()())(())))))))()())()())', [10]);
  printf("ok 29 HEP_OK_TOKEN\n");
  check(30, '((((())())))(())(())', [5]);
  printf("ok 30 HEP_OK_TOKEN\n");
  check(31, '()(((())))', [4]);
  printf("ok 31 HEP_OK_TOKEN\n");
  check(32, '(((((((())))))))', [8]);
  printf("ok 32 HEP_OK_TOKEN\n");
  check(33, '(((((()(((()))))(()))()()())(())))()(())(())', [9]);
  printf("ok 33 HEP_OK_TOKEN\n");
  check(34, '((())())()()', [3]);
  printf("ok 34 HEP_OK_TOKEN\n");
  check(35, '((())()()((((())(())))))', [6]);
  printf("ok 35 HEP_OK_TOKEN\n");
  check(36, '(()(())()())', [3]);
  printf("ok 36 HEP_OK_TOKEN\n");
  check(37, '((((())(())))()()())((()))(())', [5]);
  printf("ok 37 HEP_OK_TOKEN\n");
  check(38, '((()))()()()', [3]);
  printf("ok 38 HEP_OK_TOKEN\n");
  check(39, '((((())())))(())', [5]);
  printf("ok 39 HEP_OK_TOKEN\n");
  check(40, '(((((((((((((((())))))))))))))))', [16]);
  printf("ok 40 HEP_OK_TOKEN\n");
  check(41, '((((((((((((())()()()))()))))(()))(())))))', [13]);
  printf("ok 41 HEP_OK_TOKEN\n");
  check(42, '(((((((())((((())(())))))))())))()', [11]);
  printf("ok 42 HEP_OK_TOKEN\n");
  check(43, '((((())((())))()(())))', [6]);
  printf("ok 43 HEP_OK_TOKEN\n");
  check(44, '((((((((((()))))))((()))()))))', [11]);
  printf("ok 44 HEP_OK_TOKEN\n");
  check(45, '(()(())())', [3]);
  printf("ok 45 HEP_OK_TOKEN\n");
  check(46, '()', [1]);
  printf("ok 46 HEP_OK_TOKEN\n");
  check(47, '((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))', [22]);
  printf("ok 47 HEP_OK_TOKEN\n");
  check(48, '((((((((()(()))))))(((()))()))))', [10]);
  printf("ok 48 HEP_OK_TOKEN\n");
  check(49, '((((((((((((((()))))))((()))()))))))))', [15]);
  printf("ok 49 HEP_OK_TOKEN\n");
end

function chunk_0001()
  check(50, '((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))', [17]);
  printf("ok 50 HEP_OK_TOKEN\n");
  check(51, '((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())', [19]);
  printf("ok 51 HEP_OK_TOKEN\n");
  check(52, '((((())((()))())(())))', [6]);
  printf("ok 52 HEP_OK_TOKEN\n");
  check(53, '((())()())', [3]);
  printf("ok 53 HEP_OK_TOKEN\n");
  check(54, '()()()()()((((((((((()))))))((()))()))))()', [11]);
  printf("ok 54 HEP_OK_TOKEN\n");
  check(55, '((((((((((())))))((()))))(()))))', [11]);
  printf("ok 55 HEP_OK_TOKEN\n");
  check(56, '((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))', [22]);
  printf("ok 56 HEP_OK_TOKEN\n");
  check(57, '((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))', [12]);
  printf("ok 57 HEP_OK_TOKEN\n");
  check(58, '(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))', [12]);
  printf("ok 58 HEP_OK_TOKEN\n");
  check(59, '((((((()))(()()((())))))))', [8]);
  printf("ok 59 HEP_OK_TOKEN\n");
  check(60, '(((((((()))))(()))))', [8]);
  printf("ok 60 HEP_OK_TOKEN\n");
  check(61, '()()()()', [1]);
  printf("ok 61 HEP_OK_TOKEN\n");
  check(62, '(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))', [14]);
  printf("ok 62 HEP_OK_TOKEN\n");
  check(63, '((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))', [14]);
  printf("ok 63 HEP_OK_TOKEN\n");
  check(64, '(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))', [16]);
  printf("ok 64 HEP_OK_TOKEN\n");
  check(65, '((((((((()(())))()))(((())))()))))', [10]);
  printf("ok 65 HEP_OK_TOKEN\n");
  check(66, '((((((((((()))))))((()))())))((())()()))', [11]);
  printf("ok 66 HEP_OK_TOKEN\n");
  check(67, '(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))', [18]);
  printf("ok 67 HEP_OK_TOKEN\n");
  check(68, '(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))', [20]);
  printf("ok 68 HEP_OK_TOKEN\n");
end

function check(c, paren_string, expected)
    result = parse_nested_parens(paren_string);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = [class(x), ' ', strtrim(evalc('disp(x)'))];
    end
end
