public static class Test
{
        public static void Check(int c, long n, List<long> expected)
        {
            List<long> result = Solution.Factorize(n);
            if (result is null || !result.SequenceEqual(expected))
            {
                string shown = result is null ? "null" : "[" + string.Join(", ", result) + "]";
                throw new Exception($"case {c}: got {shown}, expected [{string.Join(", ", expected)}]");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 2L, [2L]);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 4L, [2L, 2L]);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 8L, [2L, 2L, 2L]);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 57L, [3L, 19L]);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 3249L, [3L, 3L, 19L, 19L]);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 185193L, [3L, 3L, 3L, 19L, 19L, 19L]);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 20577L, [3L, 19L, 19L, 19L]);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 18L, [2L, 3L, 3L]);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 10L, [2L, 5L]);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 15L, [3L, 5L]);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 28L, [2L, 2L, 7L]);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 1024L, [2L, 2L, 2L, 2L, 2L, 2L, 2L, 2L, 2L, 2L]);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 131L, [131L]);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 33L, [3L, 11L]);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 1000L, [2L, 2L, 2L, 5L, 5L, 5L]);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 100L, [2L, 2L, 5L, 5L]);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 123456789L, [3L, 3L, 3607L, 3803L]);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 987654321L, [3L, 3L, 17L, 17L, 379721L]);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 1025L, [5L, 5L, 41L]);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 11L, [11L]);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 1026L, [2L, 3L, 3L, 3L, 19L]);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 29L, [29L]);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 1027L, [13L, 79L]);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 14L, [2L, 7L]);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 34L, [2L, 17L]);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 13L, [13L]);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 99L, [3L, 3L, 11L]);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 132L, [2L, 2L, 3L, 11L]);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 123456790L, [2L, 5L, 37L, 333667L]);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 1023L, [3L, 11L, 31L]);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 123456788L, [2L, 2L, 7L, 13L, 17L, 71L, 281L]);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 32L, [2L, 2L, 2L, 2L, 2L]);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 31L, [31L]);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 1022L, [2L, 7L, 73L]);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 987654320L, [2L, 2L, 2L, 2L, 5L, 37L, 333667L]);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 123456791L, [123456791L]);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 1028L, [2L, 2L, 257L]);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 123456787L, [31L, 31L, 128467L]);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 123456792L, [2L, 2L, 2L, 3L, 59L, 87187L]);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 27L, [3L, 3L, 3L]);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 39L, [3L, 13L]);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 12L, [2L, 2L, 3L]);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 30L, [2L, 3L, 5L]);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 2147483647L, [2147483647L]);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 1207943L, [11L, 11L, 67L, 149L]);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 112234369L, [13L, 8633413L]);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 999983L, [999983L]);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 1003001001L, [3L, 31L, 10784957L]);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 43121192843L, [26731L, 1613153L]);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 1073741789L, [1073741789L]);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 9999999967L, [9999999967L]);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 1003001000L, [2L, 2L, 2L, 5L, 5L, 5L, 1003001L]);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 112234370L, [2L, 5L, 11223437L]);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 56L, [2L, 2L, 2L, 7L]);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 9999999966L, [2L, 3L, 11L, 457L, 331543L]);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 2147483646L, [2L, 3L, 3L, 7L, 11L, 31L, 151L, 331L]);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 1003000999L, [7L, 11L, 13L, 41L, 24439L]);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 1207942L, [2L, 41L, 14731L]);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 999984L, [2L, 2L, 2L, 2L, 3L, 83L, 251L]);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 79L, [79L]);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 80L, [2L, 2L, 2L, 2L, 5L]);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 1003001002L, [2L, 181L, 631L, 4391L]);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 78L, [2L, 3L, 13L]);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 77L, [7L, 11L]);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 112234368L, [2L, 2L, 2L, 2L, 2L, 2L, 2L, 3L, 19L, 15383L]);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 9999999965L, [5L, 29L, 1327L, 51971L]);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 83L, [83L]);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 76L, [2L, 2L, 19L]);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 75L, [3L, 5L, 5L]);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 112234367L, [7L, 16033481L]);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 52L, [2L, 2L, 13L]);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 112234371L, [3L, 37411457L]);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 2147483645L, [5L, 19L, 22605091L]);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 53L, [53L]);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 9999999964L, [2L, 2L, 17L, 17L, 31L, 173L, 1613L]);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 112234372L, [2L, 2L, 28058593L]);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 1003001004L, [2L, 2L, 3L, 3L, 27861139L]);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 101L, [101L]);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 6L, [2L, 3L]);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 1003001005L, [5L, 200600201L]);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 1073741788L, [2L, 2L, 7L, 2341L, 16381L]);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 67L, [67L]);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 123456786L, [2L, 3L, 20576131L]);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 1003001003L, [17L, 59L, 101L, 9901L]);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 47L, [47L]);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 58L, [2L, 29L]);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 26L, [2L, 13L]);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 51L, [3L, 17L]);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 55L, [5L, 11L]);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 38L, [2L, 19L]);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 37L, [37L]);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 17L, [17L]);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 125L, [5L, 5L, 5L]);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 7919L, [7919L]);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 987654322L, [2L, 701L, 704461L]);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 43121192841L, [3L, 3L, 131L, 1237L, 29567L]);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 43121192844L, [2L, 2L, 3L, 3593432737L]);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 987654323L, [987654323L]);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 43121192842L, [2L, 7L, 13L, 5717L, 41443L]);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 123456785L, [5L, 24691357L]);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 112234366L, [2L, 56117183L]);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 999982L, [2L, 79L, 6329L]);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 112234365L, [3L, 3L, 5L, 23L, 108439L]);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 43121192845L, [5L, 8624238569L]);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 2147483644L, [2L, 2L, 233L, 1103L, 2089L]);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 1207944L, [2L, 2L, 2L, 3L, 3L, 19L, 883L]);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 1073741790L, [2L, 3L, 5L, 11L, 47L, 107L, 647L]);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 1073741791L, [29L, 97L, 381707L]);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 9999999969L, [3L, 3333333323L]);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 2147483643L, [3L, 715827881L]);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 1207945L, [5L, 241589L]);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 43121192840L, [2L, 2L, 2L, 5L, 11L, 98002711L]);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 1207946L, [2L, 31L, 19483L]);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 1003000998L, [2L, 3L, 167L, 1000999L]);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 43121192839L, [239L, 180423401L]);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, 112234364L, [2L, 2L, 11L, 643L, 3967L]);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, 9999999968L, [2L, 2L, 2L, 2L, 2L, 7L, 7L, 6377551L]);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, 987654324L, [2L, 2L, 3L, 443L, 185789L]);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, 1207947L, [3L, 13L, 47L, 659L]);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, 999980L, [2L, 2L, 5L, 49999L]);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, 999979L, [999979L]);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, 999981L, [3L, 3L, 111109L]);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, 43121192838L, [2L, 3L, 7186865473L]);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, 987654319L, [987654319L]);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, 999985L, [5L, 7L, 28571L]);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, 2147483642L, [2L, 23L, 46684427L]);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, 2147483641L, [2699L, 795659L]);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, 46L, [2L, 23L]);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, 43121192837L, [769L, 2383L, 23531L]);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, 999987L, [3L, 257L, 1297L]);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, 987654325L, [5L, 5L, 7L, 337L, 16747L]);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, 1003000997L, [23L, 317L, 137567L]);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, 987654326L, [2L, 131L, 3769673L]);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, 1207948L, [2L, 2L, 7L, 7L, 6163L]);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, 999986L, [2L, 13L, 38461L]);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, 987654327L, [3L, 11L, 31L, 163L, 5923L]);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, 50L, [2L, 5L, 5L]);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, 999978L, [2L, 3L, 7L, 29L, 821L]);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, 999988L, [2L, 2L, 11L, 22727L]);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, 999977L, [11L, 90907L]);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, 999989L, [19L, 52631L]);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, 9999999963L, [3L, 3L, 3L, 370370369L]);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, 44L, [2L, 2L, 11L]);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, 43L, [43L]);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, 42L, [2L, 3L, 7L]);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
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
