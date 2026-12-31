public static class Test
{
        public static void Check(int c, long number, string expected)
        {
            string result = Solution.IntToMiniRoman(number);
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
            Test.Check(0, 19L, "xix");
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 152L, "clii");
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 251L, "ccli");
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 426L, "cdxxvi");
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 500L, "d");
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 1L, "i");
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 4L, "iv");
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 43L, "xliii");
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 90L, "xc");
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 94L, "xciv");
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 532L, "dxxxii");
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 900L, "cm");
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 994L, "cmxciv");
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 1000L, "m");
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 111L, "cxi");
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 888L, "dccclxxxviii");
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 2L, "ii");
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 10L, "x");
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 39L, "xxxix");
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 100L, "c");
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 399L, "cccxcix");
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 871L, "dccclxxi");
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 3L, "iii");
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 5L, "v");
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 37L, "xxxvii");
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 870L, "dccclxx");
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 38L, "xxxviii");
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 889L, "dccclxxxix");
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 400L, "cd");
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 872L, "dccclxxii");
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 110L, "cx");
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 6L, "vi");
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 8L, "viii");
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 7L, "vii");
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 101L, "ci");
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 109L, "cix");
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 40L, "xl");
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 36L, "xxxvi");
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 41L, "xli");
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 35L, "xxxv");
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 102L, "cii");
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 34L, "xxxiv");
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 112L, "cxii");
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 113L, "cxiii");
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 114L, "cxiv");
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 9L, "ix");
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 873L, "dccclxxiii");
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 874L, "dccclxxiv");
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 33L, "xxxiii");
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 891L, "dcccxci");
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 103L, "ciii");
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 42L, "xlii");
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 108L, "cviii");
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 868L, "dccclxviii");
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 11L, "xi");
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 869L, "dccclxix");
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 99L, "xcix");
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 22L, "xxii");
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 51L, "li");
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 887L, "dccclxxxvii");
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 52L, "lii");
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 890L, "dcccxc");
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 63L, "lxiii");
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 12L, "xii");
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 62L, "lxii");
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 55L, "lv");
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 54L, "liv");
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 14L, "xiv");
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 21L, "xxi");
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 45L, "xlv");
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 107L, "cvii");
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 13L, "xiii");
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 20L, "xx");
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 398L, "cccxcviii");
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 106L, "cvi");
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 98L, "xcviii");
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 53L, "liii");
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 23L, "xxiii");
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 115L, "cxv");
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 105L, "cv");
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 44L, "xliv");
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 56L, "lvi");
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 32L, "xxxii");
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 104L, "civ");
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 97L, "xcvii");
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 57L, "lvii");
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 892L, "dcccxcii");
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 31L, "xxxi");
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 397L, "cccxcvii");
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 886L, "dccclxxxvi");
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 875L, "dccclxxv");
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 64L, "lxiv");
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 30L, "xxx");
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 26L, "xxvi");
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 50L, "l");
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 96L, "xcvi");
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 91L, "xci");
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 46L, "xlvi");
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 867L, "dccclxvii");
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 885L, "dccclxxxv");
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 866L, "dccclxvi");
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 18L, "xviii");
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 89L, "lxxxix");
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 88L, "lxxxviii");
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 883L, "dccclxxxiii");
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 15L, "xv");
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 884L, "dccclxxxiv");
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 29L, "xxix");
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 276L, "cclxxvi");
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 388L, "ccclxxxviii");
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 877L, "dccclxxvii");
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 935L, "cmxxxv");
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 999L, "cmxcix");
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 864L, "dccclxiv");
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 923L, "cmxxiii");
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 603L, "dciii");
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 843L, "dcccxliii");
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 936L, "cmxxxvi");
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 934L, "cmxxxiv");
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 865L, "dccclxv");
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 878L, "dccclxxviii");
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 937L, "cmxxxvii");
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 389L, "ccclxxxix");
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 933L, "cmxxxiii");
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 876L, "dccclxxvi");
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 95L, "xcv");
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 932L, "cmxxxii");
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 998L, "cmxcviii");
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 924L, "cmxxiv");
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 997L, "cmxcvii");
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 938L, "cmxxxviii");
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 386L, "ccclxxxvi");
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 925L, "cmxxv");
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 385L, "ccclxxxv");
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 922L, "cmxxii");
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 387L, "ccclxxxvii");
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 602L, "dcii");
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 842L, "dcccxlii");
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 921L, "cmxxi");
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 275L, "cclxxv");
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 863L, "dccclxiii");
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 840L, "dcccxl");
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 277L, "cclxxvii");
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 931L, "cmxxxi");
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 930L, "cmxxx");
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, 844L, "dcccxliv");
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 274L, "cclxxiv");
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, 927L, "cmxxvii");
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 384L, "ccclxxxiv");
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 928L, "cmxxviii");
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 845L, "dcccxlv");
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 841L, "dcccxli");
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, 27L, "xxvii");
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, 996L, "cmxcvi");
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, 926L, "cmxxvi");
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, 28L, "xxviii");
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, 604L, "dciv");
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, 279L, "cclxxix");
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, 601L, "dci");
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, 278L, "cclxxviii");
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, 273L, "cclxxiii");
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, 929L, "cmxxix");
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, 272L, "cclxxii");
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, 280L, "cclxxx");
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, 281L, "cclxxxi");
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, 600L, "dc");
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, 271L, "cclxxi");
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, 605L, "dcv");
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, 93L, "xciii");
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, 879L, "dccclxxix");
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, 24L, "xxiv");
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, 995L, "cmxcv");
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, 383L, "ccclxxxiii");
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, 25L, "xxv");
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, 839L, "dcccxxxix");
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, 382L, "ccclxxxii");
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Test.Check(176, 606L, "dcvi");
            System.Console.WriteLine("ok 176 HEP_OK_TOKEN");
            Test.Check(177, 390L, "cccxc");
            System.Console.WriteLine("ok 177 HEP_OK_TOKEN");
            Test.Check(178, 599L, "dxcix");
            System.Console.WriteLine("ok 178 HEP_OK_TOKEN");
            Test.Check(179, 598L, "dxcviii");
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Test.Check(180, 939L, "cmxxxix");
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Test.Check(181, 48L, "xlviii");
            System.Console.WriteLine("ok 181 HEP_OK_TOKEN");
            Test.Check(182, 391L, "cccxci");
            System.Console.WriteLine("ok 182 HEP_OK_TOKEN");
            Test.Check(183, 78L, "lxxviii");
            System.Console.WriteLine("ok 183 HEP_OK_TOKEN");
            Test.Check(184, 392L, "cccxcii");
            System.Console.WriteLine("ok 184 HEP_OK_TOKEN");
            Test.Check(185, 992L, "cmxcii");
            System.Console.WriteLine("ok 185 HEP_OK_TOKEN");
            Test.Check(186, 79L, "lxxix");
            System.Console.WriteLine("ok 186 HEP_OK_TOKEN");
            Test.Check(187, 76L, "lxxvi");
            System.Console.WriteLine("ok 187 HEP_OK_TOKEN");
            Test.Check(188, 71L, "lxxi");
            System.Console.WriteLine("ok 188 HEP_OK_TOKEN");
            Test.Check(189, 862L, "dccclxii");
            System.Console.WriteLine("ok 189 HEP_OK_TOKEN");
            Test.Check(190, 77L, "lxxvii");
            System.Console.WriteLine("ok 190 HEP_OK_TOKEN");
            Test.Check(191, 861L, "dccclxi");
            System.Console.WriteLine("ok 191 HEP_OK_TOKEN");
            Test.Check(192, 75L, "lxxv");
            System.Console.WriteLine("ok 192 HEP_OK_TOKEN");
            Test.Check(193, 80L, "lxxx");
            System.Console.WriteLine("ok 193 HEP_OK_TOKEN");
            Test.Check(194, 993L, "cmxciii");
            System.Console.WriteLine("ok 194 HEP_OK_TOKEN");
            Test.Check(195, 70L, "lxx");
            System.Console.WriteLine("ok 195 HEP_OK_TOKEN");
            Test.Check(196, 72L, "lxxii");
            System.Console.WriteLine("ok 196 HEP_OK_TOKEN");
            Test.Check(197, 61L, "lxi");
            System.Console.WriteLine("ok 197 HEP_OK_TOKEN");
            Test.Check(198, 282L, "cclxxxii");
            System.Console.WriteLine("ok 198 HEP_OK_TOKEN");
            Test.Check(199, 81L, "lxxxi");
            System.Console.WriteLine("ok 199 HEP_OK_TOKEN");
        }
    }

    static class Chunk0004
    {
        public static void Run()
        {
            Test.Check(200, 69L, "lxix");
            System.Console.WriteLine("ok 200 HEP_OK_TOKEN");
            Test.Check(201, 73L, "lxxiii");
            System.Console.WriteLine("ok 201 HEP_OK_TOKEN");
            Test.Check(202, 859L, "dccclix");
            System.Console.WriteLine("ok 202 HEP_OK_TOKEN");
            Test.Check(203, 74L, "lxxiv");
            System.Console.WriteLine("ok 203 HEP_OK_TOKEN");
            Test.Check(204, 846L, "dcccxlvi");
            System.Console.WriteLine("ok 204 HEP_OK_TOKEN");
            Test.Check(205, 393L, "cccxciii");
            System.Console.WriteLine("ok 205 HEP_OK_TOKEN");
            Test.Check(206, 860L, "dccclx");
            System.Console.WriteLine("ok 206 HEP_OK_TOKEN");
            Test.Check(207, 920L, "cmxx");
            System.Console.WriteLine("ok 207 HEP_OK_TOKEN");
            Test.Check(208, 847L, "dcccxlvii");
            System.Console.WriteLine("ok 208 HEP_OK_TOKEN");
            Test.Check(209, 858L, "dccclviii");
            System.Console.WriteLine("ok 209 HEP_OK_TOKEN");
            Test.Check(210, 49L, "xlix");
            System.Console.WriteLine("ok 210 HEP_OK_TOKEN");
            Test.Check(211, 82L, "lxxxii");
            System.Console.WriteLine("ok 211 HEP_OK_TOKEN");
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
