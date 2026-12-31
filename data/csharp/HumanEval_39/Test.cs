public static class Test
{
    static void Check(int c, long n, long expected)
    {
        long result = Solution.PrimeFib(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, 1L, 2L);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, 2L, 3L);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, 3L, 5L);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, 4L, 13L);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, 5L, 89L);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, 6L, 233L);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, 7L, 1597L);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, 8L, 28657L);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, 9L, 514229L);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, 10L, 433494437L);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, 11L, 2971215073L);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, 12L, 99194853094755497L);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Console.WriteLine("OK");
    }
}
