public static class Test
{
        public static void Check(int c, long n, long expected)
        {
            long result = Solution.LargestPrimeFactor(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: got {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 15L, 5L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 27L, 3L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 63L, 7L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 330L, 11L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 13195L, 29L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 100L, 5L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 256L, 2L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 500L, 5L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 873L, 97L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 9999L, 101L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 121L, 11L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 1764L, 7L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 4096L, 2L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 243L, 3L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 1024L, 2L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 4097L, 241L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 1765L, 353L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 120L, 5L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 501L, 167L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 4095L, 13L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 10000L, 5L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 255L, 17L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 1025L, 41L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 4094L, 89L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 242L, 11L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 1763L, 43L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 254L, 127L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 9998L, 4999L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 872L, 109L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 9997L, 769L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 502L, 251L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 119L, 17L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 9996L, 17L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 874L, 23L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 253L, 23L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 252L, 7L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 1762L, 881L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 122L, 61L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 4098L, 683L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 871L, 67L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 1023L, 31L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 9995L, 1999L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 870L, 29L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 99L, 11L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 98L, 7L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 118L, 59L);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 1761L, 587L);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 117L, 13L);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 123L, 41L);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 10001L, 137L);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 87L, 29L);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 92L, 23L);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 869L, 79L);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 1766L, 883L);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 93L, 31L);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 875L, 7L);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 244L, 61L);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 9994L, 263L);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 1767L, 31L);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 1760L, 11L);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 124L, 31L);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 245L, 7L);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 116L, 29L);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 9L, 3L);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 88L, 11L);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 10L, 5L);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 86L, 43L);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 246L, 41L);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 85L, 17L);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 115L, 23L);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 247L, 19L);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 1022L, 73L);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 91L, 13L);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 248L, 31L);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 125L, 5L);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 94L, 47L);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 10002L, 1667L);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 249L, 83L);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 1768L, 17L);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 876L, 73L);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 38L, 19L);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 868L, 31L);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 1020L, 17L);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 8L, 2L);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 1026L, 19L);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 90L, 5L);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 866L, 433L);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 39L, 13L);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 867L, 17L);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 9993L, 3331L);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 1027L, 79L);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 9992L, 1249L);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 1029L, 7L);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 1028L, 257L);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 40L, 5L);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 18L, 3L);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 60L, 5L);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 49L, 7L);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 95L, 19L);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 48L, 3L);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 114L, 19L);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 96L, 3L);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 72L, 3L);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 1030L, 103L);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 9991L, 103L);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 13433L, 101L);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 456745L, 547L);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 568623L, 17231L);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 32767L, 151L);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 4L, 2L);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 6L, 3L);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 12L, 3L);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 21L, 7L);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 13432L, 73L);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 13434L, 2239L);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 22L, 11L);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 32766L, 127L);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 13435L, 2687L);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 20L, 5L);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 456744L, 19031L);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 568622L, 284311L);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 81L, 3L);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 456743L, 919L);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 456742L, 1597L);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 13431L, 37L);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 32765L, 6553L);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 80L, 5L);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 456741L, 2671L);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 456746L, 113L);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 32764L, 8191L);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 32763L, 163L);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 568621L, 6389L);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 82L, 41L);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 568624L, 5077L);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 32768L, 2L);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 13430L, 79L);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 456740L, 557L);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 13429L, 1033L);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 456739L, 401L);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 32762L, 16381L);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 32769L, 331L);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 456747L, 152249L);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 14L, 7L);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 32761L, 181L);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 32770L, 113L);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, 568620L, 13L);
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 24L, 3L);
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, 52L, 13L);
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 568625L, 4549L);
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 51L, 17L);
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 456738L, 76123L);
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 30L, 5L);
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, 50L, 5L);
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, 32760L, 13L);
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, 13428L, 373L);
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, 13427L, 463L);
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, 1000000L, 5L);
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, 16L, 2L);
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, 25L, 5L);
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, 13436L, 3359L);
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, 456749L, 5503L);
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, 13437L, 1493L);
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, 26L, 13L);
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, 456748L, 1283L);
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, 568626L, 94771L);
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, 13438L, 6719L);
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, 13439L, 151L);
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, 456750L, 29L);
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, 456751L, 691L);
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, 456752L, 28547L);
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, 28L, 7L);
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, 32759L, 47L);
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, 84L, 7L);
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, 456753L, 13841L);
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, 65L, 13L);
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, 64L, 2L);
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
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
