public static class Test
{
        public static void Check(int c, long n, bool expected)
        {
            bool result = Solution.IsPrime(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: IsPrime({n}) returned {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 6L, false);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 101L, true);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 11L, true);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 13441L, true);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 61L, true);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 4L, false);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 1L, false);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 5L, true);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 17L, true);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 85L, false);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 77L, false);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 255379L, false);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, -5L, false);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 0L, false);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 2L, true);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 31L, true);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 40L, false);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 103L, true);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 199L, true);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 1009L, true);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 8999L, true);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 1234567L, false);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 9000L, false);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 32L, false);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 9001L, true);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, -1L, false);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 39L, false);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 1234566L, false);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, -4L, false);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 9002L, false);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, -6L, false);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 102L, false);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 200L, false);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 56L, false);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 38L, false);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 37L, true);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 1010L, false);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 1234568L, false);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 1008L, false);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 33L, false);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 35L, false);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 64L, false);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 63L, false);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 1234564L, false);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 34L, false);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 1011L, false);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 1234569L, false);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 197L, true);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, -3L, false);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 8998L, false);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 57L, false);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 28L, false);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, -2L, false);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 3L, true);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 1234563L, false);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 36L, false);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 9003L, false);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 30L, false);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 1234570L, false);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, -29L, false);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 9004L, false);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, -7L, false);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 16L, false);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 1012L, false);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 55L, false);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, -30L, false);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, -17L, false);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 7937L, true);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 34981L, true);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 42043L, true);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, -10L, false);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 10000000029L, false);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 123456789L, false);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, -9L, false);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, -18L, false);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 10000000028L, false);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 42042L, false);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 12L, false);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 123456790L, false);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, -16L, false);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 10000000030L, false);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, -15L, false);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 7939L, false);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 7938L, false);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 7936L, false);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 13L, true);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 7935L, false);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 23L, true);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 42044L, false);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, -11L, false);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, -14L, false);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 7934L, false);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 7933L, true);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 10000000027L, false);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 14L, false);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 34980L, false);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 24L, false);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 15L, false);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 42041L, false);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, -8L, false);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 7940L, false);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 70L, false);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, -13L, false);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, -40L, false);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 18L, false);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, -12L, false);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, -47L, false);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, -49L, false);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 34979L, false);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 42040L, false);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 34978L, false);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, -41L, false);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, -42L, false);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 22L, false);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 25L, false);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 10L, false);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 67L, true);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, -39L, false);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 26L, false);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 62L, false);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, -48L, false);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 66L, false);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, -20L, false);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 7941L, false);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, -50L, false);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, -37L, false);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, -21L, false);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, -28L, false);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, -101L, false);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, -255379L, false);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, -2147483648L, false);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 9999991L, true);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 7567216125L, false);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 34982L, false);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 34977L, false);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 123456788L, false);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 123456791L, true);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, -91L, false);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 93L, false);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 10000000031L, false);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, -90L, false);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 92L, false);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 34983L, false);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, -92L, false);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, -89L, false);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, -78L, false);
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 82L, false);
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, -76L, false);
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 45L, false);
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 10000000032L, false);
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 42045L, false);
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 44L, false);
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, 46L, false);
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, -100L, false);
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, 19L, true);
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, 72L, false);
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, 91L, false);
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, -38L, false);
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, -75L, false);
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Chunk0003.Run();
        Console.WriteLine("OK");
    }
}
