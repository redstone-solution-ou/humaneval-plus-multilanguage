public static class Test
{
        public static void Check(int c, long a, bool expected)
        {
            bool result = Solution.IsMultiplyPrime(a);
            if (result != expected)
            {
                throw new Exception($"case {c}: IsMultiplyPrime({a}) returned {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 5L, false);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 30L, true);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 8L, true);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 10L, false);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 33L, false);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 49L, false);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 77L, false);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 91L, false);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 99L, true);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 6L, false);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 90L, false);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 98L, true);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 25L, false);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 21L, false);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 48L, false);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 20L, true);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 22L, false);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 32L, false);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 26L, false);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 78L, true);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 19L, false);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 47L, false);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 31L, false);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 29L, false);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, -98L, false);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, -37L, false);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, -38L, false);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 28L, true);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 18L, true);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 23L, false);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, -92L, false);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, -2L, false);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 57L, false);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, -99L, false);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 58L, false);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 56L, false);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, -1L, false);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 92L, true);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 1L, false);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, -80L, false);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 34L, false);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, -75L, false);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, -100L, false);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, -95L, false);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 16L, false);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, -94L, false);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 17L, false);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 59L, false);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, -7L, false);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 93L, false);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, -82L, false);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, -15L, false);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, -81L, false);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, -96L, false);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, -74L, false);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 2L, false);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 3L, false);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 7L, false);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 97L, false);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 42L, true);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, -101L, false);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 43L, false);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 44L, true);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 45L, true);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, -56L, false);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 60L, false);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, -55L, false);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 46L, false);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 62L, false);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 55L, false);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 61L, false);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 41L, false);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 40L, false);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, -57L, false);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 63L, true);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, -102L, false);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 52L, true);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, -72L, false);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, -97L, false);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 94L, false);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 12L, true);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 89L, false);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 53L, false);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 0L, false);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 64L, false);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, -58L, false);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 65L, false);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, -71L, false);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 95L, false);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 35L, false);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, -70L, false);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 96L, false);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, -59L, false);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 15L, false);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, -33L, false);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Console.WriteLine("OK");
    }
}
