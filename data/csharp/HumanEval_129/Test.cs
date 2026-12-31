public static class Test
{
        public static void Check(int c, long[][] grid, long k, long[] expected)
        {
            long[] result = Solution.MinPath(grid, k);
            if (result is null || !result.SequenceEqual(expected))
            {
                throw new Exception($"case {c}: got {Format(result)}, expected {Format(expected)}");
            }
        }

        private static string Format(long[] values)
        {
            return values is null ? "null" : "[" + string.Join(", ", values) + "]";
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 3L, new long[] { 1L, 2L, 1L });
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, new long[][] { new long[] { 5L, 9L, 3L }, new long[] { 4L, 1L, 6L }, new long[] { 7L, 8L, 2L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, new long[][] { new long[] { 1L, 2L, 3L, 4L }, new long[] { 5L, 6L, 7L, 8L }, new long[] { 9L, 10L, 11L, 12L }, new long[] { 13L, 14L, 15L, 16L } }, 4L, new long[] { 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, new long[][] { new long[] { 6L, 4L, 13L, 10L }, new long[] { 5L, 7L, 12L, 1L }, new long[] { 3L, 16L, 11L, 15L }, new long[] { 8L, 14L, 9L, 2L } }, 7L, new long[] { 1L, 10L, 1L, 10L, 1L, 10L, 1L });
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, new long[][] { new long[] { 8L, 14L, 9L, 2L }, new long[] { 6L, 4L, 13L, 15L }, new long[] { 5L, 7L, 1L, 12L }, new long[] { 3L, 10L, 11L, 16L } }, 5L, new long[] { 1L, 7L, 1L, 7L, 1L });
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, new long[][] { new long[] { 11L, 8L, 7L, 2L }, new long[] { 5L, 16L, 14L, 4L }, new long[] { 9L, 3L, 15L, 6L }, new long[] { 12L, 13L, 10L, 1L } }, 9L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, new long[][] { new long[] { 12L, 13L, 10L, 1L }, new long[] { 9L, 3L, 15L, 6L }, new long[] { 5L, 16L, 14L, 4L }, new long[] { 11L, 8L, 7L, 2L } }, 12L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 8L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, new long[][] { new long[] { 6L, 1L, 5L }, new long[] { 3L, 8L, 9L }, new long[] { 2L, 7L, 4L } }, 8L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 10L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 9L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, new long[][] { new long[] { 9L, 8L, 7L }, new long[] { 6L, 5L, 4L }, new long[] { 3L, 2L, 1L } }, 3L, new long[] { 1L, 2L, 1L });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 5L, new long[] { 1L, 7L, 1L, 7L, 1L });
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, new long[][] { new long[] { 5L, 4L, 7L }, new long[] { 2L, 1L, 8L }, new long[] { 3L, 6L, 9L } }, 4L, new long[] { 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 5L, new long[] { 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, new long[][] { new long[] { 1L, 5L, 3L }, new long[] { 4L, 2L, 6L }, new long[] { 7L, 8L, 9L } }, 4L, new long[] { 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 6L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 15L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, new long[][] { new long[] { 1L, 5L, 3L }, new long[] { 4L, 2L, 6L }, new long[] { 7L, 8L, 9L } }, 2L, new long[] { 1L, 4L });
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 13L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L });
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 6L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 4L, new long[] { 1L, 7L, 1L, 7L });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 5L, new long[] { 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 7L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 18L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L });
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 9L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 10L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, new long[][] { new long[] { 1L, 5L, 3L }, new long[] { 4L, 2L, 6L }, new long[] { 7L, 8L, 9L } }, 3L, new long[] { 1L, 4L, 1L });
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, new long[][] { new long[] { 5L, 4L, 7L }, new long[] { 2L, 1L, 8L }, new long[] { 3L, 6L, 9L } }, 12L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 20L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 19L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 20L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 17L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L });
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 17L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 3L, new long[] { 1L, 7L, 1L });
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 6L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L });
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 13L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 14L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 2L, new long[] { 1L, 7L });
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, new long[][] { new long[] { 1L, 4L, 7L }, new long[] { 2L, 5L, 8L }, new long[] { 3L, 6L, 9L } }, 21L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 12L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L });
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, new long[][] { new long[] { 5L, 4L, 7L }, new long[] { 2L, 1L, 8L }, new long[] { 3L, 6L, 9L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, new long[][] { new long[] { 2L, 3L, 4L }, new long[] { 5L, 6L, 7L }, new long[] { 8L, 9L, 1L } }, 15L, new long[] { 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L, 7L, 1L });
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 16L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 16L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 5L, new long[] { 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 10L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 20L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 10L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 2L, new long[] { 1L, 2L });
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 9L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 3L, new long[] { 1L, 2L, 1L });
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 8L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 11L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 24L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 11L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 6L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 4L, new long[] { 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 10L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 9L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 15L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 18L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 14L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 5L, new long[] { 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 23L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 6L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 8L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 9L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 15L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 18L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 9L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 4L, new long[] { 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 21L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 17L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 25L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 16L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 7L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 19L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 3L, new long[] { 1L, 3L, 1L });
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 21L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 5L, new long[] { 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 9L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 14L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 7L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 11L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 2L, new long[] { 1L, 2L });
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 22L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 25L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 7L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 17L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 12L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 20L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 17L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 2L, new long[] { 1L, 5L });
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 13L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 16L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 24L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 19L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 13L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 13L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 24L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 9L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 22L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 12L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 16L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 19L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 10L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 4L, new long[] { 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 3L, new long[] { 1L, 5L, 1L });
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 22L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 22L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 24L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 23L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 23L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 22L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 19L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 5L, new long[] { 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 10L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 12L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 8L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 25L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 18L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 23L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 11L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 2L, new long[] { 1L, 6L });
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 12L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 7L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 11L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 18L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 8L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 18L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 21L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 21L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 24L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 2L, new long[] { 1L, 2L });
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 2L, new long[] { 1L, 4L });
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 12L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 8L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 21L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, new long[][] { new long[] { 1L, 2L, 3L }, new long[] { 4L, 5L, 6L }, new long[] { 7L, 8L, 9L } }, 16L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 19L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L });
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 4L, new long[] { 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 16L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 7L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 4L, new long[] { 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 19L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 17L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 6L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 18L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 6L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 23L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 14L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 18L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 9L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 7L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 23L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 8L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 17L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 22L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 20L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 15L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 14L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 14L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 8L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 11L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 3L, new long[] { 1L, 2L, 1L });
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 2L, new long[] { 1L, 3L });
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 6L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L });
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Test.Check(176, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 15L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L });
            System.Console.WriteLine("ok 176 HEP_OK_TOKEN");
            Test.Check(177, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 22L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 177 HEP_OK_TOKEN");
            Test.Check(178, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 12L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 178 HEP_OK_TOKEN");
            Test.Check(179, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 14L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Test.Check(180, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 9L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Test.Check(181, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 21L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 181 HEP_OK_TOKEN");
            Test.Check(182, new long[][] { new long[] { 1L, 2L }, new long[] { 3L, 4L } }, 20L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 182 HEP_OK_TOKEN");
            Test.Check(183, new long[][] { new long[] { 10L, 7L, 14L, 1L }, new long[] { 15L, 9L, 8L, 5L }, new long[] { 12L, 6L, 2L, 16L }, new long[] { 13L, 11L, 3L, 4L } }, 20L, new long[] { 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L, 1L, 5L });
            System.Console.WriteLine("ok 183 HEP_OK_TOKEN");
            Test.Check(184, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 11L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 184 HEP_OK_TOKEN");
            Test.Check(185, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 4L, new long[] { 1L, 2L, 1L, 2L });
            System.Console.WriteLine("ok 185 HEP_OK_TOKEN");
            Test.Check(186, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 11L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 186 HEP_OK_TOKEN");
            Test.Check(187, new long[][] { new long[] { 1L, 5L, 9L, 13L }, new long[] { 2L, 6L, 10L, 14L }, new long[] { 3L, 7L, 11L, 15L }, new long[] { 4L, 8L, 12L, 16L } }, 13L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 187 HEP_OK_TOKEN");
            Test.Check(188, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 23L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L });
            System.Console.WriteLine("ok 188 HEP_OK_TOKEN");
            Test.Check(189, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 4L, new long[] { 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 189 HEP_OK_TOKEN");
            Test.Check(190, new long[][] { new long[] { 1L, 6L, 13L, 14L }, new long[] { 9L, 8L, 7L, 16L }, new long[] { 12L, 10L, 2L, 11L }, new long[] { 5L, 4L, 3L, 15L } }, 25L, new long[] { 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L, 6L, 1L });
            System.Console.WriteLine("ok 190 HEP_OK_TOKEN");
            Test.Check(191, new long[][] { new long[] { 1L, 3L, 5L, 7L }, new long[] { 9L, 11L, 13L, 15L }, new long[] { 2L, 4L, 6L, 8L }, new long[] { 10L, 12L, 14L, 16L } }, 20L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 191 HEP_OK_TOKEN");
            Test.Check(192, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 20L, new long[] { 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L, 1L, 4L });
            System.Console.WriteLine("ok 192 HEP_OK_TOKEN");
            Test.Check(193, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 1L, new long[] { 1L });
            System.Console.WriteLine("ok 193 HEP_OK_TOKEN");
            Test.Check(194, new long[][] { new long[] { 2L, 7L, 4L }, new long[] { 3L, 1L, 5L }, new long[] { 6L, 8L, 9L } }, 14L, new long[] { 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 194 HEP_OK_TOKEN");
            Test.Check(195, new long[][] { new long[] { 10L, 5L, 20L, 14L, 16L }, new long[] { 7L, 11L, 12L, 17L, 9L }, new long[] { 13L, 19L, 1L, 15L, 8L }, new long[] { 3L, 18L, 4L, 6L, 2L }, new long[] { 22L, 21L, 23L, 24L, 25L } }, 3L, new long[] { 1L, 4L, 1L });
            System.Console.WriteLine("ok 195 HEP_OK_TOKEN");
            Test.Check(196, new long[][] { new long[] { 1L, 2L, 3L, 4L, 5L }, new long[] { 6L, 7L, 8L, 9L, 10L }, new long[] { 11L, 12L, 13L, 14L, 15L }, new long[] { 16L, 17L, 18L, 19L, 20L }, new long[] { 21L, 22L, 23L, 24L, 25L } }, 17L, new long[] { 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L, 2L, 1L });
            System.Console.WriteLine("ok 196 HEP_OK_TOKEN");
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
