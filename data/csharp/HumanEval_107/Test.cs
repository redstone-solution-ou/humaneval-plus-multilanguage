public static class Test
{
        public static void Check(int c, long n, (long Even, long Odd) expected)
        {
            (long Even, long Odd) result = Solution.EvenOddPalindrome(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: got {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 123L, (8L, 13L));
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 12L, (4L, 6L));
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 3L, (1L, 2L));
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 63L, (6L, 8L));
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 25L, (5L, 6L));
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 19L, (4L, 6L));
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 9L, (4L, 5L));
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 1L, (0L, 1L));
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 1000L, (48L, 60L));
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 500L, (28L, 30L));
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 777L, (38L, 48L));
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 10L, (4L, 5L));
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 15L, (4L, 6L));
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 27L, (5L, 6L));
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 35L, (5L, 7L));
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 50L, (6L, 7L));
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 89L, (8L, 9L));
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 201L, (8L, 20L));
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 51L, (6L, 7L));
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 11L, (4L, 6L));
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 26L, (5L, 6L));
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 778L, (38L, 48L));
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 88L, (8L, 9L));
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 202L, (9L, 20L));
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 28L, (5L, 6L));
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 200L, (8L, 20L));
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 31L, (5L, 6L));
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 30L, (5L, 6L));
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 999L, (48L, 60L));
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 32L, (5L, 6L));
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 36L, (5L, 7L));
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 87L, (7L, 9L));
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 779L, (38L, 48L));
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 998L, (48L, 59L));
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 203L, (9L, 20L));
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 86L, (7L, 9L));
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 33L, (5L, 7L));
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 14L, (4L, 6L));
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 29L, (5L, 6L));
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 34L, (5L, 7L));
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 24L, (5L, 6L));
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 204L, (9L, 20L));
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 13L, (4L, 6L));
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 23L, (5L, 6L));
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 780L, (38L, 48L));
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 85L, (7L, 9L));
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 781L, (38L, 48L));
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 206L, (9L, 20L));
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 16L, (4L, 6L));
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 499L, (28L, 30L));
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 84L, (7L, 9L));
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 207L, (9L, 20L));
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 17L, (4L, 6L));
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 205L, (9L, 20L));
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 997L, (48L, 59L));
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 199L, (8L, 20L));
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 498L, (28L, 30L));
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 37L, (5L, 7L));
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 776L, (38L, 47L));
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 775L, (38L, 47L));
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 22L, (5L, 6L));
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 52L, (6L, 7L));
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 83L, (7L, 9L));
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 774L, (38L, 47L));
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 782L, (38L, 48L));
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 78L, (7L, 9L));
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 21L, (4L, 6L));
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 208L, (9L, 20L));
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 773L, (38L, 47L));
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 98L, (8L, 9L));
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 209L, (9L, 20L));
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 497L, (28L, 30L));
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 772L, (38L, 47L));
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 996L, (48L, 59L));
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 18L, (4L, 6L));
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 8L, (4L, 4L));
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 53L, (6L, 7L));
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 7L, (3L, 4L));
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 38L, (5L, 7L));
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 79L, (7L, 9L));
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 90L, (8L, 9L));
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 20L, (4L, 6L));
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 771L, (38L, 47L));
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 97L, (8L, 9L));
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 82L, (7L, 9L));
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 6L, (3L, 3L));
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 496L, (28L, 30L));
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 770L, (38L, 47L));
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 77L, (7L, 9L));
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 62L, (6L, 8L));
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 91L, (8L, 9L));
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 783L, (38L, 48L));
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 502L, (28L, 30L));
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 61L, (6L, 8L));
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 210L, (9L, 20L));
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 92L, (8L, 9L));
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 60L, (6L, 8L));
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 93L, (8L, 9L));
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 503L, (28L, 30L));
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 501L, (28L, 30L));
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 76L, (7L, 8L));
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 75L, (7L, 8L));
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 59L, (6L, 8L));
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 888L, (47L, 50L));
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 555L, (28L, 36L));
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 400L, (18L, 30L));
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 978L, (48L, 57L));
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 505L, (28L, 31L));
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 506L, (28L, 31L));
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 401L, (18L, 30L));
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 979L, (48L, 58L));
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 504L, (28L, 30L));
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 96L, (8L, 9L));
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 556L, (28L, 36L));
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 887L, (46L, 50L));
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 507L, (28L, 31L));
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 889L, (47L, 50L));
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 508L, (28L, 31L));
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 554L, (28L, 35L));
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 977L, (48L, 57L));
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 402L, (18L, 30L));
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 399L, (18L, 30L));
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 553L, (28L, 35L));
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 95L, (8L, 9L));
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 890L, (47L, 50L));
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 398L, (18L, 30L));
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 509L, (28L, 31L));
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 886L, (46L, 50L));
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 99L, (8L, 10L));
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 510L, (28L, 31L));
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 511L, (28L, 31L));
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 891L, (47L, 50L));
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 94L, (8L, 9L));
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 552L, (28L, 35L));
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 551L, (28L, 35L));
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 550L, (28L, 35L));
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 397L, (18L, 30L));
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 885L, (46L, 50L));
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 980L, (48L, 58L));
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 396L, (18L, 30L));
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 884L, (46L, 50L));
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 100L, (8L, 10L));
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 512L, (28L, 31L));
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 994L, (48L, 59L));
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 995L, (48L, 59L));
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, 57L, (6L, 8L));
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 395L, (18L, 30L));
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, 892L, (47L, 50L));
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 557L, (28L, 36L));
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 982L, (48L, 58L));
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 993L, (48L, 59L));
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 80L, (7L, 9L));
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, 883L, (46L, 50L));
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, 981L, (48L, 58L));
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, 983L, (48L, 58L));
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, 58L, (6L, 8L));
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, 984L, (48L, 58L));
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, 403L, (18L, 30L));
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, 404L, (19L, 30L));
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, 5L, (2L, 3L));
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, 976L, (48L, 57L));
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, 974L, (48L, 57L));
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, 405L, (19L, 30L));
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, 985L, (48L, 58L));
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, 4L, (2L, 2L));
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, 973L, (48L, 57L));
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, 975L, (48L, 57L));
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, 893L, (47L, 50L));
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, 39L, (5L, 7L));
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, 494L, (28L, 30L));
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, 986L, (48L, 58L));
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, 101L, (8L, 11L));
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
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
