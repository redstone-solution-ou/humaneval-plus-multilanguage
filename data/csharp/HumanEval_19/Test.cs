public static class Test
{
        static void Check(int c, string numbers, string expected)
        {
            string result = Solution.SortNumbers(numbers);
            if (!string.Equals(result, expected, StringComparison.Ordinal))
            {
                string shown = result is null ? "null" : $"\"{result}\"";
                throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, "", "");
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, "three", "three");
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, "three five nine", "three five nine");
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, "five zero four seven nine eight", "zero four five seven eight nine");
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, "six five four three two one zero", "zero one two three four five six");
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, "four eight two", "two four eight");
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, "nine", "nine");
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, "one six two four nine", "one two four six nine");
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, "two seven eight zero five", "zero two five seven eight");
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, "nine zero", "zero nine");
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, "seven three one", "one three seven");
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, "two two three three four five six", "two two three three four five six");
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, "zero five four one seven eight two six", "zero one two four five six seven eight");
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, "nine eight seven six five four three two one zero", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, "two zero nine four five six", "zero two four five six nine");
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(15, "nine eight seven six five four one zero", "zero one four five six seven eight nine");
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Check(16, "two zero nine", "zero two nine");
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, "four eight", "four eight");
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(18, "zero five four one seven", "zero one four five seven");
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Check(19, "six", "six");
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Check(20, "two two four five six", "two two four five six");
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Check(21, "zero five four one", "zero one four five");
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Check(22, "zero five seven", "zero five seven");
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(23, "four two", "two four");
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Check(24, "four", "four");
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(25, "two six", "two six");
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Check(26, "two two five six", "two two five six");
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Check(27, "seven", "seven");
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, "zero five four zero five four one seven eight two six", "zero zero one two four four five five six seven eight");
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(29, "zero five one seven eight two six", "zero one two five six seven eight");
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Check(30, "four four eight two", "two four four eight");
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Check(31, "seven three", "three seven");
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Check(32, "nine eight seven five four three two one zero", "zero one two three four five seven eight nine");
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, "two four five six", "two four five six");
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(34, "zero four one", "zero one four");
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Check(35, "zero seven eight two six", "zero two six seven eight");
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Check(36, "zero five eight two six", "zero two five six eight");
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Check(37, "zero", "zero");
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(38, "one six", "one six");
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Check(39, "nine six", "six nine");
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Check(40, "two seven eight five", "two five seven eight");
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Check(41, "two", "two");
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Check(42, "two three three four five six", "two three three four five six");
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Check(43, "zero five four seven", "zero four five seven");
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(44, "nine eight seven one zero", "zero one seven eight nine");
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Check(45, "four five six", "four five six");
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Check(46, "two nine", "two nine");
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Check(47, "two two three", "two two three");
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Check(48, "nine eight seven six five two one zero", "zero one two five six seven eight nine");
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Check(49, "zero five six", "zero five six");
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Check(50, "zero five", "zero five");
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Check(51, "zero five two six", "zero two five six");
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Check(52, "zero five four zero four one seven eight two six", "zero zero one two four four five six seven eight");
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Check(53, "four eight two two three", "two two three four eight");
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Check(54, "five four one seven eight two six", "one two four five six seven eight");
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Check(55, "nine seven six five two one zero", "zero one two five six seven nine");
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Check(56, "nine eight seven six zero", "zero six seven eight nine");
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Check(57, "two nine seven six five two one zero", "zero one two two five six seven nine");
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Check(58, "two four six", "two four six");
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Check(59, "nine one zero", "zero one nine");
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Check(60, "four six", "four six");
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Check(61, "zero five four", "zero four five");
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Check(62, "zero two six", "zero two six");
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Check(63, "zero five one", "zero one five");
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Check(64, "nine six five two one zero", "zero one two five six nine");
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Check(65, "two nine eight seven six five four one zero", "zero one two four five six seven eight nine");
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Check(66, "zero four one seven", "zero one four seven");
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Check(67, "two zero nine four zero four one", "zero zero one two four four nine");
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Check(68, "one zero five six", "zero one five six");
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Check(69, "nine seven six five two zero", "zero two five six seven nine");
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Check(70, "two nine eight seven six five four one zero one zero", "zero zero one one two four five six seven eight nine");
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Check(71, "two nine seven six five two one zero five two six", "zero one two two two five five six six seven nine");
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Check(72, "one", "one");
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Check(73, "nine eight seven five four three two one", "one two three four five seven eight nine");
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Check(74, "two seven", "two seven");
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Check(75, "nine eight seven six", "six seven eight nine");
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Check(76, "zero five one seven six", "zero one five six seven");
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Check(77, "nine one zero five four one seven eight two six", "zero one one two four five six seven eight nine");
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Check(78, "zero two", "zero two");
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Check(79, "two four zero four one", "zero one two four four");
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Check(80, "zero five four zero five four one seven", "zero zero one four four five five seven");
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Check(81, "two two four five", "two two four five");
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Check(82, "zero one seven eight two six", "zero one two six seven eight");
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Check(83, "nine two six", "two six nine");
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Check(84, "nine one zero five four one six", "zero one one four five six nine");
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Check(85, "two two seven eight zero five four five six", "zero two two four five five six seven eight");
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Check(86, "two four zero four", "zero two four four");
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Check(87, "two zero six", "zero two six");
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Check(88, "two three", "two three");
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Check(89, "two nine seven six five two one zero four five six", "zero one two two four five five six six seven nine");
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Check(90, "nine six five two three three four five six one zero", "zero one two three three four five five six six nine");
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Check(91, "nine eight one zero", "zero one eight nine");
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Check(92, "two four", "two four");
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Check(93, "four two nine eight seven six five four one zero", "zero one two four four five six seven eight nine");
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Check(94, "two two", "two two");
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Check(95, "nine seven six five two one", "one two five six seven nine");
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Check(96, "one six two nine", "one two six nine");
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Check(97, "zero five four one seven eight six", "zero one four five six seven eight");
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Check(98, "nine seven four six", "four six seven nine");
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Check(99, "five six", "five six");
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Check(100, "two zero nine four one", "zero one two four nine");
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Check(101, "zero five four one eight two six", "zero one two four five six eight");
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Check(102, "nine one zero five four one", "zero one one four five nine");
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Check(103, "one two three four five six seven eight nine", "one two three four five six seven eight nine");
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Check(104, "nine eight seven six five four three two one", "one two three four five six seven eight nine");
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Check(105, "five seven eight six nine four zero two one three", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Check(106, "four six nine eight seven one five zero two three", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Check(107, "seven one zero five two four eight six nine three", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Check(108, "zero one two three four five six seven eight nine", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Check(109, "two four six eight zero one three five seven nine", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Check(110, "nine seven five three one eight six four two zero", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Check(111, "one zero three four two six five seven eight nine", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Check(112, "seven five zero four nine eight two six one three", "zero one two three four five six seven eight nine");
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Check(113, "five", "five");
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Check(114, "eight", "eight");
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Check(115, "four six nine eight five zero two three", "zero two three four five six eight nine");
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Check(116, "one two three three", "one two three three");
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Check(117, "two nine eight seven six five four three two one seven nine", "one two two three four five six seven seven eight nine nine");
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Check(118, "zero one two five six seven eight nine", "zero one two five six seven eight nine");
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Check(119, "five four six nine eight seven one five zero two three two one three", "zero one one two two three three four five five six seven eight nine");
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Check(120, "nine eight seven six five four two one", "one two four five six seven eight nine");
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Check(121, "one two one four", "one one two four");
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Check(122, "one one one one one", "one one one one one");
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Check(123, "one two", "one two");
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Check(124, "four four two six nine two zero", "zero two two four four six nine");
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Check(125, "nine eight seven six five two three two one", "one two two three five six seven eight nine");
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Check(126, "nine eight seven two one", "one two seven eight nine");
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Check(127, "one zero three nine", "zero one three nine");
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Check(128, "nine eight", "eight nine");
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Check(129, "seven one zero five three", "zero one three five seven");
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Check(130, "zero two three", "zero two three");
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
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
