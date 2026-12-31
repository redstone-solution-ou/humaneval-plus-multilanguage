using System.Numerics;

public static class Test
{
    static void Check(int c, BigInteger a, bool expected)
    {
        bool result = Solution.IsCube(a);
        if (result != expected)
        {
            throw new Exception($"case {c}: IsCube({a}) returned {result}, expected {expected}");
        }
    }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, System.Numerics.BigInteger.Parse("1"), true);
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, System.Numerics.BigInteger.Parse("2"), false);
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, System.Numerics.BigInteger.Parse("-1"), true);
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, System.Numerics.BigInteger.Parse("64"), true);
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, System.Numerics.BigInteger.Parse("180"), false);
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, System.Numerics.BigInteger.Parse("1000"), true);
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, System.Numerics.BigInteger.Parse("0"), true);
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, System.Numerics.BigInteger.Parse("1729"), false);
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, System.Numerics.BigInteger.Parse("1728"), true);
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, System.Numerics.BigInteger.Parse("-8"), true);
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, System.Numerics.BigInteger.Parse("27"), true);
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, System.Numerics.BigInteger.Parse("125"), true);
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, System.Numerics.BigInteger.Parse("729"), true);
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, System.Numerics.BigInteger.Parse("512"), true);
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, System.Numerics.BigInteger.Parse("-27"), true);
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(15, System.Numerics.BigInteger.Parse("-64"), true);
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Check(16, System.Numerics.BigInteger.Parse("1000000"), true);
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, System.Numerics.BigInteger.Parse("-1000000"), true);
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(18, System.Numerics.BigInteger.Parse("120"), false);
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Check(19, System.Numerics.BigInteger.Parse("57"), false);
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Check(20, System.Numerics.BigInteger.Parse("-63"), false);
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Check(21, System.Numerics.BigInteger.Parse("510"), false);
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Check(22, System.Numerics.BigInteger.Parse("728"), false);
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(23, System.Numerics.BigInteger.Parse("999999"), false);
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Check(24, System.Numerics.BigInteger.Parse("-999999"), false);
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(25, System.Numerics.BigInteger.Parse("55"), false);
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Check(26, System.Numerics.BigInteger.Parse("123"), false);
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Check(27, System.Numerics.BigInteger.Parse("56"), false);
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, System.Numerics.BigInteger.Parse("26"), false);
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(29, System.Numerics.BigInteger.Parse("-1000001"), false);
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Check(30, System.Numerics.BigInteger.Parse("730"), false);
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Check(31, System.Numerics.BigInteger.Parse("-7"), false);
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Check(32, System.Numerics.BigInteger.Parse("119"), false);
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, System.Numerics.BigInteger.Parse("-28"), false);
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(34, System.Numerics.BigInteger.Parse("126"), false);
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Check(35, System.Numerics.BigInteger.Parse("-6"), false);
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Check(36, System.Numerics.BigInteger.Parse("-62"), false);
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Check(37, System.Numerics.BigInteger.Parse("58"), false);
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(38, System.Numerics.BigInteger.Parse("-5"), false);
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Check(39, System.Numerics.BigInteger.Parse("727"), false);
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Check(40, System.Numerics.BigInteger.Parse("-26"), false);
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Check(41, System.Numerics.BigInteger.Parse("-39"), false);
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Check(42, System.Numerics.BigInteger.Parse("-1000002"), false);
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Check(43, System.Numerics.BigInteger.Parse("-46"), false);
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(44, System.Numerics.BigInteger.Parse("999998"), false);
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Check(45, System.Numerics.BigInteger.Parse("726"), false);
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Check(46, System.Numerics.BigInteger.Parse("731"), false);
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Check(47, System.Numerics.BigInteger.Parse("54"), false);
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Check(48, System.Numerics.BigInteger.Parse("725"), false);
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Check(49, System.Numerics.BigInteger.Parse("-29"), false);
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Check(50, System.Numerics.BigInteger.Parse("59"), false);
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Check(51, System.Numerics.BigInteger.Parse("-47"), false);
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Check(52, System.Numerics.BigInteger.Parse("31"), false);
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Check(53, System.Numerics.BigInteger.Parse("25"), false);
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Check(54, System.Numerics.BigInteger.Parse("509"), false);
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Check(55, System.Numerics.BigInteger.Parse("124"), false);
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Check(56, System.Numerics.BigInteger.Parse("-40"), false);
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Check(57, System.Numerics.BigInteger.Parse("511"), false);
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Check(58, System.Numerics.BigInteger.Parse("99"), false);
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Check(59, System.Numerics.BigInteger.Parse("45"), false);
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Check(60, System.Numerics.BigInteger.Parse("-45"), false);
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Check(61, System.Numerics.BigInteger.Parse("-999997"), false);
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Check(62, System.Numerics.BigInteger.Parse("121"), false);
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Check(63, System.Numerics.BigInteger.Parse("-48"), false);
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Check(64, System.Numerics.BigInteger.Parse("4"), false);
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Check(65, System.Numerics.BigInteger.Parse("732"), false);
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Check(66, System.Numerics.BigInteger.Parse("-726"), false);
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Check(67, System.Numerics.BigInteger.Parse("1111"), false);
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Check(68, System.Numerics.BigInteger.Parse("1331"), true);
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Check(69, System.Numerics.BigInteger.Parse("-13824"), true);
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Check(70, System.Numerics.BigInteger.Parse("1000000000"), true);
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Check(71, System.Numerics.BigInteger.Parse("-1000000000"), true);
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Check(72, System.Numerics.BigInteger.Parse("987654321"), false);
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Check(73, System.Numerics.BigInteger.Parse("-987654321"), false);
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Check(74, System.Numerics.BigInteger.Parse("-13825"), false);
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Check(75, System.Numerics.BigInteger.Parse("-987654320"), false);
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Check(76, System.Numerics.BigInteger.Parse("-987654319"), false);
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Check(77, System.Numerics.BigInteger.Parse("-13823"), false);
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Check(78, System.Numerics.BigInteger.Parse("-727"), false);
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Check(79, System.Numerics.BigInteger.Parse("-729"), true);
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Check(80, System.Numerics.BigInteger.Parse("-1000000001"), false);
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Check(81, System.Numerics.BigInteger.Parse("1332"), false);
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Check(82, System.Numerics.BigInteger.Parse("3"), false);
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Check(83, System.Numerics.BigInteger.Parse("-25"), false);
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Check(84, System.Numerics.BigInteger.Parse("987654322"), false);
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Check(85, System.Numerics.BigInteger.Parse("-725"), false);
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Check(86, System.Numerics.BigInteger.Parse("5"), false);
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Check(87, System.Numerics.BigInteger.Parse("1112"), false);
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Check(88, System.Numerics.BigInteger.Parse("6"), false);
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Check(89, System.Numerics.BigInteger.Parse("-1000000002"), false);
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Check(90, System.Numerics.BigInteger.Parse("7"), false);
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Check(91, System.Numerics.BigInteger.Parse("-68"), false);
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Check(92, System.Numerics.BigInteger.Parse("999999999"), false);
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Check(93, System.Numerics.BigInteger.Parse("-728"), false);
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Check(94, System.Numerics.BigInteger.Parse("-24"), false);
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Check(95, System.Numerics.BigInteger.Parse("-724"), false);
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Check(96, System.Numerics.BigInteger.Parse("-13822"), false);
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Check(97, System.Numerics.BigInteger.Parse("-987654322"), false);
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Check(98, System.Numerics.BigInteger.Parse("1110"), false);
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Check(99, System.Numerics.BigInteger.Parse("8"), true);
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Check(100, System.Numerics.BigInteger.Parse("-69"), false);
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Check(101, System.Numerics.BigInteger.Parse("-70"), false);
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Check(102, System.Numerics.BigInteger.Parse("-723"), false);
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Check(103, System.Numerics.BigInteger.Parse("-730"), false);
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Check(104, System.Numerics.BigInteger.Parse("999999998"), false);
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Check(105, System.Numerics.BigInteger.Parse("-23"), false);
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Check(106, System.Numerics.BigInteger.Parse("10"), false);
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Check(107, System.Numerics.BigInteger.Parse("-13821"), false);
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Check(108, System.Numerics.BigInteger.Parse("1113"), false);
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Check(109, System.Numerics.BigInteger.Parse("122"), false);
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Check(110, System.Numerics.BigInteger.Parse("-987654318"), false);
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Check(111, System.Numerics.BigInteger.Parse("1330"), false);
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Check(112, System.Numerics.BigInteger.Parse("-1000000003"), false);
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Check(113, System.Numerics.BigInteger.Parse("-1000000004"), false);
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Check(114, System.Numerics.BigInteger.Parse("-71"), false);
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Check(115, System.Numerics.BigInteger.Parse("9"), false);
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Check(116, System.Numerics.BigInteger.Parse("81"), false);
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Check(117, System.Numerics.BigInteger.Parse("-22"), false);
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Check(118, System.Numerics.BigInteger.Parse("999999997"), false);
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Check(119, System.Numerics.BigInteger.Parse("-21"), false);
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Check(120, System.Numerics.BigInteger.Parse("-987654317"), false);
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Check(121, System.Numerics.BigInteger.Parse("-75"), false);
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Check(122, System.Numerics.BigInteger.Parse("999999996"), false);
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Check(123, System.Numerics.BigInteger.Parse("-73"), false);
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Check(124, System.Numerics.BigInteger.Parse("-13826"), false);
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Check(125, System.Numerics.BigInteger.Parse("-2"), false);
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Check(126, System.Numerics.BigInteger.Parse("-13820"), false);
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Check(127, System.Numerics.BigInteger.Parse("82"), false);
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Check(128, System.Numerics.BigInteger.Parse("987654320"), false);
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Check(129, System.Numerics.BigInteger.Parse("1109"), false);
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Check(130, System.Numerics.BigInteger.Parse("28"), false);
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Check(131, System.Numerics.BigInteger.Parse("-41"), false);
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Check(132, System.Numerics.BigInteger.Parse("46"), false);
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Check(133, System.Numerics.BigInteger.Parse("-1000"), true);
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Check(134, System.Numerics.BigInteger.Parse("99999999999999999999999999"), false);
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Check(135, System.Numerics.BigInteger.Parse("-99999999999999999999999999"), false);
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Check(136, System.Numerics.BigInteger.Parse("-1729"), false);
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Check(137, System.Numerics.BigInteger.Parse("-2147483648"), false);
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Check(138, System.Numerics.BigInteger.Parse("2147483647"), false);
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Check(139, System.Numerics.BigInteger.Parse("9223372036854775807"), false);
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Check(140, System.Numerics.BigInteger.Parse("-9223372036854775808"), true);
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Check(141, System.Numerics.BigInteger.Parse("1000000001"), false);
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Check(142, System.Numerics.BigInteger.Parse("127"), false);
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Check(143, System.Numerics.BigInteger.Parse("1108"), false);
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Check(144, System.Numerics.BigInteger.Parse("1333"), false);
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Check(145, System.Numerics.BigInteger.Parse("130"), false);
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Check(146, System.Numerics.BigInteger.Parse("128"), false);
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Check(147, System.Numerics.BigInteger.Parse("129"), false);
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Check(148, System.Numerics.BigInteger.Parse("1107"), false);
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Check(149, System.Numerics.BigInteger.Parse("1334"), false);
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Check(150, System.Numerics.BigInteger.Parse("32"), false);
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Check(151, System.Numerics.BigInteger.Parse("1336"), false);
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Check(152, System.Numerics.BigInteger.Parse("1000000002"), false);
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Check(153, System.Numerics.BigInteger.Parse("-18"), false);
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Check(154, System.Numerics.BigInteger.Parse("1000000003"), false);
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Check(155, System.Numerics.BigInteger.Parse("30"), false);
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Check(156, System.Numerics.BigInteger.Parse("-19"), false);
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Check(157, System.Numerics.BigInteger.Parse("117"), false);
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Check(158, System.Numerics.BigInteger.Parse("69"), false);
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Check(159, System.Numerics.BigInteger.Parse("118"), false);
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Check(160, System.Numerics.BigInteger.Parse("1000000004"), false);
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Check(161, System.Numerics.BigInteger.Parse("-999999998"), false);
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Check(162, System.Numerics.BigInteger.Parse("-94"), false);
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Check(163, System.Numerics.BigInteger.Parse("29"), false);
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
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
