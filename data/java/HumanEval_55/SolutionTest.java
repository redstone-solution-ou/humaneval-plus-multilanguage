import java.math.*;
import java.util.*;
import java.util.function.*;
import java.util.stream.*;

public class SolutionTest {
    static void check(int c, long n, long expected) {
        long result = Solution.fib(n);
        if (result != expected) {
            throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
        }
    }

    static final class Chunk0000 {
        static void run() {
            check(0, 10L, 55L);
            System.out.println("ok 0 HEP_OK_TOKEN");
            check(1, 1L, 1L);
            System.out.println("ok 1 HEP_OK_TOKEN");
            check(2, 8L, 21L);
            System.out.println("ok 2 HEP_OK_TOKEN");
            check(3, 11L, 89L);
            System.out.println("ok 3 HEP_OK_TOKEN");
            check(4, 12L, 144L);
            System.out.println("ok 4 HEP_OK_TOKEN");
            check(5, 0L, 0L);
            System.out.println("ok 5 HEP_OK_TOKEN");
            check(6, 0L, 0L);
            System.out.println("ok 6 HEP_OK_TOKEN");
            check(7, 1L, 1L);
            System.out.println("ok 7 HEP_OK_TOKEN");
            check(8, 16L, 987L);
            System.out.println("ok 8 HEP_OK_TOKEN");
            check(9, 2L, 1L);
            System.out.println("ok 9 HEP_OK_TOKEN");
            check(10, 17L, 1597L);
            System.out.println("ok 10 HEP_OK_TOKEN");
            check(11, 15L, 610L);
            System.out.println("ok 11 HEP_OK_TOKEN");
            check(12, 14L, 377L);
            System.out.println("ok 12 HEP_OK_TOKEN");
            check(13, 63L, 6557470319842L);
            System.out.println("ok 13 HEP_OK_TOKEN");
            check(14, 64L, 10610209857723L);
            System.out.println("ok 14 HEP_OK_TOKEN");
            check(15, 13L, 233L);
            System.out.println("ok 15 HEP_OK_TOKEN");
            check(16, 3L, 2L);
            System.out.println("ok 16 HEP_OK_TOKEN");
            check(17, 71L, 308061521170129L);
            System.out.println("ok 17 HEP_OK_TOKEN");
            check(18, 72L, 498454011879264L);
            System.out.println("ok 18 HEP_OK_TOKEN");
            check(19, 70L, 190392490709135L);
            System.out.println("ok 19 HEP_OK_TOKEN");
            check(20, 35L, 9227465L);
            System.out.println("ok 20 HEP_OK_TOKEN");
            check(21, 62L, 4052739537881L);
            System.out.println("ok 21 HEP_OK_TOKEN");
            check(22, 69L, 117669030460994L);
            System.out.println("ok 22 HEP_OK_TOKEN");
            check(23, 36L, 14930352L);
            System.out.println("ok 23 HEP_OK_TOKEN");
            check(24, 34L, 5702887L);
            System.out.println("ok 24 HEP_OK_TOKEN");
            check(25, 61L, 2504730781961L);
            System.out.println("ok 25 HEP_OK_TOKEN");
            check(26, 67L, 44945570212853L);
            System.out.println("ok 26 HEP_OK_TOKEN");
            check(27, 4L, 3L);
            System.out.println("ok 27 HEP_OK_TOKEN");
            check(28, 5L, 5L);
            System.out.println("ok 28 HEP_OK_TOKEN");
            check(29, 66L, 27777890035288L);
            System.out.println("ok 29 HEP_OK_TOKEN");
            check(30, 65L, 17167680177565L);
            System.out.println("ok 30 HEP_OK_TOKEN");
            check(31, 74L, 1304969544928657L);
            System.out.println("ok 31 HEP_OK_TOKEN");
            check(32, 73L, 806515533049393L);
            System.out.println("ok 32 HEP_OK_TOKEN");
            check(33, 75L, 2111485077978050L);
            System.out.println("ok 33 HEP_OK_TOKEN");
            check(34, 44L, 701408733L);
            System.out.println("ok 34 HEP_OK_TOKEN");
            check(35, 28L, 317811L);
            System.out.println("ok 35 HEP_OK_TOKEN");
            check(36, 18L, 2584L);
            System.out.println("ok 36 HEP_OK_TOKEN");
            check(37, 6L, 8L);
            System.out.println("ok 37 HEP_OK_TOKEN");
            check(38, 45L, 1134903170L);
            System.out.println("ok 38 HEP_OK_TOKEN");
            check(39, 68L, 72723460248141L);
            System.out.println("ok 39 HEP_OK_TOKEN");
            check(40, 29L, 514229L);
            System.out.println("ok 40 HEP_OK_TOKEN");
            check(41, 7L, 13L);
            System.out.println("ok 41 HEP_OK_TOKEN");
            check(42, 27L, 196418L);
            System.out.println("ok 42 HEP_OK_TOKEN");
            check(43, 86L, 420196140727489673L);
            System.out.println("ok 43 HEP_OK_TOKEN");
            check(44, 60L, 1548008755920L);
            System.out.println("ok 44 HEP_OK_TOKEN");
        }
    }

    public static void main(String[] args) {
        Chunk0000.run();
        System.out.println("OK");
    }
}
