public static class Test
{
        static void Check(int c, long n, long expected)
        {
            long result = Solution.SumToN(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: SumToN({n}) returned {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, 1L, 1L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, 6L, 21L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, 11L, 66L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, 30L, 465L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, 100L, 5050L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, 2L, 3L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, 3L, 6L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, 4L, 10L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, 7L, 28L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, 15L, 120L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, 20L, 210L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, 25L, 325L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, 50L, 1275L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, 75L, 2850L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, 1000L, 500500L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(15, 14L, 105L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Check(16, 5L, 15L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, 16L, 136L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(18, 26L, 351L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Check(19, 92L, 4278L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Check(20, 19L, 190L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Check(21, 93L, 4371L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Check(22, 94L, 4465L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(23, 999L, 499500L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Check(24, 51L, 1326L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(25, 17L, 153L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Check(26, 21L, 231L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Check(27, 22L, 253L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, 8L, 36L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(29, 74L, 2775L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Check(30, 52L, 1378L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Check(31, 23L, 276L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Check(32, 91L, 4186L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, 76L, 2926L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(34, 24L, 300L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Check(35, 90L, 4095L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Check(36, 18L, 171L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Check(37, 13L, 91L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(38, 27L, 378L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Check(39, 998L, 498501L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Check(40, 55L, 1540L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Check(41, 65L, 2145L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Check(42, 66L, 2211L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Check(43, 73L, 2701L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(44, 89L, 4005L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Check(45, 56L, 1596L);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Check(46, 57L, 1653L);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Check(47, 997L, 497503L);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Check(48, 996L, 496506L);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Check(49, 77L, 3003L);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Check(50, 28L, 406L);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Check(51, 87L, 3828L);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Check(52, 88L, 3916L);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Check(53, 72L, 2628L);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Check(54, 54L, 1485L);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Check(55, 53L, 1431L);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Check(56, 86L, 3741L);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Check(57, 85L, 3655L);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Check(58, 78L, 3081L);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Check(59, 67L, 2278L);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Check(60, 29L, 435L);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Check(61, 58L, 1711L);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Check(62, 79L, 3160L);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Check(63, 995L, 495510L);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Check(64, 49L, 1225L);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Check(65, 71L, 2556L);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Check(66, 994L, 494515L);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Check(67, 59L, 1770L);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Check(68, 37L, 703L);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Check(69, 80L, 3240L);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Check(70, 48L, 1176L);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Check(71, 47L, 1128L);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Check(72, 38L, 741L);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Check(73, 64L, 2080L);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Check(74, 60L, 1830L);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Check(75, 992L, 492528L);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Check(76, 40L, 820L);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Check(77, 993L, 493521L);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Check(78, 81L, 3321L);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Check(79, 12L, 78L);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Check(80, 84L, 3570L);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Check(81, 39L, 780L);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Check(82, 9L, 45L);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Check(83, 63L, 2016L);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Check(84, 10L, 55L);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Check(85, 83L, 3486L);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Check(86, 62L, 1953L);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Check(87, 991L, 491536L);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Check(88, 61L, 1891L);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Check(89, 36L, 666L);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Check(90, 45L, 1035L);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Check(91, 35L, 630L);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Check(92, 68L, 2346L);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Check(93, 990L, 490545L);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Check(94, 1001L, 501501L);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Check(95, 69L, 2415L);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Check(96, 95L, 4560L);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Check(97, 34L, 595L);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Check(98, 70L, 2485L);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Check(99, 96L, 4656L);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Check(100, 1000000L, 500000500000L);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Check(101, 500000L, 125000250000L);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Check(102, 532178L, 141606977931L);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Check(103, 215L, 23220L);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Check(104, 217L, 23653L);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Check(105, 214L, 23005L);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Check(106, 216L, 23436L);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Check(107, 499998L, 124999250001L);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Check(108, 532179L, 141607510110L);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Check(109, 499995L, 124997750010L);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Check(110, 213L, 22791L);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Check(111, 499997L, 124998750003L);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Check(112, 499999L, 124999750000L);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Check(113, 43L, 946L);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Check(114, 212L, 22578L);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Check(115, 532177L, 141606445753L);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Check(116, 499996L, 124998250006L);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Check(117, 999999L, 499999500000L);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Check(118, 500001L, 125000750001L);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Check(119, 499994L, 124997250015L);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Check(120, 1000001L, 500001500001L);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Check(121, 532180L, 141608042290L);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Check(122, 999998L, 499998500001L);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Check(123, 44L, 990L);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Check(124, 532181L, 141608574471L);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Check(125, 500002L, 125001250003L);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Check(126, 42L, 903L);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Check(127, 1000002L, 500002500003L);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Check(128, 999997L, 499997500003L);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Check(129, 218L, 23871L);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Check(130, 532182L, 141609106653L);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Check(131, 1000003L, 500003500006L);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Check(132, 46L, 1081L);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Check(133, 1000004L, 500004500010L);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Check(134, 41L, 861L);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Check(135, 211L, 22366L);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Check(136, 999996L, 499996500006L);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Check(137, 532176L, 141605913576L);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Check(138, 219L, 24090L);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Check(139, 220L, 24310L);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Check(140, 500003L, 125001750006L);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Check(141, 532183L, 141609638836L);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Check(142, 499993L, 124996750021L);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Check(143, 532184L, 141610171020L);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Check(144, 532175L, 141605381400L);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Check(145, 500004L, 125002250010L);
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Check(146, 1002L, 502503L);
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Check(147, 532174L, 141604849225L);
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Check(148, 210L, 22155L);
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Check(149, 209L, 21945L);
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Check(150, 499992L, 124996250028L);
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Check(151, 532173L, 141604317051L);
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Check(152, 1003L, 503506L);
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Check(153, 532185L, 141610703205L);
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Check(154, 221L, 24531L);
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Check(155, 82L, 3403L);
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Check(156, 1000005L, 500005500015L);
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Check(157, 1000006L, 500006500021L);
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Check(158, 1004L, 504510L);
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Check(159, 1005L, 505515L);
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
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
