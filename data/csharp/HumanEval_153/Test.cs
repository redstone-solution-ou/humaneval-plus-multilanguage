public static class Test
{
        public static void Check(int c, string className, List<string> extensions, string expected)
        {
            string result = Solution.StrongestExtension(className, extensions);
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
            Test.Check(0, "Watashi", ["tEN", "niNE", "eIGHt8OKe"], "Watashi.eIGHt8OKe");
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, "Boku123", ["nani", "NazeDa", "YEs.WeCaNe", "32145tggg"], "Boku123.YEs.WeCaNe");
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, "__YESIMHERE", ["t", "eMptY", "nothing", "zeR00", "NuLl__", "123NoooneB321"], "__YESIMHERE.NuLl__");
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, "K", ["Ta", "TAR", "t234An", "cosSo"], "K.TAR");
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, "__HAHA", ["Tab", "123", "781345", "-_-"], "__HAHA.123");
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, "YameRore", ["HhAas", "okIWILL123", "WorkOut", "Fails", "-_-"], "YameRore.okIWILL123");
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, "finNNalLLly", ["Die", "NowW", "Wow", "WoW"], "finNNalLLly.WoW");
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, "_", ["Bb", "91245"], "_.Bb");
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, "Sp", ["671235", "Bb"], "Sp.671235");
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, "Test1", ["UPPERCASE", "uppercase", "1111"], "Test1.UPPERCASE");
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, "Test2", ["capitalLETTERS", "lowercaseletters", "mIxEdcAsE"], "Test2.capitalLETTERS");
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, "Test3", ["oneUPPERcaseletter", "TWoUPPERcaseletTErs", "threeUppercaseletters", "fourlowercaseletters"], "Test3.TWoUPPERcaseletTErs");
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, "Test4", ["ALLUPPERcaseletters", "ALLlowercaseletters", "Nolettersatall123", "12345"], "Test4.12345");
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, "Test5", ["ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "seven", "eight", "nine", "10"], "Test5.THREE");
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, "Person", ["TEst", "Name", "naMe", "AGE"], "Person.AGE");
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, "Animal", ["CAMel", "hOrSE", "DoG"], "Animal.CAMel");
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, "Vehicle", ["Automobile", "CAR", "SuPerbIkE", "Z"], "Vehicle.CAR");
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard"], "Computer.MONITOR");
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, "Book", ["NOVEL", "picturebook", "COOkbook", "Dictionary", "Encyclopedia"], "Book.NOVEL");
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"], "Computer.MONITOR");
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, "Compter", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"], "Compter.MONITOR");
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYeightboard"], "Computer.MONITOR");
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, "Vehcice", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcice.CAR");
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, "VehciceBook", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "VehciceBook.CAR");
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, "Animaal", ["CAMel", "hOrSE", "DoG"], "Animaal.CAMel");
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, "Animal", ["capitalLETTERS", "lowercaseletters", "mIxEdcAsE"], "Animal.capitalLETTERS");
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, "Test1", ["UPPERCASE", "uppercase", "uppercasse", "1111"], "Test1.UPPERCASE");
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, "Test1", ["UPPERCASE", "uppercase", "Animal"], "Test1.UPPERCASE");
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, "Vehcice", ["Automobile", "CAR", "Vehicele", "SuPerbIkE", ""], "Vehcice.CAR");
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, "T1e1st1", ["UPPERCASE", "uppercase", "1111"], "T1e1st1.UPPERCASE");
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, "Test3", ["oneUPPERcaseletter", "threeUppercaseletters", "fourlowercaseletters", "threeUppercaseletters"], "Test3.oneUPPERcaseletter");
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, "Vehcice", ["bIkE", "Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcice.CAR");
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, "eightTeste3", ["UPPERCASE", "uppercase", "Animal"], "eightTeste3.UPPERCASE");
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, "AniVehcicemal", ["CAMel", "hOrSE", "DoG"], "AniVehcicemal.CAMel");
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, "Test5", ["ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"], "Test5.THREE");
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, "VehciceBo", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "VehciceBo.CAR");
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, "Test1", ["UPPERSCASE", "uppercase", "Animal"], "Test1.UPPERSCASE");
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, "Test1", ["UPPERCASE", "uppercase", "uppercasse", "1Test5111"], "Test1.UPPERCASE");
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, "Animal", ["Do", "CAMel", "hOrSE", "ZERO"], "Animal.ZERO");
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, "eightTeste3", ["aAnimal", "UPPERCASE", "uppercase", "Animal"], "eightTeste3.UPPERCASE");
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, "TeTst3CTest3omputer", ["oneUPPERcaseletter", "TWoUPPERcaseletTErs", "fourlowercaseletteNamers", "threeUppercaseletters", "fourlowercaseletters"], "TeTst3CTest3omputer.TWoUPPERcaseletTErs");
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, "Vehcpicturebccookoobk", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcpicturebccookoobk.CAR");
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, "Test5", ["ZERO", "one", "Two", "THREE", "fur", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"], "Test5.THREE");
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, "AnimAnimaonelal", ["CAMel", "hOrSE", "DoG"], "AnimAnimaonelal.CAMel");
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, "_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, "ClassName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassName.GHIJKLMN");
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH"], "My_class.HHHHHH");
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL");
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, "testing1", ["TESTING2", "TEST", "test", "tEstin3g"], "testing1.TESTING2");
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, "AnotherClass", ["hello", "WORLD", "Python321", "TEST", "Extend"], "AnotherClass.WORLD");
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MyClass.UVWxYZ");
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, "YetAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAnotherClass.DDDDDD");
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, "OneMoreClass", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "OneMoreClass.AAAaA");
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"], "s3cr3tK3y.AbCdEfG");
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, "MyCslass", ["hIjKlmn", "OPqrst", "UVWxYZ"], "MyCslass.UVWxYZ");
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, "AnotherClass_", ["hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"], "AnotherClass_.WORLD");
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, "MExtendy_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH"], "MExtendy_class.HHHHHH");
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"], "MYCLASS.ASDFGHJKL");
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, "My_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, "ClassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassaName.GHIJKLMN");
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, "ClassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIJKLN");
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, "otherClahellorss", ["hello", "WORLD", "Python321", "TEST", "Extend"], "otherClahellorss.WORLD");
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, "s3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z"], "s3cr3tK3y.Z");
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, "s3cr3tK3y", ["Hijklmno", "12345", "pqrstuvwxy", "Z", "Hijklmno"], "s3cr3tK3y.Z");
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, "ClassaName", ["GHIHJKLN", "XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIHJKLN");
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, "otherClahellorss", ["hello", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD");
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, "My_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, "Python321_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "Python321_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, "My_classLMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "My_classLMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"], "s3cr3tK3y.AbCdEfG");
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, "YetAnotherClass", ["1", "BBB", "GIMMETH3L00TZ!", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAnotherClass.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, "MExtendy_class", ["Aaa", "ddd", "E", "HHHHHH"], "MExtendy_class.HHHHHH");
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, "My_class", ["qwerty", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL");
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"], "Another_class.AbCdEfASDFGHJKLG");
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, "dddd", ["Hijklmno", "pqrstuvwxy", "Hijklmno"], "dddd.Hijklmno");
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, "ClassaNamse", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN", "XXXXXXx"], "ClassaNamse.GHIJKLMN");
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ"], "MyClass.AbcDEFg");
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, "_", ["yolo", "900000000", "s3cr3tKK3y", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, "My_classLMYCLASS_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "My_classLMYCLASS_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"], "s3cr3tK3y.My__classMYCLASS");
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, "_", ["yolo", "900000000", "s3cr3tK3y"], "_.900000000");
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, "s3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z", "pqrstuvwxy"], "s3cr3tK3y.Z");
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, "ClassaName", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIJKLN");
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, "MYCLASS", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL");
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, "MyClasss", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MyClasss.UVWxYZ");
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, "s3cr3tK3y", ["AbCdEfG", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"], "s3cr3tK3y.My__classMYCLASS");
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, "otherClahellorss", ["ClassaNamse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD");
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, "My_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ"], "My_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, "MYCLASMyClasssS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"], "MYCLASMyClasssS.ASDFGHJKL");
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, "AnotherClas_", ["hello", "WORLD", "Python321", "TEST", "Python3nyolo21", "Extend", "Python3yolo21"], "AnotherClas_.WORLD");
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, "ClassaNamse", ["XXXXXXx", "AAA", "bbBbB", "Bbcde", "MyClasss", "XXXXXXx"], "ClassaNamse.XXXXXXx");
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, "ddGHIHJKLNdd", ["Hijklmno", "pqrstuvwxy", "Hijklmno"], "ddGHIHJKLNdd.Hijklmno");
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, "qwewrty", ["ylo", "yolo", "900000000", "s3cr3tK3y"], "qwewrty.900000000");
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, "OPqrst", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"], "OPqrst.AbCdEfG");
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, "MExtendy_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MExtendy_class.HHHHHH");
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, "AnotAbCdEfASDFGHJKLGher_class", ["AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"], "AnotAbCdEfASDFGHJKLGher_class.AbCdEfASDFGHJKLG");
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, "My_class", ["Aaa", "ZZZzxcvbnZ", "ddd", "E", "HHHHHH"], "My_class.HHHHHH");
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, "otherClahellorss", ["ClassaNamsse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD");
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, "ys3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z"], "ys3cr3tK3y.Z");
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, "YetAnotherClasUVWxYZs", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"], "YetAnotherClasUVWxYZs.DDDDDD");
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, "MnYetAnSlaassYCLASS", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MnYetAnSlaassYCLASS.ASDFGHJKL");
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, "My_class", ["ddddDDD", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"], "My_class.ASDFGHJKL");
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass.ASDFGHJKL");
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, "ClassaName", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"], "ClassaName.GHIJKLN");
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, "Python321_", ["yolo", "nYetAnotherCMYCLASSlaass", "s3cr3tK3y", "GIMMETH3L00TZ!"], "Python321_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, "test", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "test.AbCdEfG");
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, "MMy_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MMy_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, "x1UXXXXXXxVWxYZ", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"], "x1UXXXXXXxVWxYZ.DDDDDD");
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, "Another_css", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "Another_css.AbCdEfG");
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, "test", ["Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "test.Z");
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "E"], "My_class.HHHHHH");
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, "MMy_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "HHHHHH", "ZZZZ"], "MMy_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, "My_class", ["ddddDDD", "asdfgh", "Aaa", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"], "My_class.ASDFGHJKL");
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, "MYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MYCLASS.HHHHHH");
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, "My_classMYCLASS", ["Aa", "ZZZZ", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "AbCdEfG"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, "ClassNaMqwertyy_classLMYCLA_e", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassNaMqwertyy_classLMYCLA_e.GHIJKLMN");
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, "My__classMYCLASS", ["ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ", "ZZZZ"], "My__classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, "My_class", ["Aaa", "ZZZZ", "HHHMeyOneMoreClassClass", "ddd", "E", "HHHHHH", "E", "ZZZZ"], "My_class.HHHHHH");
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHH", "HHHHHH"], "My_class.HHHHHH");
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, "ddGHIHJKLNdd", ["hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"], "ddGHIHJKLNdd.WORLD");
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, "OPqrst", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "12345"], "OPqrst.AbCdEfG");
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, "ClassaNamse", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"], "ClassaNamse.GHIJKLN");
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, "otherClahellorss", ["ClassaNamsse", "WORLD", "ExtAbCdEfGend", "Extend"], "otherClahellorss.WORLD");
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, "ClassaNamse", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "ClassaNamse.HHHHHH");
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, "MExty_class", ["Aaa", "ddd", "E", "HHYetAnotherClassHHHH"], "MExty_class.E");
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, "MMExtendy_classy_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "AAaa", "HHHHHH", "ZZZZ"], "MMExtendy_classy_classMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, "s3cr3tKK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "s3cr3tKK3y.AbCdEfG");
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, "MExtendy_clasAnotherClasss", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MExtendy_clasAnotherClasss.HHHHHH");
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, "My_class", ["qwerty", "asdfgh", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL");
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, "JDLRFD", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ", "hIjKlmn"], "JDLRFD.AbcDEFg");
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, "test", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG", "pqrstuvwxy"], "test.AbCdEfG");
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, "YoetAnoEEErClasslassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "YoetAnoEEErClasslassaName.GHIJKLMN");
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, "MExtendyc_class", ["Aaa", "ZZZZ", "E", "HHHHHH"], "MExtendyc_class.HHHHHH");
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "OPqrst"], "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_.UVWxYZ");
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, "My_class", ["qwerty", "asdfgCcCcC", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL");
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, "MMy_clasMEAAAaAxtendy_classsMYCLASS", ["Aaa", "ZZZZ", "HHHHHH", "ZZZZ"], "MMy_clasMEAAAaAxtendy_classsMYCLASS.HHHHHH");
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, "", ["HhAas", "okIWILL123"], ".okIWILL123");
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, "$pecial_&_Cl@ss_name", ["YoUReXt"], "$pecial_&_Cl@ss_name.YoUReXt");
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, "123ThisIsTheClassName456", ["Ex1", "ex2", "ex3", "EX4"], "123ThisIsTheClassName456.EX4");
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, "ThisIsTheClassName", ["ThisIsTheExtension"], "ThisIsTheClassName.ThisIsTheExtension");
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, "NoExtensionHasUpperCaseOrLowerCase", ["1234", "5678", "9987", "hello"], "NoExtensionHasUpperCaseOrLowerCase.1234");
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, "", ["abc", "DEF", "gHi"], ".DEF");
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, "SampleClass", ["Abc", "ddD", "eFG"], "SampleClass.eFG");
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, "SampleClass", ["AAA", "BBB", "CCC"], "SampleClass.AAA");
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, "SampleClass", ["aBc", "dEf", "Ghi"], "SampleClass.aBc");
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, "SampleClass", ["AbC", "DeF", "gHI"], "SampleClass.AbC");
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, "UVWxYZ", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "UVWxYZ.WORLD");
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, "AAA", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "AAA.UVWxYZ");
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, "testing1", ["TESTING2", "TOPqrstEST", "test", "tEstin3g"], "testing1.TESTING2");
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst"], "MyClass.AbcDEFg");
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCdEfG.AAAaA");
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, "UVWxYZ", ["WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "UVWxYZ.WORLD");
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, "YetAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "YetAnotherClass.DDDDDD");
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, "MyClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "MyClass.UVWxYZ");
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, "My_class", ["Aaa", "ZZZZ", "ddd", "E"], "My_class.ZZZZ");
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, "AbCdETESTING2fG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCdETESTING2fG.AAAaA");
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "AbCdEfG.AAAaA");
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, "MYCLASS", ["hello", "WORLD", "Python321", "TEST", "Extend"], "MYCLASS.WORLD");
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, "Tg1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "Tg1.TESTING2");
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, "fffffBbcdeAaaff", ["AAAaA", "bbBbB", "CcCcC", "ass", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "fffffBbcdeAaaff.AAAaA");
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, "Another_class", ["AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, "Tg", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "Tg.TESTING2");
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "TESTING2.AAAaA");
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, "M1235yClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "M1235yClass.UVWxYZ");
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, "T1", ["TESTING2", "TOPqrstESST", "TOPqrsttEST", "test", "tEstin3g"], "T1.TESTING2");
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "MYCLASS", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL");
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, "1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "1.TESTING2");
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "hello", "kLMNop"], "TESTING2.AAAaA");
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T1.WORLD");
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "kLMNop"], "TESTING2.AAAaA");
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, "OneMorCassNaame", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "OneMorCassNaame.AAAaA");
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Test.Check(176, "testing1", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "testing1.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 176 HEP_OK_TOKEN");
            Test.Check(177, "M1235yClas", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "M1235yClas.UVWxYZ");
            System.Console.WriteLine("ok 177 HEP_OK_TOKEN");
            Test.Check(178, "T1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "T1.TESTING2");
            System.Console.WriteLine("ok 178 HEP_OK_TOKEN");
            Test.Check(179, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend", "WORLD"], "T1.WORLD");
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Test.Check(180, "MCyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MCyClass.UVWxYZ");
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Test.Check(181, "_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 181 HEP_OK_TOKEN");
            Test.Check(182, "1234GHIJKLMN5", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "1234GHIJKLMN5.TESTING2");
            System.Console.WriteLine("ok 182 HEP_OK_TOKEN");
            Test.Check(183, "YetAtEstin3gnotherClass", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAtEstin3gnotherClass.DDDDDD");
            System.Console.WriteLine("ok 183 HEP_OK_TOKEN");
            Test.Check(184, "Ye1234GHIJKLMN5tAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "Ye1234GHIJKLMN5tAnotherClass.DDDDDD");
            System.Console.WriteLine("ok 184 HEP_OK_TOKEN");
            Test.Check(185, "M1235yClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"], "M1235yClass.UVWxYZ");
            System.Console.WriteLine("ok 185 HEP_OK_TOKEN");
            Test.Check(186, "Tg", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"], "Tg.UVWxYZ");
            System.Console.WriteLine("ok 186 HEP_OK_TOKEN");
            Test.Check(187, "Ye1234GHIJKLMN5tAnotherClass", ["HHHHHM1235yClassHExteand1", "BBB", "ccc", "DDDDDD", "ffffff"], "Ye1234GHIJKLMN5tAnotherClass.DDDDDD");
            System.Console.WriteLine("ok 187 HEP_OK_TOKEN");
            Test.Check(188, "TESTINT2G2", ["AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"], "TESTINT2G2.AAAaA");
            System.Console.WriteLine("ok 188 HEP_OK_TOKEN");
            Test.Check(189, "_Exteasdfghnd", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_Exteasdfghnd.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 189 HEP_OK_TOKEN");
            Test.Check(190, "T11", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T11.WORLD");
            System.Console.WriteLine("ok 190 HEP_OK_TOKEN");
            Test.Check(191, "AbCEdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCEdEfG.AAAaA");
            System.Console.WriteLine("ok 191 HEP_OK_TOKEN");
            Test.Check(192, "YetAtEstin3gnotherClass", ["1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"], "YetAtEstin3gnotherClass.DDDDDD");
            System.Console.WriteLine("ok 192 HEP_OK_TOKEN");
            Test.Check(193, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "xcvbnAAAaA", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "AbCdEfG.AAAaA");
            System.Console.WriteLine("ok 193 HEP_OK_TOKEN");
            Test.Check(194, "MyClMasss", ["1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"], "MyClMasss.DDDDDD");
            System.Console.WriteLine("ok 194 HEP_OK_TOKEN");
            Test.Check(195, "TgTg1", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"], "TgTg1.UVWxYZ");
            System.Console.WriteLine("ok 195 HEP_OK_TOKEN");
            Test.Check(196, "Another_class", ["AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z", "Hijklmno"], "Another_class.AbCdEfG");
            System.Console.WriteLine("ok 196 HEP_OK_TOKEN");
            Test.Check(197, "YCBBBLASS", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "YCBBBLASS.DDDDDD");
            System.Console.WriteLine("ok 197 HEP_OK_TOKEN");
            Test.Check(198, "T1", ["hello", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T1.TEST");
            System.Console.WriteLine("ok 198 HEP_OK_TOKEN");
            Test.Check(199, "M12ss", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"], "M12ss.UVWxYZ");
            System.Console.WriteLine("ok 199 HEP_OK_TOKEN");
        }
    }

    static class Chunk0004
    {
        public static void Run()
        {
            Test.Check(200, "BBBB", ["AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"], "BBBB.AAAaA");
            System.Console.WriteLine("ok 200 HEP_OK_TOKEN");
            Test.Check(201, "_Exteasdfghnd", ["yMCyClassolo", "yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_Exteasdfghnd.GIMMETH3L00TZ!");
            System.Console.WriteLine("ok 201 HEP_OK_TOKEN");
            Test.Check(202, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "helHHHHHHEHxteasdkLMNopfBBBghndo", "TEST", "Extend"], "T1.WORLD");
            System.Console.WriteLine("ok 202 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Chunk0003.Run();
        Chunk0004.Run();
        Console.WriteLine("OK");
    }
}
