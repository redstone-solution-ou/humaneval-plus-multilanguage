public static class Test
{
        public static void Check(int c, long n, long expected)
        {
            long result = Solution.CarRaceCollision(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: got {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 2L, 4L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 3L, 9L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 4L, 16L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 8L, 64L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 10L, 100L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 5L, 25L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 6L, 36L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 12L, 144L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 15L, 225L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 20L, 400L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 1L, 1L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 25L, 625L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 7L, 49L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 100L, 10000L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 500L, 250000L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 24L, 576L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 101L, 10201L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 14L, 196L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 99L, 9801L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 23L, 529L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 19L, 361L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 47L, 2209L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 48L, 2304L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 46L, 2116L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 26L, 676L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 499L, 249001L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 27L, 729L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 98L, 9604L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 28L, 784L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 18L, 324L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 45L, 2025L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 498L, 248004L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 13L, 169L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 102L, 10404L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 11L, 121L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 17L, 289L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 501L, 251001L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 68L, 4624L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 21L, 441L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 30L, 900L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 10000L, 100000000L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 987654L, 975460423716L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 1000L, 1000000L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 1002L, 1004004L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 97L, 9409L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 9999L, 99980001L);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 987653L, 975458448409L);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 22L, 484L);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 29L, 841L);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 10001L, 100020001L);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 16L, 256L);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 31L, 961L);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 9998L, 99960004L);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 89L, 7921L);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 44L, 1936L);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 9997L, 99940009L);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 1003L, 1006009L);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 83L, 6889L);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 43L, 1849L);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 84L, 7056L);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 100000L, 10000000000L);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 1000000000L, 1000000000000000000L);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 59L, 3481L);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 58L, 3364L);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 999L, 998001L);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 987652L, 975456473104L);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 998L, 996004L);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 57L, 3249L);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 997L, 994009L);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 996L, 992016L);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 56L, 3136L);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 9L, 81L);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 55L, 3025L);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 92L, 8464L);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 50L, 2500L);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 42L, 1764L);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 54L, 2916L);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 53L, 2809L);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 87L, 7569L);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Console.WriteLine("OK");
    }
}
