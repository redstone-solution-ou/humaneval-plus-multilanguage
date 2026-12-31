public static class Test
{
        public static void Check(int c, long n, long expected)
        {
            long result = Solution.GetMaxTriples(n);
            if (result != expected)
            {
                throw new Exception($"case {c}: GetMaxTriples({n}) returned {result}, expected {expected}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, 5L, 1L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, 6L, 4L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, 10L, 36L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, 100L, 53361L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, 1L, 0L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, 2L, 0L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, 3L, 0L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, 4L, 1L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, 7L, 10L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, 12L, 60L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, 15L, 130L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, 20L, 321L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, 25L, 736L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, 30L, 1260L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, 29L, 1089L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, 16L, 175L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, 19L, 306L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, 18L, 240L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, 17L, 185L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, 21L, 399L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, 26L, 764L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, 31L, 1450L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, 11L, 39L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, 22L, 490L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, 8L, 11L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, 27L, 900L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, 24L, 616L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, 32L, 1495L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, 28L, 1053L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, 33L, 1705L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, 23L, 511L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, 9L, 21L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, 14L, 94L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, 13L, 88L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, 34L, 1936L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, 35L, 1991L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, 36L, 2244L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, 49L, 6016L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, 37L, 2520L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, 73L, 20448L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, 77L, 23425L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, 50L, 6136L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, 74L, 20724L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, 75L, 21900L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, 76L, 23125L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, 38L, 2586L);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, 78L, 24700L);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, 48L, 5520L);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, 51L, 6664L);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, 52L, 7225L);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, 98L, 49136L);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, 79L, 26026L);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, 53L, 7361L);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, 72L, 19320L);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, 42L, 3640L);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, 41L, 3289L);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, 99L, 51216L);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, 80L, 26351L);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, 54L, 7956L);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, 40L, 3211L);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, 68L, 15961L);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, 39L, 2886L);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, 81L, 27729L);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, 67L, 15730L);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, 69L, 16951L);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, 43L, 4018L);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, 61L, 11800L);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, 70L, 17986L);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, 65L, 13881L);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, 71L, 18239L);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, 102L, 56100L);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, 101L, 53889L);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, 82L, 29160L);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, 47L, 5055L);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, 46L, 4950L);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, 66L, 14784L);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, 45L, 4515L);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, 57L, 9405L);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, 60L, 11020L);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, 58L, 10108L);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, 59L, 10279L);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, 103L, 58378L);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, 97L, 48640L);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, 56L, 8739L);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, 104L, 58939L);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, 96L, 46624L);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, 44L, 4109L);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, 105L, 61285L);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, 83L, 29511L);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, 95L, 44671L);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, 94L, 44206L);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, 64L, 13671L);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, 84L, 30996L);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, 85L, 32536L);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, 63L, 12810L);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, 86L, 32914L);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, 55L, 8586L);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, 87L, 34510L);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, 62L, 11990L);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, 200L, 431211L);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, 199L, 429066L);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, 201L, 439989L);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, 198L, 420420L);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, 202L, 448900L);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, 90L, 38280L);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, 91L, 40050L);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, 92L, 40485L);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, 203L, 451111L);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, 93L, 42315L);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, 197L, 411905L);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, 196L, 409825L);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, 195L, 401440L);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, 194L, 393184L);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, 204L, 460156L);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, 88L, 36163L);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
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
