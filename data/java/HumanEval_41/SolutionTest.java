import java.math.*;
import java.util.*;
import java.util.function.*;
import java.util.stream.*;

public class SolutionTest {
    static void check(int c, long n, long expected) {
        long result = Solution.carRaceCollision(n);
        if (result != expected) {
            throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
        }
    }

    static final class Chunk0000 {
        static void run() {
            check(0, 2L, 4L);
            System.out.println("ok 0 HEP_OK_TOKEN");
            check(1, 3L, 9L);
            System.out.println("ok 1 HEP_OK_TOKEN");
            check(2, 4L, 16L);
            System.out.println("ok 2 HEP_OK_TOKEN");
            check(3, 8L, 64L);
            System.out.println("ok 3 HEP_OK_TOKEN");
            check(4, 10L, 100L);
            System.out.println("ok 4 HEP_OK_TOKEN");
            check(5, 5L, 25L);
            System.out.println("ok 5 HEP_OK_TOKEN");
            check(6, 6L, 36L);
            System.out.println("ok 6 HEP_OK_TOKEN");
            check(7, 12L, 144L);
            System.out.println("ok 7 HEP_OK_TOKEN");
            check(8, 15L, 225L);
            System.out.println("ok 8 HEP_OK_TOKEN");
            check(9, 20L, 400L);
            System.out.println("ok 9 HEP_OK_TOKEN");
            check(10, 1L, 1L);
            System.out.println("ok 10 HEP_OK_TOKEN");
            check(11, 25L, 625L);
            System.out.println("ok 11 HEP_OK_TOKEN");
            check(12, 7L, 49L);
            System.out.println("ok 12 HEP_OK_TOKEN");
            check(13, 100L, 10000L);
            System.out.println("ok 13 HEP_OK_TOKEN");
            check(14, 500L, 250000L);
            System.out.println("ok 14 HEP_OK_TOKEN");
            check(15, 24L, 576L);
            System.out.println("ok 15 HEP_OK_TOKEN");
            check(16, 101L, 10201L);
            System.out.println("ok 16 HEP_OK_TOKEN");
            check(17, 14L, 196L);
            System.out.println("ok 17 HEP_OK_TOKEN");
            check(18, 99L, 9801L);
            System.out.println("ok 18 HEP_OK_TOKEN");
            check(19, 23L, 529L);
            System.out.println("ok 19 HEP_OK_TOKEN");
            check(20, 19L, 361L);
            System.out.println("ok 20 HEP_OK_TOKEN");
            check(21, 47L, 2209L);
            System.out.println("ok 21 HEP_OK_TOKEN");
            check(22, 48L, 2304L);
            System.out.println("ok 22 HEP_OK_TOKEN");
            check(23, 46L, 2116L);
            System.out.println("ok 23 HEP_OK_TOKEN");
            check(24, 26L, 676L);
            System.out.println("ok 24 HEP_OK_TOKEN");
            check(25, 499L, 249001L);
            System.out.println("ok 25 HEP_OK_TOKEN");
            check(26, 27L, 729L);
            System.out.println("ok 26 HEP_OK_TOKEN");
            check(27, 98L, 9604L);
            System.out.println("ok 27 HEP_OK_TOKEN");
            check(28, 28L, 784L);
            System.out.println("ok 28 HEP_OK_TOKEN");
            check(29, 18L, 324L);
            System.out.println("ok 29 HEP_OK_TOKEN");
            check(30, 45L, 2025L);
            System.out.println("ok 30 HEP_OK_TOKEN");
            check(31, 498L, 248004L);
            System.out.println("ok 31 HEP_OK_TOKEN");
            check(32, 13L, 169L);
            System.out.println("ok 32 HEP_OK_TOKEN");
            check(33, 102L, 10404L);
            System.out.println("ok 33 HEP_OK_TOKEN");
            check(34, 11L, 121L);
            System.out.println("ok 34 HEP_OK_TOKEN");
            check(35, 17L, 289L);
            System.out.println("ok 35 HEP_OK_TOKEN");
            check(36, 501L, 251001L);
            System.out.println("ok 36 HEP_OK_TOKEN");
            check(37, 68L, 4624L);
            System.out.println("ok 37 HEP_OK_TOKEN");
            check(38, 21L, 441L);
            System.out.println("ok 38 HEP_OK_TOKEN");
            check(39, 30L, 900L);
            System.out.println("ok 39 HEP_OK_TOKEN");
            check(40, 10000L, 100000000L);
            System.out.println("ok 40 HEP_OK_TOKEN");
            check(41, 987654L, 975460423716L);
            System.out.println("ok 41 HEP_OK_TOKEN");
            check(42, 1000L, 1000000L);
            System.out.println("ok 42 HEP_OK_TOKEN");
            check(43, 1002L, 1004004L);
            System.out.println("ok 43 HEP_OK_TOKEN");
            check(44, 97L, 9409L);
            System.out.println("ok 44 HEP_OK_TOKEN");
            check(45, 9999L, 99980001L);
            System.out.println("ok 45 HEP_OK_TOKEN");
            check(46, 987653L, 975458448409L);
            System.out.println("ok 46 HEP_OK_TOKEN");
            check(47, 22L, 484L);
            System.out.println("ok 47 HEP_OK_TOKEN");
            check(48, 29L, 841L);
            System.out.println("ok 48 HEP_OK_TOKEN");
            check(49, 10001L, 100020001L);
            System.out.println("ok 49 HEP_OK_TOKEN");
        }
    }

    static final class Chunk0001 {
        static void run() {
            check(50, 16L, 256L);
            System.out.println("ok 50 HEP_OK_TOKEN");
            check(51, 31L, 961L);
            System.out.println("ok 51 HEP_OK_TOKEN");
            check(52, 9998L, 99960004L);
            System.out.println("ok 52 HEP_OK_TOKEN");
            check(53, 89L, 7921L);
            System.out.println("ok 53 HEP_OK_TOKEN");
            check(54, 44L, 1936L);
            System.out.println("ok 54 HEP_OK_TOKEN");
            check(55, 9997L, 99940009L);
            System.out.println("ok 55 HEP_OK_TOKEN");
            check(56, 1003L, 1006009L);
            System.out.println("ok 56 HEP_OK_TOKEN");
            check(57, 83L, 6889L);
            System.out.println("ok 57 HEP_OK_TOKEN");
            check(58, 43L, 1849L);
            System.out.println("ok 58 HEP_OK_TOKEN");
            check(59, 84L, 7056L);
            System.out.println("ok 59 HEP_OK_TOKEN");
            check(60, 100000L, 10000000000L);
            System.out.println("ok 60 HEP_OK_TOKEN");
            check(61, 1000000000L, 1000000000000000000L);
            System.out.println("ok 61 HEP_OK_TOKEN");
            check(62, 59L, 3481L);
            System.out.println("ok 62 HEP_OK_TOKEN");
            check(63, 58L, 3364L);
            System.out.println("ok 63 HEP_OK_TOKEN");
            check(64, 999L, 998001L);
            System.out.println("ok 64 HEP_OK_TOKEN");
            check(65, 987652L, 975456473104L);
            System.out.println("ok 65 HEP_OK_TOKEN");
            check(66, 998L, 996004L);
            System.out.println("ok 66 HEP_OK_TOKEN");
            check(67, 57L, 3249L);
            System.out.println("ok 67 HEP_OK_TOKEN");
            check(68, 997L, 994009L);
            System.out.println("ok 68 HEP_OK_TOKEN");
            check(69, 996L, 992016L);
            System.out.println("ok 69 HEP_OK_TOKEN");
            check(70, 56L, 3136L);
            System.out.println("ok 70 HEP_OK_TOKEN");
            check(71, 9L, 81L);
            System.out.println("ok 71 HEP_OK_TOKEN");
            check(72, 55L, 3025L);
            System.out.println("ok 72 HEP_OK_TOKEN");
            check(73, 92L, 8464L);
            System.out.println("ok 73 HEP_OK_TOKEN");
            check(74, 50L, 2500L);
            System.out.println("ok 74 HEP_OK_TOKEN");
            check(75, 42L, 1764L);
            System.out.println("ok 75 HEP_OK_TOKEN");
            check(76, 54L, 2916L);
            System.out.println("ok 76 HEP_OK_TOKEN");
            check(77, 53L, 2809L);
            System.out.println("ok 77 HEP_OK_TOKEN");
            check(78, 87L, 7569L);
            System.out.println("ok 78 HEP_OK_TOKEN");
        }
    }

    public static void main(String[] args) {
        Chunk0000.run();
        Chunk0001.run();
        System.out.println("OK");
    }
}
