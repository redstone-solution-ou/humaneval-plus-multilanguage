public static class Test
{
        public static void Check(int c, long n, bool expected)
        {
            bool result = Solution.IsEqualToSumEven(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: got {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 4L, false);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 6L, false);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 8L, true);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 10L, true);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 11L, false);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 12L, true);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 13L, false);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 16L, true);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 20L, true);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 22L, true);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 24L, true);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 30L, true);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 36L, true);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 40L, true);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 42L, true);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 48L, true);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 50L, true);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 28L, true);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 41L, false);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 21L, false);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 39L, false);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 23L, false);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 25L, false);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 35L, false);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 19L, false);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 49L, false);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 51L, false);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 52L, true);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 47L, false);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 37L, false);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 34L, true);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, -79L, false);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 29L, false);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 53L, false);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 57L, false);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 56L, true);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, -2L, false);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 0L, false);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 2L, false);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 5L, false);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 9L, false);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 15L, false);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 27L, false);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 100L, true);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 105L, false);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, -3L, false);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 76L, true);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 101L, false);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 98L, true);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 3L, false);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 97L, false);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 7L, false);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 1L, false);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 99L, false);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, -50L, false);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 102L, true);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, -71L, false);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, -1L, false);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, -72L, false);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, -27L, false);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 104L, true);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 96L, true);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, -26L, false);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, -39L, false);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, -55L, false);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, -29L, false);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, -66L, false);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 14L, true);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, -42L, false);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 77L, false);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, -38L, false);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, -30L, false);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, -25L, false);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, -34L, false);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 78L, true);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 103L, false);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, -65L, false);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, -49L, false);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, -18L, false);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, -7L, false);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 75L, false);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, -37L, false);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, -73L, false);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, -51L, false);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 106L, true);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 64L, true);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, -52L, false);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, -8L, false);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, -6L, false);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, -10L, false);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 107L, false);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 26L, true);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 18L, true);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 108L, true);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 109L, false);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 17L, false);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 110L, true);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 31L, false);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, -98L, false);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, -87L, false);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, -5L, false);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, -40L, false);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, -88L, false);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, -4L, false);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 55L, false);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, -86L, false);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 32L, true);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 54L, true);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, -68L, false);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, -90L, false);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, -91L, false);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, -78L, false);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, -80L, false);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Console.WriteLine("OK");
    }
}
