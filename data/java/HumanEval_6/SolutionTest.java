import java.math.*;
import java.util.*;
import java.util.function.*;
import java.util.stream.*;

public class SolutionTest {
    static void check(int c, String parenString, List<Long> expected) {
        List<Long> actual = Solution.parseNestedParens(parenString);
        if (!expected.equals(actual)) {
            throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
        }
    }

    static final class Chunk0000 {
        static void run() {
            check(0, "(()()) ((())) () ((())()())", List.of(2L, 3L, 1L, 3L));
            System.out.println("ok 0 HEP_OK_TOKEN");
            check(1, "() (()) ((())) (((())))", List.of(1L, 2L, 3L, 4L));
            System.out.println("ok 1 HEP_OK_TOKEN");
            check(2, "(()(())((())))", List.of(4L));
            System.out.println("ok 2 HEP_OK_TOKEN");
            check(3, "", List.of());
            System.out.println("ok 3 HEP_OK_TOKEN");
            check(4, "((()))", List.of(3L));
            System.out.println("ok 4 HEP_OK_TOKEN");
            check(5, "(())(()())", List.of(2L));
            System.out.println("ok 5 HEP_OK_TOKEN");
            check(6, "(())(()(()))((()()))", List.of(3L));
            System.out.println("ok 6 HEP_OK_TOKEN");
            check(7, "(()()(((())))(()(())))()", List.of(5L));
            System.out.println("ok 7 HEP_OK_TOKEN");
            check(8, "()((()))", List.of(3L));
            System.out.println("ok 8 HEP_OK_TOKEN");
            check(9, "(())", List.of(2L));
            System.out.println("ok 9 HEP_OK_TOKEN");
            check(10, "()()()", List.of(1L));
            System.out.println("ok 10 HEP_OK_TOKEN");
            check(11, "()(())", List.of(2L));
            System.out.println("ok 11 HEP_OK_TOKEN");
            check(12, "(((())(()(()))((()()))))(()(()))((()()))", List.of(5L));
            System.out.println("ok 12 HEP_OK_TOKEN");
            check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", List.of(8L));
            System.out.println("ok 13 HEP_OK_TOKEN");
            check(14, "((()(())(()(()))((()()))))", List.of(5L));
            System.out.println("ok 14 HEP_OK_TOKEN");
            check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", List.of(7L));
            System.out.println("ok 15 HEP_OK_TOKEN");
            check(16, "((()()(((())))(()(())))())((()()))", List.of(6L));
            System.out.println("ok 16 HEP_OK_TOKEN");
            check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", List.of(9L));
            System.out.println("ok 17 HEP_OK_TOKEN");
            check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", List.of(7L));
            System.out.println("ok 18 HEP_OK_TOKEN");
            check(19, "((()(())((()(()))((()())))))", List.of(6L));
            System.out.println("ok 19 HEP_OK_TOKEN");
            check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", List.of(11L));
            System.out.println("ok 20 HEP_OK_TOKEN");
            check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", List.of(10L));
            System.out.println("ok 21 HEP_OK_TOKEN");
            check(22, "()()()()()()", List.of(1L));
            System.out.println("ok 22 HEP_OK_TOKEN");
            check(23, "((((((()))(()()((()))))(()))))", List.of(8L));
            System.out.println("ok 23 HEP_OK_TOKEN");
            check(24, "(((())))", List.of(4L));
            System.out.println("ok 24 HEP_OK_TOKEN");
            check(25, "((()())()())", List.of(3L));
            System.out.println("ok 25 HEP_OK_TOKEN");
            check(26, "()()()()()", List.of(1L));
            System.out.println("ok 26 HEP_OK_TOKEN");
            check(27, "((((())()))()(()))(())", List.of(5L));
            System.out.println("ok 27 HEP_OK_TOKEN");
            check(28, "((())()()()((((())(())))))", List.of(6L));
            System.out.println("ok 28 HEP_OK_TOKEN");
            check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", List.of(10L));
            System.out.println("ok 29 HEP_OK_TOKEN");
            check(30, "((((())())))(())(())", List.of(5L));
            System.out.println("ok 30 HEP_OK_TOKEN");
            check(31, "()(((())))", List.of(4L));
            System.out.println("ok 31 HEP_OK_TOKEN");
            check(32, "(((((((())))))))", List.of(8L));
            System.out.println("ok 32 HEP_OK_TOKEN");
            check(33, "(((((()(((()))))(()))()()())(())))()(())(())", List.of(9L));
            System.out.println("ok 33 HEP_OK_TOKEN");
            check(34, "((())())()()", List.of(3L));
            System.out.println("ok 34 HEP_OK_TOKEN");
            check(35, "((())()()((((())(())))))", List.of(6L));
            System.out.println("ok 35 HEP_OK_TOKEN");
            check(36, "(()(())()())", List.of(3L));
            System.out.println("ok 36 HEP_OK_TOKEN");
            check(37, "((((())(())))()()())((()))(())", List.of(5L));
            System.out.println("ok 37 HEP_OK_TOKEN");
            check(38, "((()))()()()", List.of(3L));
            System.out.println("ok 38 HEP_OK_TOKEN");
            check(39, "((((())())))(())", List.of(5L));
            System.out.println("ok 39 HEP_OK_TOKEN");
            check(40, "(((((((((((((((())))))))))))))))", List.of(16L));
            System.out.println("ok 40 HEP_OK_TOKEN");
            check(41, "((((((((((((())()()()))()))))(()))(())))))", List.of(13L));
            System.out.println("ok 41 HEP_OK_TOKEN");
            check(42, "(((((((())((((())(())))))))())))()", List.of(11L));
            System.out.println("ok 42 HEP_OK_TOKEN");
            check(43, "((((())((())))()(())))", List.of(6L));
            System.out.println("ok 43 HEP_OK_TOKEN");
            check(44, "((((((((((()))))))((()))()))))", List.of(11L));
            System.out.println("ok 44 HEP_OK_TOKEN");
            check(45, "(()(())())", List.of(3L));
            System.out.println("ok 45 HEP_OK_TOKEN");
            check(46, "()", List.of(1L));
            System.out.println("ok 46 HEP_OK_TOKEN");
            check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", List.of(22L));
            System.out.println("ok 47 HEP_OK_TOKEN");
            check(48, "((((((((()(()))))))(((()))()))))", List.of(10L));
            System.out.println("ok 48 HEP_OK_TOKEN");
            check(49, "((((((((((((((()))))))((()))()))))))))", List.of(15L));
            System.out.println("ok 49 HEP_OK_TOKEN");
        }
    }

    static final class Chunk0001 {
        static void run() {
            check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", List.of(17L));
            System.out.println("ok 50 HEP_OK_TOKEN");
            check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", List.of(19L));
            System.out.println("ok 51 HEP_OK_TOKEN");
            check(52, "((((())((()))())(())))", List.of(6L));
            System.out.println("ok 52 HEP_OK_TOKEN");
            check(53, "((())()())", List.of(3L));
            System.out.println("ok 53 HEP_OK_TOKEN");
            check(54, "()()()()()((((((((((()))))))((()))()))))()", List.of(11L));
            System.out.println("ok 54 HEP_OK_TOKEN");
            check(55, "((((((((((())))))((()))))(()))))", List.of(11L));
            System.out.println("ok 55 HEP_OK_TOKEN");
            check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", List.of(22L));
            System.out.println("ok 56 HEP_OK_TOKEN");
            check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", List.of(12L));
            System.out.println("ok 57 HEP_OK_TOKEN");
            check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", List.of(12L));
            System.out.println("ok 58 HEP_OK_TOKEN");
            check(59, "((((((()))(()()((())))))))", List.of(8L));
            System.out.println("ok 59 HEP_OK_TOKEN");
            check(60, "(((((((()))))(()))))", List.of(8L));
            System.out.println("ok 60 HEP_OK_TOKEN");
            check(61, "()()()()", List.of(1L));
            System.out.println("ok 61 HEP_OK_TOKEN");
            check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", List.of(14L));
            System.out.println("ok 62 HEP_OK_TOKEN");
            check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", List.of(14L));
            System.out.println("ok 63 HEP_OK_TOKEN");
            check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", List.of(16L));
            System.out.println("ok 64 HEP_OK_TOKEN");
            check(65, "((((((((()(())))()))(((())))()))))", List.of(10L));
            System.out.println("ok 65 HEP_OK_TOKEN");
            check(66, "((((((((((()))))))((()))())))((())()()))", List.of(11L));
            System.out.println("ok 66 HEP_OK_TOKEN");
            check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", List.of(18L));
            System.out.println("ok 67 HEP_OK_TOKEN");
            check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", List.of(20L));
            System.out.println("ok 68 HEP_OK_TOKEN");
        }
    }

    public static void main(String[] args) {
        Chunk0000.run();
        Chunk0001.run();
        System.out.println("OK");
    }
}
