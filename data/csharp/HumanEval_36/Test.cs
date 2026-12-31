public static class Test
{
        public static void Check(int c, long n, long expected)
        {
            long result = Solution.FizzBuzz(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: got {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 50L, 0L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 78L, 2L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 79L, 3L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 100L, 3L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 200L, 6L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 4000L, 192L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 10000L, 639L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 100000L, 8026L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 1L, 0L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 10L, 0L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 20L, 0L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 30L, 0L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 70L, 0L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 71L, 0L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 72L, 0L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 73L, 0L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 74L, 0L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 75L, 0L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 31L, 0L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 69L, 0L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 9L, 0L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 77L, 0L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 76L, 0L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 8L, 0L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 2L, 0L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 21L, 0L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 68L, 0L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 22L, 0L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 29L, 0L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 23L, 0L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 32L, 0L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 3L, 0L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 11L, 0L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 33L, 0L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 19L, 0L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 86L, 3L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 7L, 0L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 12L, 0L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 4L, 0L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 28L, 0L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 6L, 0L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 60L, 0L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 85L, 3L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 5L, 0L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 80L, 3L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 61L, 0L);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 59L, 0L);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 62L, 0L);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 63L, 0L);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 84L, 3L);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 18L, 0L);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 27L, 0L);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 81L, 3L);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 64L, 0L);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 26L, 0L);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 83L, 3L);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 82L, 3L);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 13L, 0L);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 66L, 0L);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 24L, 0L);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 34L, 0L);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 43L, 0L);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 42L, 0L);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 14L, 0L);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 65L, 0L);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 67L, 0L);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 94L, 3L);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 25L, 0L);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 51L, 0L);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 17L, 0L);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 52L, 0L);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 41L, 0L);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 40L, 0L);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 16L, 0L);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 58L, 0L);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 15L, 0L);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 555555L, 43688L);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 303L, 10L);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 12345L, 747L);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 2000L, 95L);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 9999L, 639L);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 123456L, 9487L);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 304L, 10L);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 9998L, 639L);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 12344L, 747L);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 302L, 10L);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 12346L, 747L);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 12347L, 747L);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 12348L, 747L);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 12343L, 747L);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 123455L, 9487L);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 123454L, 9487L);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 555554L, 43688L);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 123453L, 9487L);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 10001L, 639L);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 301L, 10L);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 123457L, 9487L);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 12341L, 747L);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 1999L, 95L);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 12342L, 747L);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 123452L, 9487L);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 555556L, 43688L);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 9997L, 638L);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 92L, 3L);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 90L, 3L);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 91L, 3L);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 123451L, 9487L);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 93L, 3L);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 12350L, 747L);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 555552L, 43688L);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 12351L, 747L);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 555551L, 43688L);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 123458L, 9487L);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 9996L, 638L);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 12352L, 747L);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 555550L, 43688L);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 555557L, 43688L);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 12340L, 747L);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 10002L, 639L);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 555553L, 43688L);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 555558L, 43688L);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 44L, 0L);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 12349L, 747L);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 555549L, 43688L);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 45L, 0L);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 123459L, 9487L);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 12339L, 747L);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 305L, 10L);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 49L, 0L);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 300L, 10L);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 555559L, 43688L);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 555560L, 43688L);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 123460L, 9487L);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 95L, 3L);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 1000L, 47L);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 2001L, 95L);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 2002L, 95L);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 2004L, 95L);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 1998L, 95L);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 2003L, 95L);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 53L, 0L);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 54L, 0L);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 2005L, 95L);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 555561L, 43688L);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 1997L, 95L);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, 55L, 0L);
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, 48L, 0L);
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, 555562L, 43688L);
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, 1996L, 95L);
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, 47L, 0L);
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, 306L, 10L);
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, 307L, 10L);
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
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
