public static class Test
{
        static string Show(List<long> values)
        {
            return values is null ? "null" : "[" + string.Join(", ", values) + "]";
        }

        public static void Check(int c, string parenString, List<long> expected)
        {
            List<long> result = Solution.ParseNestedParens(parenString);
            if (result is null || !result.SequenceEqual(expected))
            {
                throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, "(()()) ((())) () ((())()())", new List<long> { 2L, 3L, 1L, 3L });
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, "() (()) ((())) (((())))", new List<long> { 1L, 2L, 3L, 4L });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, "(()(())((())))", new List<long> { 4L });
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, "", new List<long>());
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, "((()))", new List<long> { 3L });
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, "(())(()())", new List<long> { 2L });
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, "(())(()(()))((()()))", new List<long> { 3L });
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, "(()()(((())))(()(())))()", new List<long> { 5L });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, "()((()))", new List<long> { 3L });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, "(())", new List<long> { 2L });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, "()()()", new List<long> { 1L });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, "()(())", new List<long> { 2L });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, "(((())(()(()))((()()))))(()(()))((()()))", new List<long> { 5L });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", new List<long> { 8L });
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, "((()(())(()(()))((()()))))", new List<long> { 5L });
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", new List<long> { 7L });
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, "((()()(((())))(()(())))())((()()))", new List<long> { 6L });
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", new List<long> { 9L });
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", new List<long> { 7L });
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, "((()(())((()(()))((()())))))", new List<long> { 6L });
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", new List<long> { 11L });
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", new List<long> { 10L });
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, "()()()()()()", new List<long> { 1L });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, "((((((()))(()()((()))))(()))))", new List<long> { 8L });
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, "(((())))", new List<long> { 4L });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, "((()())()())", new List<long> { 3L });
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, "()()()()()", new List<long> { 1L });
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, "((((())()))()(()))(())", new List<long> { 5L });
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, "((())()()()((((())(())))))", new List<long> { 6L });
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", new List<long> { 10L });
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, "((((())())))(())(())", new List<long> { 5L });
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, "()(((())))", new List<long> { 4L });
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, "(((((((())))))))", new List<long> { 8L });
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, "(((((()(((()))))(()))()()())(())))()(())(())", new List<long> { 9L });
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, "((())())()()", new List<long> { 3L });
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, "((())()()((((())(())))))", new List<long> { 6L });
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, "(()(())()())", new List<long> { 3L });
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, "((((())(())))()()())((()))(())", new List<long> { 5L });
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, "((()))()()()", new List<long> { 3L });
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, "((((())())))(())", new List<long> { 5L });
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, "(((((((((((((((())))))))))))))))", new List<long> { 16L });
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, "((((((((((((())()()()))()))))(()))(())))))", new List<long> { 13L });
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, "(((((((())((((())(())))))))())))()", new List<long> { 11L });
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, "((((())((())))()(())))", new List<long> { 6L });
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, "((((((((((()))))))((()))()))))", new List<long> { 11L });
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, "(()(())())", new List<long> { 3L });
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, "()", new List<long> { 1L });
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", new List<long> { 22L });
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, "((((((((()(()))))))(((()))()))))", new List<long> { 10L });
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, "((((((((((((((()))))))((()))()))))))))", new List<long> { 15L });
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", new List<long> { 17L });
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", new List<long> { 19L });
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, "((((())((()))())(())))", new List<long> { 6L });
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, "((())()())", new List<long> { 3L });
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, "()()()()()((((((((((()))))))((()))()))))()", new List<long> { 11L });
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, "((((((((((())))))((()))))(()))))", new List<long> { 11L });
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", new List<long> { 22L });
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", new List<long> { 12L });
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", new List<long> { 12L });
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, "((((((()))(()()((())))))))", new List<long> { 8L });
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, "(((((((()))))(()))))", new List<long> { 8L });
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, "()()()()", new List<long> { 1L });
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", new List<long> { 14L });
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", new List<long> { 14L });
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", new List<long> { 16L });
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, "((((((((()(())))()))(((())))()))))", new List<long> { 10L });
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, "((((((((((()))))))((()))())))((())()()))", new List<long> { 11L });
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", new List<long> { 18L });
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", new List<long> { 20L });
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Console.WriteLine("OK");
    }
}
