public static class Test
{
        public static void Check(int c, long n, string expected)
        {
            string result = Solution.Solve(n);
            if (!string.Equals(result, expected, StringComparison.Ordinal))
            {
                string shown = result is null ? "null" : $"\"{result}\"";
                throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 1000L, "1");
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 150L, "110");
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 147L, "1100");
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 333L, "1001");
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 963L, "10010");
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 1L, "1");
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 10L, "1");
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 101L, "10");
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 1111L, "100");
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 5000L, "101");
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 9999L, "100100");
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 819L, "10010");
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 15L, "110");
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 75L, "1100");
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 820L, "1010");
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 818L, "10001");
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 16L, "111");
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 1112L, "101");
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 17L, "1000");
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 9998L, "100011");
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 9997L, "100010");
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 821L, "1011");
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 2L, "10");
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 1110L, "11");
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 1113L, "110");
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 74L, "1011");
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 11L, "10");
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 14L, "101");
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 10000L, "1");
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 100L, "1");
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 73L, "1010");
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 27L, "1001");
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 35L, "1000");
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 817L, "10000");
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 1114L, "111");
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 9996L, "100001");
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 1115L, "1000");
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 12L, "11");
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 18L, "1001");
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 816L, "1111");
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 13L, "100");
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 36L, "1001");
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 28L, "1010");
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 1109L, "1011");
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 96L, "1111");
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 97L, "10000");
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 5001L, "110");
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 76L, "1101");
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 1116L, "1001");
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 9L, "1001");
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 815L, "1110");
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 822L, "1100");
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 26L, "1000");
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 814L, "1101");
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 72L, "1001");
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 4999L, "11111");
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 95L, "1110");
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 8L, "1000");
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 102L, "11");
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 25L, "111");
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 3L, "11");
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 9995L, "100000");
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 1107L, "1001");
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 33L, "110");
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 19L, "1010");
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 4L, "100");
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 1117L, "1010");
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 20L, "10");
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 1118L, "1011");
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 5L, "101");
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 24L, "110");
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 94L, "1101");
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 23L, "101");
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 34L, "111");
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 77L, "1110");
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 812L, "1011");
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 4998L, "11110");
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 6L, "110");
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 84L, "1100");
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 4997L, "11101");
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 813L, "1100");
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 29L, "1011");
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 103L, "100");
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 98L, "10001");
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 78L, "1111");
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 37L, "1010");
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 83L, "1011");
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 93L, "1100");
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 21L, "11");
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 1108L, "1010");
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 1119L, "1100");
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 31L, "100");
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 1120L, "100");
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 9994L, "11111");
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 85L, "1101");
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 79L, "10000");
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 7L, "111");
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 30L, "11");
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 71L, "1000");
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 9993L, "11110");
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 32L, "101");
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 52L, "111");
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 90L, "1001");
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 91L, "1010");
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 8888L, "100000");
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 7777L, "11100");
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 6666L, "11000");
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 5555L, "10100");
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 4444L, "10000");
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 3333L, "1100");
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 2222L, "1000");
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 1010L, "10");
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 7776L, "11011");
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 8889L, "100001");
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 3332L, "1011");
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 6667L, "11001");
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 6668L, "11010");
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 2223L, "1001");
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 2224L, "1010");
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 22L, "100");
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 7779L, "11110");
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 3331L, "1010");
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 7778L, "11101");
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 5554L, "10011");
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 6665L, "10111");
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 6669L, "11011");
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 2221L, "111");
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 8887L, "11111");
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 5553L, "10010");
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 4443L, "1111");
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 7780L, "10110");
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 57L, "1100");
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 5556L, "10101");
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 6664L, "10110");
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 56L, "1011");
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 5557L, "10110");
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 5552L, "10001");
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 3334L, "1101");
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 6670L, "10011");
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 4445L, "10001");
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 2219L, "1110");
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 2225L, "1011");
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 60L, "110");
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 5551L, "10000");
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 8886L, "11110");
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, 1009L, "1010");
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 2220L, "110");
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, 1011L, "11");
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 3330L, "1001");
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 55L, "1010");
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 2218L, "1101");
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 5550L, "1111");
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, 58L, "1101");
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, 1012L, "100");
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, 3329L, "10001");
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, 59L, "1110");
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, 7775L, "11010");
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, 6671L, "10100");
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, 6672L, "10101");
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, 2227L, "1101");
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, 8885L, "11101");
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, 70L, "111");
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, 1007L, "1000");
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, 54L, "1001");
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, 1008L, "1001");
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, 2228L, "1110");
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, 2226L, "1100");
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, 5547L, "10101");
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, 4442L, "1110");
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, 2230L, "111");
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, 2231L, "1000");
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, 1013L, "101");
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, 5548L, "10110");
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, 7782L, "11000");
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, 44L, "1000");
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, 7783L, "11001");
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Test.Check(176, 3328L, "10000");
            System.Console.WriteLine("ok 176 HEP_OK_TOKEN");
            Test.Check(177, 2232L, "1001");
            System.Console.WriteLine("ok 177 HEP_OK_TOKEN");
            Test.Check(178, 2233L, "1010");
            System.Console.WriteLine("ok 178 HEP_OK_TOKEN");
            Test.Check(179, 6673L, "10110");
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Test.Check(180, 53L, "1000");
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Test.Check(181, 5549L, "10111");
            System.Console.WriteLine("ok 181 HEP_OK_TOKEN");
            Test.Check(182, 2234L, "1011");
            System.Console.WriteLine("ok 182 HEP_OK_TOKEN");
            Test.Check(183, 69L, "1111");
            System.Console.WriteLine("ok 183 HEP_OK_TOKEN");
            Test.Check(184, 6663L, "10101");
            System.Console.WriteLine("ok 184 HEP_OK_TOKEN");
            Test.Check(185, 7774L, "11001");
            System.Console.WriteLine("ok 185 HEP_OK_TOKEN");
            Test.Check(186, 7773L, "11000");
            System.Console.WriteLine("ok 186 HEP_OK_TOKEN");
            Test.Check(187, 7772L, "10111");
            System.Console.WriteLine("ok 187 HEP_OK_TOKEN");
            Test.Check(188, 3335L, "1110");
            System.Console.WriteLine("ok 188 HEP_OK_TOKEN");
            Test.Check(189, 7771L, "10110");
            System.Console.WriteLine("ok 189 HEP_OK_TOKEN");
            Test.Check(190, 8884L, "11100");
            System.Console.WriteLine("ok 190 HEP_OK_TOKEN");
            Test.Check(191, 1014L, "110");
            System.Console.WriteLine("ok 191 HEP_OK_TOKEN");
            Test.Check(192, 3336L, "1111");
            System.Console.WriteLine("ok 192 HEP_OK_TOKEN");
            Test.Check(193, 3337L, "10000");
            System.Console.WriteLine("ok 193 HEP_OK_TOKEN");
            Test.Check(194, 4441L, "1101");
            System.Console.WriteLine("ok 194 HEP_OK_TOKEN");
            Test.Check(195, 8883L, "11011");
            System.Console.WriteLine("ok 195 HEP_OK_TOKEN");
            Test.Check(196, 5558L, "10111");
            System.Console.WriteLine("ok 196 HEP_OK_TOKEN");
            Test.Check(197, 3327L, "1111");
            System.Console.WriteLine("ok 197 HEP_OK_TOKEN");
            Test.Check(198, 65L, "1011");
            System.Console.WriteLine("ok 198 HEP_OK_TOKEN");
            Test.Check(199, 66L, "1100");
            System.Console.WriteLine("ok 199 HEP_OK_TOKEN");
        }
    }

    static class Chunk0004
    {
        public static void Run()
        {
            Test.Check(200, 63L, "1001");
            System.Console.WriteLine("ok 200 HEP_OK_TOKEN");
            Test.Check(201, 7770L, "10101");
            System.Console.WriteLine("ok 201 HEP_OK_TOKEN");
            Test.Check(202, 5559L, "11000");
            System.Console.WriteLine("ok 202 HEP_OK_TOKEN");
            Test.Check(203, 5560L, "10000");
            System.Console.WriteLine("ok 203 HEP_OK_TOKEN");
            Test.Check(204, 7769L, "11101");
            System.Console.WriteLine("ok 204 HEP_OK_TOKEN");
            Test.Check(205, 5561L, "10001");
            System.Console.WriteLine("ok 205 HEP_OK_TOKEN");
            Test.Check(206, 8890L, "11001");
            System.Console.WriteLine("ok 206 HEP_OK_TOKEN");
            Test.Check(207, 3338L, "10001");
            System.Console.WriteLine("ok 207 HEP_OK_TOKEN");
            Test.Check(208, 8882L, "11010");
            System.Console.WriteLine("ok 208 HEP_OK_TOKEN");
            Test.Check(209, 8891L, "11010");
            System.Console.WriteLine("ok 209 HEP_OK_TOKEN");
            Test.Check(210, 7768L, "11100");
            System.Console.WriteLine("ok 210 HEP_OK_TOKEN");
            Test.Check(211, 62L, "1000");
            System.Console.WriteLine("ok 211 HEP_OK_TOKEN");
            Test.Check(212, 5562L, "10010");
            System.Console.WriteLine("ok 212 HEP_OK_TOKEN");
            Test.Check(213, 8881L, "11001");
            System.Console.WriteLine("ok 213 HEP_OK_TOKEN");
            Test.Check(214, 64L, "1010");
            System.Console.WriteLine("ok 214 HEP_OK_TOKEN");
            Test.Check(215, 7767L, "11011");
            System.Console.WriteLine("ok 215 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Chunk0003.Run();
        Chunk0004.Run();
        Console.WriteLine("OK");
    }
}
