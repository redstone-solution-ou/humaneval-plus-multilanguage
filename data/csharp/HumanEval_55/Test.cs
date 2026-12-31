public static class Test
{
    static void Check(int c, long n, long expected)
    {
        long result = Solution.Fib(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, 10L, 55L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, 1L, 1L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, 8L, 21L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, 11L, 89L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, 12L, 144L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, 0L, 0L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, 0L, 0L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, 1L, 1L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, 16L, 987L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, 2L, 1L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, 17L, 1597L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, 15L, 610L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, 14L, 377L);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, 63L, 6557470319842L);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, 64L, 10610209857723L);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(15, 13L, 233L);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Check(16, 3L, 2L);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, 71L, 308061521170129L);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(18, 72L, 498454011879264L);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Check(19, 70L, 190392490709135L);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Check(20, 35L, 9227465L);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Check(21, 62L, 4052739537881L);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Check(22, 69L, 117669030460994L);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(23, 36L, 14930352L);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Check(24, 34L, 5702887L);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(25, 61L, 2504730781961L);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Check(26, 67L, 44945570212853L);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Check(27, 4L, 3L);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, 5L, 5L);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(29, 66L, 27777890035288L);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Check(30, 65L, 17167680177565L);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Check(31, 74L, 1304969544928657L);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Check(32, 73L, 806515533049393L);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, 75L, 2111485077978050L);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(34, 44L, 701408733L);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Check(35, 28L, 317811L);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Check(36, 18L, 2584L);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Check(37, 6L, 8L);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(38, 45L, 1134903170L);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Check(39, 68L, 72723460248141L);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Check(40, 29L, 514229L);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Check(41, 7L, 13L);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Check(42, 27L, 196418L);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Check(43, 86L, 420196140727489673L);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(44, 60L, 1548008755920L);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Console.WriteLine("OK");
    }
}
