import java.math.*;
import java.util.*;
import java.util.function.*;
import java.util.stream.*;

public class SolutionTest {
    static void check(int c, long n, long expected) {
        long result = Solution.primeFib(n);
        if (result != expected) {
            throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
        }
    }

    static final class Chunk0000 {
        static void run() {
            check(0, 1L, 2L);
            System.out.println("ok 0 HEP_OK_TOKEN");
            check(1, 2L, 3L);
            System.out.println("ok 1 HEP_OK_TOKEN");
            check(2, 3L, 5L);
            System.out.println("ok 2 HEP_OK_TOKEN");
            check(3, 4L, 13L);
            System.out.println("ok 3 HEP_OK_TOKEN");
            check(4, 5L, 89L);
            System.out.println("ok 4 HEP_OK_TOKEN");
            check(5, 6L, 233L);
            System.out.println("ok 5 HEP_OK_TOKEN");
            check(6, 7L, 1597L);
            System.out.println("ok 6 HEP_OK_TOKEN");
            check(7, 8L, 28657L);
            System.out.println("ok 7 HEP_OK_TOKEN");
            check(8, 9L, 514229L);
            System.out.println("ok 8 HEP_OK_TOKEN");
            check(9, 10L, 433494437L);
            System.out.println("ok 9 HEP_OK_TOKEN");
            check(10, 11L, 2971215073L);
            System.out.println("ok 10 HEP_OK_TOKEN");
            check(11, 12L, 99194853094755497L);
            System.out.println("ok 11 HEP_OK_TOKEN");
        }
    }

    public static void main(String[] args) {
        Chunk0000.run();
        System.out.println("OK");
    }
}
