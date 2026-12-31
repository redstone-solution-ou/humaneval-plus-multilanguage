import java.math.*;
import java.util.*;
import java.util.function.*;
import java.util.stream.*;

public class SolutionTest {
    static void check(int c, long n, BigInteger expected) {
        BigInteger result = Solution.fibfib(n);
        if (!expected.equals(result)) {
            throw new AssertionError("case " + c + ": fibfib(" + n + ") returned " + result + ", expected " + expected);
        }
    }

    static final class Chunk0000 {
        static void run() {
            check(0, 2L, new BigInteger("1"));
            System.out.println("ok 0 HEP_OK_TOKEN");
            check(1, 1L, new BigInteger("0"));
            System.out.println("ok 1 HEP_OK_TOKEN");
            check(2, 5L, new BigInteger("4"));
            System.out.println("ok 2 HEP_OK_TOKEN");
            check(3, 8L, new BigInteger("24"));
            System.out.println("ok 3 HEP_OK_TOKEN");
            check(4, 10L, new BigInteger("81"));
            System.out.println("ok 4 HEP_OK_TOKEN");
            check(5, 12L, new BigInteger("274"));
            System.out.println("ok 5 HEP_OK_TOKEN");
            check(6, 14L, new BigInteger("927"));
            System.out.println("ok 6 HEP_OK_TOKEN");
            check(7, 20L, new BigInteger("35890"));
            System.out.println("ok 7 HEP_OK_TOKEN");
            check(8, 0L, new BigInteger("0"));
            System.out.println("ok 8 HEP_OK_TOKEN");
            check(9, 15L, new BigInteger("1705"));
            System.out.println("ok 9 HEP_OK_TOKEN");
            check(10, 23L, new BigInteger("223317"));
            System.out.println("ok 10 HEP_OK_TOKEN");
            check(11, 21L, new BigInteger("66012"));
            System.out.println("ok 11 HEP_OK_TOKEN");
            check(12, 25L, new BigInteger("755476"));
            System.out.println("ok 12 HEP_OK_TOKEN");
            check(13, 13L, new BigInteger("504"));
            System.out.println("ok 13 HEP_OK_TOKEN");
            check(14, 19L, new BigInteger("19513"));
            System.out.println("ok 14 HEP_OK_TOKEN");
            check(15, 57L, new BigInteger("222332455004452"));
            System.out.println("ok 15 HEP_OK_TOKEN");
            check(16, 22L, new BigInteger("121415"));
            System.out.println("ok 16 HEP_OK_TOKEN");
            check(17, 24L, new BigInteger("410744"));
            System.out.println("ok 17 HEP_OK_TOKEN");
            check(18, 56L, new BigInteger("120879712950776"));
            System.out.println("ok 18 HEP_OK_TOKEN");
            check(19, 18L, new BigInteger("10609"));
            System.out.println("ok 19 HEP_OK_TOKEN");
            check(20, 0L, new BigInteger("0"));
            System.out.println("ok 20 HEP_OK_TOKEN");
            check(21, 1L, new BigInteger("0"));
            System.out.println("ok 21 HEP_OK_TOKEN");
            check(22, 58L, new BigInteger("408933139743937"));
            System.out.println("ok 22 HEP_OK_TOKEN");
            check(23, 11L, new BigInteger("149"));
            System.out.println("ok 23 HEP_OK_TOKEN");
            check(24, 26L, new BigInteger("1389537"));
            System.out.println("ok 24 HEP_OK_TOKEN");
            check(25, 60L, new BigInteger("1383410902447554"));
            System.out.println("ok 25 HEP_OK_TOKEN");
            check(26, 4L, new BigInteger("2"));
            System.out.println("ok 26 HEP_OK_TOKEN");
            check(27, 59L, new BigInteger("752145307699165"));
            System.out.println("ok 27 HEP_OK_TOKEN");
            check(28, 16L, new BigInteger("3136"));
            System.out.println("ok 28 HEP_OK_TOKEN");
            check(29, 27L, new BigInteger("2555757"));
            System.out.println("ok 29 HEP_OK_TOKEN");
            check(30, 28L, new BigInteger("4700770"));
            System.out.println("ok 30 HEP_OK_TOKEN");
            check(31, 3L, new BigInteger("1"));
            System.out.println("ok 31 HEP_OK_TOKEN");
            check(32, 17L, new BigInteger("5768"));
            System.out.println("ok 32 HEP_OK_TOKEN");
            check(33, 61L, new BigInteger("2544489349890656"));
            System.out.println("ok 33 HEP_OK_TOKEN");
            check(34, 62L, new BigInteger("4680045560037375"));
            System.out.println("ok 34 HEP_OK_TOKEN");
            check(35, 29L, new BigInteger("8646064"));
            System.out.println("ok 35 HEP_OK_TOKEN");
            check(36, 30L, new BigInteger("15902591"));
            System.out.println("ok 36 HEP_OK_TOKEN");
            check(37, 31L, new BigInteger("29249425"));
            System.out.println("ok 37 HEP_OK_TOKEN");
            check(38, 32L, new BigInteger("53798080"));
            System.out.println("ok 38 HEP_OK_TOKEN");
            check(39, 48L, new BigInteger("922906855808"));
            System.out.println("ok 39 HEP_OK_TOKEN");
            check(40, 47L, new BigInteger("501774317241"));
            System.out.println("ok 40 HEP_OK_TOKEN");
            check(41, 46L, new BigInteger("272809183135"));
            System.out.println("ok 41 HEP_OK_TOKEN");
            check(42, 55L, new BigInteger("65720971788709"));
            System.out.println("ok 42 HEP_OK_TOKEN");
            check(43, 49L, new BigInteger("1697490356184"));
            System.out.println("ok 43 HEP_OK_TOKEN");
            check(44, 50L, new BigInteger("3122171529233"));
            System.out.println("ok 44 HEP_OK_TOKEN");
            check(45, 51L, new BigInteger("5742568741225"));
            System.out.println("ok 45 HEP_OK_TOKEN");
            check(46, 52L, new BigInteger("10562230626642"));
            System.out.println("ok 46 HEP_OK_TOKEN");
            check(47, 53L, new BigInteger("19426970897100"));
            System.out.println("ok 47 HEP_OK_TOKEN");
            check(48, 54L, new BigInteger("35731770264967"));
            System.out.println("ok 48 HEP_OK_TOKEN");
            check(49, 33L, new BigInteger("98950096"));
            System.out.println("ok 49 HEP_OK_TOKEN");
        }
    }

    static final class Chunk0001 {
        static void run() {
            check(50, 73L, new BigInteger("3814116544533214284"));
            System.out.println("ok 50 HEP_OK_TOKEN");
            check(51, 34L, new BigInteger("181997601"));
            System.out.println("ok 51 HEP_OK_TOKEN");
            check(52, 63L, new BigInteger("8607945812375585"));
            System.out.println("ok 52 HEP_OK_TOKEN");
            check(53, 45L, new BigInteger("148323355432"));
            System.out.println("ok 53 HEP_OK_TOKEN");
            check(54, 72L, new BigInteger("2073693258389777176"));
            System.out.println("ok 54 HEP_OK_TOKEN");
            check(55, 98L, new BigInteger("15762679542071167858843489"));
            System.out.println("ok 55 HEP_OK_TOKEN");
            check(56, 100L, new BigInteger("53324762928098149064722658"));
            System.out.println("ok 56 HEP_OK_TOKEN");
            check(57, 97L, new BigInteger("8569995677610263592944752"));
            System.out.println("ok 57 HEP_OK_TOKEN");
            check(58, 71L, new BigInteger("1127444240280152749"));
            System.out.println("ok 58 HEP_OK_TOKEN");
            check(59, 43L, new BigInteger("43844049029"));
            System.out.println("ok 59 HEP_OK_TOKEN");
            check(60, 9L, new BigInteger("44"));
            System.out.println("ok 60 HEP_OK_TOKEN");
            check(61, 35L, new BigInteger("334745777"));
            System.out.println("ok 61 HEP_OK_TOKEN");
            check(62, 44L, new BigInteger("80641778674"));
            System.out.println("ok 62 HEP_OK_TOKEN");
            check(63, 99L, new BigInteger("28992087708416717612934417"));
            System.out.println("ok 63 HEP_OK_TOKEN");
            check(64, 102L, new BigInteger("180396380815100901214157639"));
            System.out.println("ok 64 HEP_OK_TOKEN");
        }
    }

    public static void main(String[] args) {
        Chunk0000.run();
        Chunk0001.run();
        System.out.println("OK");
    }
}
