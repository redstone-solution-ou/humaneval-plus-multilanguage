public static class Test
{
        static string Show(List<string> items)
        {
            return items is null
                ? "null"
                : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
        }

        public static void Check(int c, string parenString, List<string> expected)
        {
            List<string> result = Solution.SeparateParenGroups(parenString);
            if (result is null || !result.SequenceEqual(expected))
            {
                throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, "(()()) ((())) () ((())()())", new List<string> { "(()())", "((()))", "()", "((())()())" });
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, "() (()) ((())) (((())))", new List<string> { "()", "(())", "((()))", "(((())))" });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, "(()(())((())))", new List<string> { "(()(())((())))" });
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, "( ) (( )) (( )( ))", new List<string> { "()", "(())", "(()())" });
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, "()", new List<string> { "()" });
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, "(())", new List<string> { "(())" });
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, "((()))()", new List<string> { "((()))", "()" });
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, "()()()", new List<string> { "()", "()", "()" });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, "()(()())()", new List<string> { "()", "(()())", "()" });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, "(((()()((())))))", new List<string> { "(((()()((())))))" });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, "((()()))(())", new List<string> { "((()()))", "(())" });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, "()(()()((())))", new List<string> { "()", "(()()((())))" });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, "()()()(((()())))()(())", new List<string> { "()", "()", "()", "(((()())))", "()", "(())" });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, "(((())))()((()()))", new List<string> { "(((())))", "()", "((()()))" });
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, "(((())))()(((())))()((()()))((()()))", new List<string> { "(((())))", "()", "(((())))", "()", "((()()))", "((()()))" });
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, "((((((())))()(((())))()((()()))((()())))()))(())", new List<string> { "((((((())))()(((())))()((()()))((()())))()))", "(())" });
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, "()(()())()(()()((())))()", new List<string> { "()", "(()())", "()", "(()()((())))", "()" });
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, "()(()()((()))(((()()((()))))))", new List<string> { "()", "(()()((()))(((()()((()))))))" });
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, "()()((((()()((()))))))", new List<string> { "()", "()", "((((()()((()))))))" });
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, "()()((((()()((()))))()()()))", new List<string> { "()", "()", "((((()()((()))))()()()))" });
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, "()()()(((()())))()((()))", new List<string> { "()", "()", "()", "(((()())))", "()", "((()))" });
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, "((()()((((((())))()(((())))()((()()))((()())))()))(())))(())", new List<string> { "((()()((((((())))()(((())))()((()()))((()())))()))(())))", "(())" });
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, "()()()(()()()(((()())))()((()))((()())))()(())", new List<string> { "()", "()", "()", "(()()()(((()())))()((()))((()())))", "()", "(())" });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, "()()(()())()(()())()", new List<string> { "()", "()", "(()())", "()", "(()())", "()" });
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, "(((()))())()((()()))", new List<string> { "(((()))())", "()", "((()()))" });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, "()()(()())()(()()((()))())()", new List<string> { "()", "()", "(()())", "()", "(()()((()))())", "()" });
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, "()()((((()()((()))))))()(()())()(()()((())))()", new List<string> { "()", "()", "((((()()((()))))))", "()", "(()())", "()", "(()()((())))", "()" });
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, "()()(((((()()((()))))))()(()())()(()))()", new List<string> { "()", "()", "(((((()()((()))))))()(()())()(()))", "()" });
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, "((() ((()()((((((  )))))))()()))) (()(()))()(()())", new List<string> { "((()((()()(((((()))))))()())))", "(()(()))", "()", "(()())" });
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, "((( ) ((( )) () (( ))))) (((( )))) (( ))", new List<string> { "((()((())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, "(()) (()) ((() ((())))()) ((())(()))()", new List<string> { "(())", "(())", "((()((())))())", "((())(()))", "()" });
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, "((()) ()) ()(()) (()(())())", new List<string> { "((())())", "()", "(())", "(()(())())" });
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, "((()) (())() (())(()))()(((())))((()()))((()))", new List<string> { "((())(())()(())(()))", "()", "(((())))", "((()()))", "((()))" });
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))", new List<string> { "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))" });
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))()()()()()", new List<string> { "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "()", "()", "()", "()", "()" });
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()", new List<string> { "()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()" });
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, "() ( ) (( )) ((( )))()(()()()) ((()())())() (()()()()()())", new List<string> { "()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())" });
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, "((( ) (((()) (()) ((() ((())))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", new List<string> { "((()(((())(())((()((())))())((())(()))()())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, "(()()()()()())", new List<string> { "(()()()()()())" });
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, "(()) (()) ", new List<string> { "(())", "(())" });
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, "((( ) (((())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", new List<string> { "((()(((()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, "(()) ((((() ((()()((((((  )))))))()()))) (()(()))()(()()))) ", new List<string> { "(())", "((((()((()()(((((()))))))()())))(()(()))()(()())))" });
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, "((( ) (((()(())())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", new List<string> { "((()(((()(())()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, "()(())", new List<string> { "()", "(())" });
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, "(())()", new List<string> { "(())", "()" });
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, "(()(()))", new List<string> { "(()(()))" });
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, "((( ) (((()(())()) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) (())(()))()((((()))((())))((()()))((())))() (( ))))) (((( )))) (( ))", new List<string> { "((()(((()(())())(())((()((())((((((()((()((()())))))))))))())((())(()))()())(())(()))()((((()))((())))((()()))((())))()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, "(())(())", new List<string> { "(())", "(())" });
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, " (()) (()) ((() ((())))()) ((())(()))()", new List<string> { "(())", "(())", "((()((())))())", "((())(()))", "()" });
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, "((())(()))()", new List<string> { "((())(()))", "()" });
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, "()((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))", new List<string> { "()", "((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))" });
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, "(()(())())", new List<string> { "(()(())())" });
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, "", new List<string>());
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, "((( ) )(((())) (()(())(( ))))) (((( )))) (( ))", new List<string> { "((())(((()))(()(())(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, "((()) ()) ()(( )) (()(())())", new List<string> { "((())())", "()", "(())", "(()(())())" });
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, "(()()()())", new List<string> { "(()()()())" });
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, "()(()())()(())", new List<string> { "()", "(()())", "()", "(())" });
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, "()()()()()()((()))()()()((()))()()(())", new List<string> { "()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "(())" });
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, "(()(()))()(()())", new List<string> { "(()(()))", "()", "(()())" });
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, "((()())())()", new List<string> { "((()())())", "()" });
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, "((( ) (((()) (()) ((() ((()))))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( ))", new List<string> { "((()(((())(())((()((()))))())(()()()()()())((())(()))()())()((()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, "((( )) ()) ()(()) (()(())())", new List<string> { "((())())", "()", "(())", "(()(())())" });
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, "((((((()) ((() ((() ())))))))))", new List<string> { "((((((())((()((()())))))))))" });
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, "(((()) ()) ())", new List<string> { "(((())())())" });
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, "(())((()(((())))((()()))(((((()) (())() (())(())((())((( ) (((()) (()) ((() ((())))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( )))))()))((())))))", new List<string> { "(())", "((()(((())))((()()))(((((())(())()(())(())((())((()(((())(())((()((())))())(()()()()()())((())(()))()())()((()))))(((())))(()))))()))((())))))" });
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, "( ) (( )) (( )( ))       ()()()", new List<string> { "()", "(())", "(()())", "()", "()", "()" });
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, "(())(()())()((((((()))))))", new List<string> { "(())", "(()())", "()", "((((((()))))))" });
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, "( )", new List<string> { "()" });
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, "((()))", new List<string> { "((()))" });
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, "((( ) ((( )) () (( )))))  (((( )))) (( ))", new List<string> { "((()((())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, "((( ) ((( )((( ) ((( )) () (( ))))) (((( )))) (( ))) () (( ))))) (((( )))) (( ))", new List<string> { "((()((()((()((())()(()))))(((())))(()))()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, "() ( ) (( )) ((( )))()(()()()) ((()())())()(()()()()()())", new List<string> { "()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())" });
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())()(())))(((())))(((())))()()()()()", new List<string> { "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())()(())))", "(((())))", "(((())))", "()", "()", "()", "()", "()" });
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, "((()())())()(()()()()()())", new List<string> { "((()())())", "()", "(()()()()()())" });
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, "((()))(()()())", new List<string> { "((()))", "(()()())" });
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, "((( ))) (( ))", new List<string> { "((()))", "(())" });
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, "(((())))", new List<string> { "(((())))" });
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, "((() ((()()))))()(()()())()(()())", new List<string> { "((()((()()))))", "()", "(()()())", "()", "(()())" });
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, "(((((((() (((()()))))))))))", new List<string> { "(((((((()(((()()))))))))))" });
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, "((()))()(())", new List<string> { "((()))", "()", "(())" });
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()", new List<string> { "()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()" });
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, "(()())()", new List<string> { "(()())", "()" });
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, "((())(()(()(()))()(()())()()((()))()()()((()))()))()", new List<string> { "((())(()(()(()))()(()())()()((()))()()()((()))()))", "()" });
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, "((( ) ((( )) () (( ))))) (((( )) )) (( ))", new List<string> { "((()((())()(()))))", "(((())))", "(())" });
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, "((()())())()(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())", new List<string> { "((()())())", "()", "(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())" });
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, "(((()())))", new List<string> { "(((()())))" });
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, "(())()()()((()))()()()", new List<string> { "(())", "()", "()", "()", "((()))", "()", "()", "()" });
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Console.WriteLine("OK");
    }
}
