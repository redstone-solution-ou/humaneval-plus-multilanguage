public static class Test
{
        static string Show(List<long> values) =>
            values is null ? "null" : "[" + string.Join(", ", values) + "]";

        public static void Check(int c, List<long> numbers, long delimiter, List<long> expected)
        {
            List<long> result = Solution.Intersperse(numbers, delimiter);
            if (result is null || !result.SequenceEqual(expected))
            {
                throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, new List<long>(), 7L, new List<long>());
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, new List<long> { 5L, 6L, 3L, 2L }, 8L, new List<long> { 5L, 8L, 6L, 8L, 3L, 8L, 2L });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, new List<long> { 2L, 2L, 2L }, 2L, new List<long> { 2L, 2L, 2L, 2L, 2L });
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, new List<long> { 1L, 2L, 3L }, 0L, new List<long> { 1L, 0L, 2L, 0L, 3L });
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, new List<long> { 2L, 4L, 6L, 8L }, 1L, new List<long> { 2L, 1L, 4L, 1L, 6L, 1L, 8L });
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, new List<long> { 9L, 9L, 9L, 9L, 9L, 9L }, 7L, new List<long> { 9L, 7L, 9L, 7L, 9L, 7L, 9L, 7L, 9L, 7L, 9L });
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, new List<long> { 10L }, 5L, new List<long> { 10L });
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, new List<long> { 5L, 7L }, 2L, new List<long> { 5L, 2L, 7L });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, new List<long> { 1L, 3L, 5L, 7L }, 4L, new List<long> { 1L, 4L, 3L, 4L, 5L, 4L, 7L });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, new List<long> { 2L, 3L }, 1L, new List<long> { 2L, 1L, 3L });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, new List<long> { 5L, 10L, 15L }, 0L, new List<long> { 5L, 0L, 10L, 0L, 15L });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, new List<long> { 0L, 0L, 0L }, 7L, new List<long> { 0L, 7L, 0L, 7L, 0L });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, new List<long> { 1L, 9L, 5L, 6L }, 3L, new List<long> { 1L, 3L, 9L, 3L, 5L, 3L, 6L });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, new List<long> { 2L, 3L }, 0L, new List<long> { 2L, 0L, 3L });
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, new List<long> { 0L, 0L, 0L }, 8L, new List<long> { 0L, 8L, 0L, 8L, 0L });
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, new List<long> { 1L, 2L, 3L, 2L }, 0L, new List<long> { 1L, 0L, 2L, 0L, 3L, 0L, 2L });
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, new List<long> { 7L }, 2L, new List<long> { 7L });
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, new List<long> { 3L }, 1L, new List<long> { 3L });
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, new List<long> { 5L, 7L }, 3L, new List<long> { 5L, 3L, 7L });
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, new List<long> { 5L, 7L }, 5L, new List<long> { 5L, 5L, 7L });
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, new List<long>(), 2L, new List<long>());
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, new List<long> { 9L, 9L, 9L, 9L, 9L, 9L, 9L }, 7L, new List<long> { 9L, 7L, 9L, 7L, 9L, 7L, 9L, 7L, 9L, 7L, 9L, 7L, 9L });
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, new List<long> { 5L, 7L }, 15L, new List<long> { 5L, 15L, 7L });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, new List<long> { 3L }, 0L, new List<long> { 3L });
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, new List<long> { 1L, 9L, 5L, 6L, 5L }, 3L, new List<long> { 1L, 3L, 9L, 3L, 5L, 3L, 6L, 3L, 5L });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, new List<long> { 2L, 2L }, 1L, new List<long> { 2L, 1L, 2L });
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, new List<long> { 0L, 0L, 0L, -1L }, 7L, new List<long> { 0L, 7L, 0L, 7L, 0L, 7L, -1L });
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, new List<long> { 7L, 9L }, 15L, new List<long> { 7L, 15L, 9L });
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, new List<long> { 2L, 3L, 2L, -46L }, 0L, new List<long> { 2L, 0L, 3L, 0L, 2L, 0L, -46L });
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, new List<long>(), 1L, new List<long>());
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, new List<long> { 3L }, 7L, new List<long> { 3L });
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, new List<long> { 1L, 1L, 1L, 1L, 1L, 1L }, 0L, new List<long> { 1L, 0L, 1L, 0L, 1L, 0L, 1L, 0L, 1L, 0L, 1L });
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, new List<long> { -2L, 5L, 10L, -5L, 2L }, -8L, new List<long> { -2L, -8L, 5L, -8L, 10L, -8L, -5L, -8L, 2L });
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, new List<long> { 3L, 6L, 2L, 5L, 1L, 9L }, 0L, new List<long> { 3L, 0L, 6L, 0L, 2L, 0L, 5L, 0L, 1L, 0L, 9L });
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, new List<long> { 7L, 3L, 6L, 8L, 4L, 2L, 1L }, -1L, new List<long> { 7L, -1L, 3L, -1L, 6L, -1L, 8L, -1L, 4L, -1L, 2L, -1L, 1L });
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, new List<long> { 4L, 1L, 2L, 3L }, 4L, new List<long> { 4L, 4L, 1L, 4L, 2L, 4L, 3L });
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, new List<long> { 1L, 2L, 3L, 4L }, 4L, new List<long> { 1L, 4L, 2L, 4L, 3L, 4L, 4L });
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, new List<long> { 4L }, 4L, new List<long> { 4L });
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, new List<long> { -1L, -2L, -3L }, -4L, new List<long> { -1L, -4L, -2L, -4L, -3L });
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, new List<long> { 1L, 2L, 3L, 4L }, 10000L, new List<long> { 1L, 10000L, 2L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, new List<long>(), 8L, new List<long>());
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, new List<long> { 3L, 4L }, 10000L, new List<long> { 3L, 10000L, 4L });
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, new List<long> { 3L, 4L }, -8L, new List<long> { 3L, -8L, 4L });
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, new List<long> { 3L, 6L, 2L, 5L, 1L, 9L }, 1L, new List<long> { 3L, 1L, 6L, 1L, 2L, 1L, 5L, 1L, 1L, 1L, 9L });
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, new List<long> { -2L, 5L, 10L, -5L, 2L }, -7L, new List<long> { -2L, -7L, 5L, -7L, 10L, -7L, -5L, -7L, 2L });
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, new List<long> { 3L, 6L, 2L, 3L, 5L, 1L }, -1L, new List<long> { 3L, -1L, 6L, -1L, 2L, -1L, 3L, -1L, 5L, -1L, 1L });
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, new List<long> { 1L, 1L, 1L, 1L, 1L, 1L }, -5L, new List<long> { 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L });
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, new List<long> { 4L }, -5L, new List<long> { 4L });
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, new List<long> { 1L, 3L, 4L }, 10000L, new List<long> { 1L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, new List<long> { 2L, 3L, 4L }, 10000L, new List<long> { 2L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, new List<long> { -2L, 3L, 4L }, -8L, new List<long> { -2L, -8L, 3L, -8L, 4L });
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, new List<long> { -2L, 5L, 10L, -5L, 2L, 5L }, 5L, new List<long> { -2L, 5L, 5L, 5L, 10L, 5L, -5L, 5L, 2L, 5L, 5L });
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, new List<long> { 4L, 4L }, -5L, new List<long> { 4L, -5L, 4L });
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, new List<long> { 1L, 3L, 4L, 1L }, 6L, new List<long> { 1L, 6L, 3L, 6L, 4L, 6L, 1L });
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, new List<long> { 1L, 2L, 3L, 4L }, 6L, new List<long> { 1L, 6L, 2L, 6L, 3L, 6L, 4L });
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, new List<long> { 3L, 6L, 5L, 1L, 9L }, 0L, new List<long> { 3L, 0L, 6L, 0L, 5L, 0L, 1L, 0L, 9L });
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, new List<long> { -2L, 2L, 5L, 10L, -5L, 2L }, -7L, new List<long> { -2L, -7L, 2L, -7L, 5L, -7L, 10L, -7L, -5L, -7L, 2L });
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, new List<long> { 7L, 1L, 1L, 1L, 1L, 1L, 1L }, -5L, new List<long> { 7L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L });
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, new List<long> { 3L, 7L, 5L, 1L, 9L }, 9L, new List<long> { 3L, 9L, 7L, 9L, 5L, 9L, 1L, 9L, 9L });
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, new List<long> { 1L, 2L, 3L, 4L }, 9L, new List<long> { 1L, 9L, 2L, 9L, 3L, 9L, 4L });
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, new List<long> { 3L, 2L, 4L }, -8L, new List<long> { 3L, -8L, 2L, -8L, 4L });
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, new List<long> { 2L, 3L, 4L }, 5L, new List<long> { 2L, 5L, 3L, 5L, 4L });
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, new List<long> { 7L, 1L, 1L, 1L, 1L, 1L }, -5L, new List<long> { 7L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L });
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, new List<long> { 3L, 7L, 5L, 6L, 1L, 9L }, 9L, new List<long> { 3L, 9L, 7L, 9L, 5L, 9L, 6L, 9L, 1L, 9L, 9L });
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, new List<long> { 2L, 3L, 4L }, 10001L, new List<long> { 2L, 10001L, 3L, 10001L, 4L });
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, new List<long> { -2L, 2L, 4L, 4L }, -8L, new List<long> { -2L, -8L, 2L, -8L, 4L, -8L, 4L });
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, new List<long> { 4L, 4L }, -4L, new List<long> { 4L, -4L, 4L });
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, new List<long> { 7L, 1L, 1L, 1L, 1L, 1L, 1L }, -3L, new List<long> { 7L, -3L, 1L, -3L, 1L, -3L, 1L, -3L, 1L, -3L, 1L, -3L, 1L });
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, new List<long> { 3L, 3L, 4L }, 5L, new List<long> { 3L, 5L, 3L, 5L, 4L });
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, new List<long> { 3L, 7L, 2L, 1L, 9L }, 1L, new List<long> { 3L, 1L, 7L, 1L, 2L, 1L, 1L, 1L, 9L });
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, new List<long> { 6L, 3L, 7L, 5L, 1L, 9L, 3L }, 7L, new List<long> { 6L, 7L, 3L, 7L, 7L, 7L, 5L, 7L, 1L, 7L, 9L, 7L, 3L });
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, new List<long> { 1L, 2L, 3L, 4L }, 9999L, new List<long> { 1L, 9999L, 2L, 9999L, 3L, 9999L, 4L });
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, new List<long> { 3L, 7L, 5L, 7L, 9L }, 9L, new List<long> { 3L, 9L, 7L, 9L, 5L, 9L, 7L, 9L, 9L });
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, new List<long> { 6L, 3L, 7L, 7L, 1L, 9L, 3L }, 7L, new List<long> { 6L, 7L, 3L, 7L, 7L, 7L, 7L, 7L, 1L, 7L, 9L, 7L, 3L });
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, new List<long>(), -5L, new List<long>());
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, new List<long> { 1L, 1L, 1L, 1L, 1L, 1L, 1L }, 10000L, new List<long> { 1L, 10000L, 1L, 10000L, 1L, 10000L, 1L, 10000L, 1L, 10000L, 1L, 10000L, 1L });
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, new List<long> { 3L, -4L, 6L, 5L, 1L, 9L }, 1L, new List<long> { 3L, 1L, -4L, 1L, 6L, 1L, 5L, 1L, 1L, 1L, 9L });
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, new List<long> { 7L, 3L, 6L, 8L, 4L, 2L, 1L }, 10L, new List<long> { 7L, 10L, 3L, 10L, 6L, 10L, 8L, 10L, 4L, 10L, 2L, 10L, 1L });
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, new List<long> { -2L, 7L, 2L, 1L, 9L }, 2L, new List<long> { -2L, 2L, 7L, 2L, 2L, 2L, 1L, 2L, 9L });
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, new List<long> { 5L, 15L, 63L, 2L, -2L, 5L, 9L, 100L, 5L, -9L }, 8L, new List<long> { 5L, 8L, 15L, 8L, 63L, 8L, 2L, 8L, -2L, 8L, 5L, 8L, 9L, 8L, 100L, 8L, 5L, 8L, -9L });
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, new List<long> { 1L, 2L, 4L, 4L }, 6L, new List<long> { 1L, 6L, 2L, 6L, 4L, 6L, 4L });
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, new List<long> { 3L, 4L }, -5L, new List<long> { 3L, -5L, 4L });
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, new List<long> { 3L, 6L, 5L, 1L, 9L, 6L, 1L }, 0L, new List<long> { 3L, 0L, 6L, 0L, 5L, 0L, 1L, 0L, 9L, 0L, 6L, 0L, 1L });
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, new List<long> { 7L, 1L, 1L, 1L, 1L, 1L, 7L }, -5L, new List<long> { 7L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 1L, -5L, 7L });
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, new List<long> { 1L, 1L, 1L, 1L, 1L, 1L }, -6L, new List<long> { 1L, -6L, 1L, -6L, 1L, -6L, 1L, -6L, 1L, -6L, 1L });
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, new List<long> { 7L, 1L, 1L, 1L, 1L, 1L, 1L }, -4L, new List<long> { 7L, -4L, 1L, -4L, 1L, -4L, 1L, -4L, 1L, -4L, 1L, -4L, 1L });
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, new List<long> { -2L, 7L, 2L, 1L, -1L }, 2L, new List<long> { -2L, 2L, 7L, 2L, 2L, 2L, 1L, 2L, -1L });
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, new List<long> { 3L, 6L, 5L, 1L, 9L, 6L, 1L }, 10001L, new List<long> { 3L, 10001L, 6L, 10001L, 5L, 10001L, 1L, 10001L, 9L, 10001L, 6L, 10001L, 1L });
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, new List<long> { -4L, -4L, 6L, 5L, 1L, 9L }, 1L, new List<long> { -4L, 1L, -4L, 1L, 6L, 1L, 5L, 1L, 1L, 1L, 9L });
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, new List<long> { -6L, 4L }, 4L, new List<long> { -6L, 4L, 4L });
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, new List<long> { -4L, -4L, 6L, 5L, 1L, 9L }, 2L, new List<long> { -4L, 2L, -4L, 2L, 6L, 2L, 5L, 2L, 1L, 2L, 9L });
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, new List<long> { 3L, 63L, 3L }, 10000L, new List<long> { 3L, 10000L, 63L, 10000L, 3L });
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, new List<long> { 3L, 63L, 3L, 3L }, 10000L, new List<long> { 3L, 10000L, 63L, 10000L, 3L, 10000L, 3L });
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, new List<long> { 4L }, 63L, new List<long> { 4L });
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, new List<long> { 3L, 6L, 5L, 1L, 9L, 1L }, 0L, new List<long> { 3L, 0L, 6L, 0L, 5L, 0L, 1L, 0L, 9L, 0L, 1L });
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, new List<long> { 4L, 1L, 2L, 3L, 2L }, 2L, new List<long> { 4L, 2L, 1L, 2L, 2L, 2L, 3L, 2L, 2L });
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, new List<long> { -2L, 2L, 4L, 4L }, -7L, new List<long> { -2L, -7L, 2L, -7L, 4L, -7L, 4L });
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, new List<long> { 7L, 3L, 6L, 8L, 4L, 2L, 2L }, 10L, new List<long> { 7L, 10L, 3L, 10L, 6L, 10L, 8L, 10L, 4L, 10L, 2L, 10L, 2L });
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, new List<long> { 5L, 15L, 63L, 2L, -2L, 5L, 9L, 100L, 5L, -9L, 100L }, 8L, new List<long> { 5L, 8L, 15L, 8L, 63L, 8L, 2L, 8L, -2L, 8L, 5L, 8L, 9L, 8L, 100L, 8L, 5L, 8L, -9L, 8L, 100L });
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, new List<long> { 15L, 63L, 2L, -2L, 5L, -93L, 100L, 5L, -9L }, 9L, new List<long> { 15L, 9L, 63L, 9L, 2L, 9L, -2L, 9L, 5L, 9L, -93L, 9L, 100L, 9L, 5L, 9L, -9L });
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, new List<long> { 7L, 1L, 1L, 1L, 1L, 2L }, -4L, new List<long> { 7L, -4L, 1L, -4L, 1L, -4L, 1L, -4L, 1L, -4L, 2L });
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, new List<long> { 4L, 4L, 4L }, -5L, new List<long> { 4L, -5L, 4L, -5L, 4L });
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, new List<long>(), 4L, new List<long>());
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, new List<long> { 4L }, 8L, new List<long> { 4L });
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, new List<long> { 9L, 3L }, 6L, new List<long> { 9L, 6L, 3L });
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, new List<long> { 5L, 5L }, 5L, new List<long> { 5L, 5L, 5L });
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, new List<long> { 1L, 1L, 2L, 2L, 3L, 3L }, 4L, new List<long> { 1L, 4L, 1L, 4L, 2L, 4L, 2L, 4L, 3L, 4L, 3L });
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, new List<long> { 2L, 3L, 3L, 2L }, 3L, new List<long> { 2L, 3L, 3L, 3L, 3L, 3L, 2L });
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, new List<long>(), 0L, new List<long>());
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, new List<long> { 5L }, 2L, new List<long> { 5L });
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, new List<long> { 2L, 3L, 4L }, 1L, new List<long> { 2L, 1L, 3L, 1L, 4L });
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, new List<long> { 5L, 6L, 7L, 8L }, 5L, new List<long> { 5L, 5L, 6L, 5L, 7L, 5L, 8L });
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, new List<long> { 1L, 2L, 4L, 4L }, 3L, new List<long> { 1L, 3L, 2L, 3L, 4L, 3L, 4L });
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, new List<long> { 1L, 2L, 3L, 4L, 1L }, 0L, new List<long> { 1L, 0L, 2L, 0L, 3L, 0L, 4L, 0L, 1L });
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, new List<long> { 1L, 2L, 4L, 4L }, 2L, new List<long> { 1L, 2L, 2L, 2L, 4L, 2L, 4L });
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, new List<long> { 7L, 3L, 6L, 8L, 4L, 2L, 1L, 3L }, -1L, new List<long> { 7L, -1L, 3L, -1L, 6L, -1L, 8L, -1L, 4L, -1L, 2L, -1L, 1L, -1L, 3L });
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, new List<long> { 4L, 1L, 1L, 2L, 3L }, 4L, new List<long> { 4L, 4L, 1L, 4L, 1L, 4L, 2L, 4L, 3L });
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, new List<long> { 3L, 6L, 2L, 5L, 1L }, 0L, new List<long> { 3L, 0L, 6L, 0L, 2L, 0L, 5L, 0L, 1L });
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, new List<long> { -1L, 1L, -2L, -3L }, -3L, new List<long> { -1L, -3L, 1L, -3L, -2L, -3L, -3L });
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, new List<long> { 1L, 2L, 3L }, 4L, new List<long> { 1L, 4L, 2L, 4L, 3L });
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, new List<long> { 4L, 1L, 2L, 3L, 3L }, 7L, new List<long> { 4L, 7L, 1L, 7L, 2L, 7L, 3L, 7L, 3L });
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, new List<long> { 10L, -2L, 5L, 10L, -5L, 2L, 10L }, -8L, new List<long> { 10L, -8L, -2L, -8L, 5L, -8L, 10L, -8L, -5L, -8L, 2L, -8L, 10L });
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, new List<long> { 1L, 1L, 1L, 1L, 1L }, 0L, new List<long> { 1L, 0L, 1L, 0L, 1L, 0L, 1L, 0L, 1L });
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, new List<long> { 4L, 4L }, 4L, new List<long> { 4L, 4L, 4L });
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, new List<long> { 4L, 1L, 2L, 3L }, 6L, new List<long> { 4L, 6L, 1L, 6L, 2L, 6L, 3L });
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, new List<long> { 1L, 1L, 4L, 4L }, -2L, new List<long> { 1L, -2L, 1L, -2L, 4L, -2L, 4L });
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, new List<long> { 4L, 1L, 2L, 3L, 3L, 4L }, 3L, new List<long> { 4L, 3L, 1L, 3L, 2L, 3L, 3L, 3L, 3L, 3L, 4L });
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, new List<long> { -1L, -2L, -3L }, 2L, new List<long> { -1L, 2L, -2L, 2L, -3L });
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, new List<long> { 4L, 1L, 2L, 3L, 3L, 4L }, 10000L, new List<long> { 4L, 10000L, 1L, 10000L, 2L, 10000L, 3L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, new List<long> { 3L, 1L, 2L, 3L, 4L }, 10000L, new List<long> { 3L, 10000L, 1L, 10000L, 2L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, new List<long> { 3L, 4L, 4L, 4L }, 3L, new List<long> { 3L, 3L, 4L, 3L, 4L, 3L, 4L });
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, new List<long> { -1L, -2L, -3L, -3L }, 2L, new List<long> { -1L, 2L, -2L, 2L, -3L, 2L, -3L });
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, new List<long> { 3L, 2L, 3L, 4L }, 10000L, new List<long> { 3L, 10000L, 2L, 10000L, 3L, 10000L, 4L });
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, new List<long> { -48L, 4L, 1L, 2L, 3L }, 3L, new List<long> { -48L, 3L, 4L, 3L, 1L, 3L, 2L, 3L, 3L });
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, new List<long> { 3L, -8L, 3L, 4L }, -48L, new List<long> { 3L, -48L, -8L, -48L, 3L, -48L, 4L });
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, new List<long> { 4L, 1L, 2L, 3L, 3L, -5L }, 10000L, new List<long> { 4L, 10000L, 1L, 10000L, 2L, 10000L, 3L, 10000L, 3L, 10000L, -5L });
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, new List<long> { -22L, 1L, 2L, 18L }, 5L, new List<long> { -22L, 5L, 1L, 5L, 2L, 5L, 18L });
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, new List<long> { 7L, 3L, 6L, 8L, 4L, 2L, 1L, 3L, 4L }, -1L, new List<long> { 7L, -1L, 3L, -1L, 6L, -1L, 8L, -1L, 4L, -1L, 2L, -1L, 1L, -1L, 3L, -1L, 4L });
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, new List<long> { 1L, 2L, 4L }, -1L, new List<long> { 1L, -1L, 2L, -1L, 4L });
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, new List<long> { 4L }, 9L, new List<long> { 4L });
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, new List<long> { 1L, 2L, 4L, 4L, 1L }, 2L, new List<long> { 1L, 2L, 2L, 2L, 4L, 2L, 4L, 2L, 1L });
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, new List<long> { 1L, 2L, 4L }, 0L, new List<long> { 1L, 0L, 2L, 0L, 4L });
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, new List<long> { 4L, 4L, 4L }, 4L, new List<long> { 4L, 4L, 4L, 4L, 4L });
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, new List<long> { 1L, 2L }, 0L, new List<long> { 1L, 0L, 2L });
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, new List<long> { 1L, 1L, 2L, 3L }, 0L, new List<long> { 1L, 0L, 1L, 0L, 2L, 0L, 3L });
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, new List<long> { 3L, -8L, 4L, 4L }, -48L, new List<long> { 3L, -48L, -8L, -48L, 4L, -48L, 4L });
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, new List<long> { 2L, 3L, 4L }, 4L, new List<long> { 2L, 4L, 3L, 4L, 4L });
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, new List<long> { 3L, 2L, 3L, 4L, 3L }, 19L, new List<long> { 3L, 19L, 2L, 19L, 3L, 19L, 4L, 19L, 3L });
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, new List<long> { 10L, -2L, 5L, 10L, -5L, 2L, 10L }, -9L, new List<long> { 10L, -9L, -2L, -9L, 5L, -9L, 10L, -9L, -5L, -9L, 2L, -9L, 10L });
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, new List<long> { -1L, 1L, -2L, -2L, -3L }, 10000L, new List<long> { -1L, 10000L, 1L, 10000L, -2L, 10000L, -2L, 10000L, -3L });
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, new List<long> { -22L, 1L, 2L, 18L, 1L }, 5L, new List<long> { -22L, 5L, 1L, 5L, 2L, 5L, 18L, 5L, 1L });
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, new List<long> { 3L, -8L, 3L, 4L, -8L }, -48L, new List<long> { 3L, -48L, -8L, -48L, 3L, -48L, 4L, -48L, -8L });
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, new List<long> { -22L, 1L, 2L, -52L }, 5L, new List<long> { -22L, 5L, 1L, 5L, 2L, 5L, -52L });
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, new List<long> { 1L, 2L, 4L, 4L }, 0L, new List<long> { 1L, 0L, 2L, 0L, 4L, 0L, 4L });
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, new List<long> { 1L, 2L, -9L, 4L, 4L }, 0L, new List<long> { 1L, 0L, 2L, 0L, -9L, 0L, 4L, 0L, 4L });
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, new List<long> { 1L, 1L, 1L, 2L, 1L }, 0L, new List<long> { 1L, 0L, 1L, 0L, 1L, 0L, 2L, 0L, 1L });
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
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
