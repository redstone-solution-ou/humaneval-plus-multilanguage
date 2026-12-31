require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, class_name, extensions, expected)
      got = strongest_extension(class_name, extensions)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "Watashi", ["tEN", "niNE", "eIGHt8OKe"], "Watashi.eIGHt8OKe")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "Boku123", ["nani", "NazeDa", "YEs.WeCaNe", "32145tggg"], "Boku123.YEs.WeCaNe")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "__YESIMHERE", ["t", "eMptY", "nothing", "zeR00", "NuLl__", "123NoooneB321"], "__YESIMHERE.NuLl__")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "K", ["Ta", "TAR", "t234An", "cosSo"], "K.TAR")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "__HAHA", ["Tab", "123", "781345", "-_-"], "__HAHA.123")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "YameRore", ["HhAas", "okIWILL123", "WorkOut", "Fails", "-_-"], "YameRore.okIWILL123")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "finNNalLLly", ["Die", "NowW", "Wow", "WoW"], "finNNalLLly.WoW")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "_", ["Bb", "91245"], "_.Bb")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "Sp", ["671235", "Bb"], "Sp.671235")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "Test1", ["UPPERCASE", "uppercase", "1111"], "Test1.UPPERCASE")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "Test2", ["capitalLETTERS", "lowercaseletters", "mIxEdcAsE"], "Test2.capitalLETTERS")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "Test3", ["oneUPPERcaseletter", "TWoUPPERcaseletTErs", "threeUppercaseletters", "fourlowercaseletters"], "Test3.TWoUPPERcaseletTErs")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "Test4", ["ALLUPPERcaseletters", "ALLlowercaseletters", "Nolettersatall123", "12345"], "Test4.12345")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "Test5", ["ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "seven", "eight", "nine", "10"], "Test5.THREE")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "Person", ["TEst", "Name", "naMe", "AGE"], "Person.AGE")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "Animal", ["CAMel", "hOrSE", "DoG"], "Animal.CAMel")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "Vehicle", ["Automobile", "CAR", "SuPerbIkE", "Z"], "Vehicle.CAR")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard"], "Computer.MONITOR")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "Book", ["NOVEL", "picturebook", "COOkbook", "Dictionary", "Encyclopedia"], "Book.NOVEL")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"], "Computer.MONITOR")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "Compter", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"], "Compter.MONITOR")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "Computer", ["Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYeightboard"], "Computer.MONITOR")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "Vehcice", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcice.CAR")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "VehciceBook", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "VehciceBook.CAR")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "Animaal", ["CAMel", "hOrSE", "DoG"], "Animaal.CAMel")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "Animal", ["capitalLETTERS", "lowercaseletters", "mIxEdcAsE"], "Animal.capitalLETTERS")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "Test1", ["UPPERCASE", "uppercase", "uppercasse", "1111"], "Test1.UPPERCASE")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "Test1", ["UPPERCASE", "uppercase", "Animal"], "Test1.UPPERCASE")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "Vehcice", ["Automobile", "CAR", "Vehicele", "SuPerbIkE", ""], "Vehcice.CAR")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "T1e1st1", ["UPPERCASE", "uppercase", "1111"], "T1e1st1.UPPERCASE")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "Test3", ["oneUPPERcaseletter", "threeUppercaseletters", "fourlowercaseletters", "threeUppercaseletters"], "Test3.oneUPPERcaseletter")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "Vehcice", ["bIkE", "Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcice.CAR")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "eightTeste3", ["UPPERCASE", "uppercase", "Animal"], "eightTeste3.UPPERCASE")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "AniVehcicemal", ["CAMel", "hOrSE", "DoG"], "AniVehcicemal.CAMel")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "Test5", ["ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"], "Test5.THREE")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "VehciceBo", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "VehciceBo.CAR")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "Test1", ["UPPERSCASE", "uppercase", "Animal"], "Test1.UPPERSCASE")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "Test1", ["UPPERCASE", "uppercase", "uppercasse", "1Test5111"], "Test1.UPPERCASE")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "Animal", ["Do", "CAMel", "hOrSE", "ZERO"], "Animal.ZERO")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "eightTeste3", ["aAnimal", "UPPERCASE", "uppercase", "Animal"], "eightTeste3.UPPERCASE")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "TeTst3CTest3omputer", ["oneUPPERcaseletter", "TWoUPPERcaseletTErs", "fourlowercaseletteNamers", "threeUppercaseletters", "fourlowercaseletters"], "TeTst3CTest3omputer.TWoUPPERcaseletTErs")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "Vehcpicturebccookoobk", ["Automobile", "CAR", "Vehicle", "SuPerbIkE", ""], "Vehcpicturebccookoobk.CAR")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "Test5", ["ZERO", "one", "Two", "THREE", "fur", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"], "Test5.THREE")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "AnimAnimaonelal", ["CAMel", "hOrSE", "DoG"], "AnimAnimaonelal.CAMel")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "ClassName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassName.GHIJKLMN")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH"], "My_class.HHHHHH")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"], "Another_class.AbCdEfG")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "testing1", ["TESTING2", "TEST", "test", "tEstin3g"], "testing1.TESTING2")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "AnotherClass", ["hello", "WORLD", "Python321", "TEST", "Extend"], "AnotherClass.WORLD")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MyClass.UVWxYZ")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "YetAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAnotherClass.DDDDDD")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "OneMoreClass", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "OneMoreClass.AAAaA")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"], "s3cr3tK3y.AbCdEfG")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "MyCslass", ["hIjKlmn", "OPqrst", "UVWxYZ"], "MyCslass.UVWxYZ")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "AnotherClass_", ["hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"], "AnotherClass_.WORLD")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "MExtendy_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH"], "MExtendy_class.HHHHHH")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"], "MYCLASS.ASDFGHJKL")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "My_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "ClassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassaName.GHIJKLMN")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "ClassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIJKLN")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "otherClahellorss", ["hello", "WORLD", "Python321", "TEST", "Extend"], "otherClahellorss.WORLD")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "s3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z"], "s3cr3tK3y.Z")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "s3cr3tK3y", ["Hijklmno", "12345", "pqrstuvwxy", "Z", "Hijklmno"], "s3cr3tK3y.Z")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "ClassaName", ["GHIHJKLN", "XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIHJKLN")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "otherClahellorss", ["hello", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "My_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "Python321_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "Python321_.GIMMETH3L00TZ!")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "My_classLMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "My_classLMYCLASS.HHHHHH")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"], "s3cr3tK3y.AbCdEfG")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "YetAnotherClass", ["1", "BBB", "GIMMETH3L00TZ!", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAnotherClass.GIMMETH3L00TZ!")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "Another_class.AbCdEfG")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "MExtendy_class", ["Aaa", "ddd", "E", "HHHHHH"], "MExtendy_class.HHHHHH")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "My_class", ["qwerty", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"], "Another_class.AbCdEfASDFGHJKLG")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "dddd", ["Hijklmno", "pqrstuvwxy", "Hijklmno"], "dddd.Hijklmno")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "ClassaNamse", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN", "XXXXXXx"], "ClassaNamse.GHIJKLMN")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ"], "MyClass.AbcDEFg")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "_", ["yolo", "900000000", "s3cr3tKK3y", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "My_classLMYCLASS_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "My_classLMYCLASS_.GIMMETH3L00TZ!")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "s3cr3tK3y", ["AbCdEfG", "Hijklmno", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"], "s3cr3tK3y.My__classMYCLASS")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "_", ["yolo", "900000000", "s3cr3tK3y"], "_.900000000")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "s3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z", "pqrstuvwxy"], "s3cr3tK3y.Z")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "ClassaName", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN"], "ClassaName.GHIJKLN")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "MYCLASS", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "MyClasss", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MyClasss.UVWxYZ")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "s3cr3tK3y", ["AbCdEfG", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"], "s3cr3tK3y.My__classMYCLASS")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "otherClahellorss", ["ClassaNamse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "My_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ"], "My_classMYCLASS.HHHHHH")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "MYCLASMyClasssS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"], "MYCLASMyClasssS.ASDFGHJKL")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "Another_class.AbCdEfG")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "AnotherClas_", ["hello", "WORLD", "Python321", "TEST", "Python3nyolo21", "Extend", "Python3yolo21"], "AnotherClas_.WORLD")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "ClassaNamse", ["XXXXXXx", "AAA", "bbBbB", "Bbcde", "MyClasss", "XXXXXXx"], "ClassaNamse.XXXXXXx")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "ddGHIHJKLNdd", ["Hijklmno", "pqrstuvwxy", "Hijklmno"], "ddGHIHJKLNdd.Hijklmno")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "qwewrty", ["ylo", "yolo", "900000000", "s3cr3tK3y"], "qwewrty.900000000")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "OPqrst", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"], "OPqrst.AbCdEfG")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "MExtendy_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MExtendy_class.HHHHHH")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "AnotAbCdEfASDFGHJKLGher_class", ["AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"], "AnotAbCdEfASDFGHJKLGher_class.AbCdEfASDFGHJKLG")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "My_class", ["Aaa", "ZZZzxcvbnZ", "ddd", "E", "HHHHHH"], "My_class.HHHHHH")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "otherClahellorss", ["ClassaNamsse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"], "otherClahellorss.WORLD")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "ys3cr3tK3y", ["Hijklmno", "pqrstuvwxy", "Z"], "ys3cr3tK3y.Z")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "YetAnotherClasUVWxYZs", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"], "YetAnotherClasUVWxYZs.DDDDDD")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "MnYetAnSlaassYCLASS", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "MnYetAnSlaassYCLASS.ASDFGHJKL")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "My_class", ["ddddDDD", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"], "My_class.ASDFGHJKL")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass", ["qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"], "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass.ASDFGHJKL")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "ClassaName", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"], "ClassaName.GHIJKLN")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "Python321_", ["yolo", "nYetAnotherCMYCLASSlaass", "s3cr3tK3y", "GIMMETH3L00TZ!"], "Python321_.GIMMETH3L00TZ!")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "test", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "test.AbCdEfG")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "MMy_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MMy_classMYCLASS.HHHHHH")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "x1UXXXXXXxVWxYZ", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"], "x1UXXXXXXxVWxYZ.DDDDDD")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "Another_css", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "Another_css.AbCdEfG")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "test", ["Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"], "test.Z")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "E"], "My_class.HHHHHH")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "MMy_classMYCLASS", ["Aaa", "ZZZZ", "ddd", "HHHHHH", "ZZZZ"], "MMy_classMYCLASS.HHHHHH")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "My_class", ["ddddDDD", "asdfgh", "Aaa", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"], "My_class.ASDFGHJKL")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "MYCLASS", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MYCLASS.HHHHHH")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "My_classMYCLASS", ["Aa", "ZZZZ", "HHHHHH", "ZZZZ"], "My_classMYCLASS.HHHHHH")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "Another_class", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "AbCdEfG"], "Another_class.AbCdEfG")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "ClassNaMqwertyy_classLMYCLA_e", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "ClassNaMqwertyy_classLMYCLA_e.GHIJKLMN")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "My__classMYCLASS", ["ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ", "ZZZZ"], "My__classMYCLASS.HHHHHH")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "My_class", ["Aaa", "ZZZZ", "HHHMeyOneMoreClassClass", "ddd", "E", "HHHHHH", "E", "ZZZZ"], "My_class.HHHHHH")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "My_class", ["Aaa", "ZZZZ", "ddd", "E", "HHHHH", "HHHHHH"], "My_class.HHHHHH")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "ddGHIHJKLNdd", ["hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"], "ddGHIHJKLNdd.WORLD")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "OPqrst", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "12345"], "OPqrst.AbCdEfG")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "ClassaNamse", ["XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"], "ClassaNamse.GHIJKLN")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "otherClahellorss", ["ClassaNamsse", "WORLD", "ExtAbCdEfGend", "Extend"], "otherClahellorss.WORLD")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "ClassaNamse", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "ClassaNamse.HHHHHH")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "MExty_class", ["Aaa", "ddd", "E", "HHYetAnotherClassHHHH"], "MExty_class.E")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "MMExtendy_classy_classMYCLASS", ["Aaa", "ZZZZ", "dddd", "AAaa", "HHHHHH", "ZZZZ"], "MMExtendy_classy_classMYCLASS.HHHHHH")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "s3cr3tKK3y", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"], "s3cr3tKK3y.AbCdEfG")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "MExtendy_clasAnotherClasss", ["Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"], "MExtendy_clasAnotherClasss.HHHHHH")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "My_class", ["qwerty", "asdfgh", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "JDLRFD", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ", "hIjKlmn"], "JDLRFD.AbcDEFg")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "test", ["AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG", "pqrstuvwxy"], "test.AbCdEfG")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass.GIMMETH3L00TZ!")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "YoetAnoEEErClasslassaName", ["XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"], "YoetAnoEEErClasslassaName.GHIJKLMN")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "MExtendyc_class", ["Aaa", "ZZZZ", "E", "HHHHHH"], "MExtendyc_class.HHHHHH")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "OPqrst"], "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_.UVWxYZ")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "My_class", ["qwerty", "asdfgCcCcC", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"], "My_class.ASDFGHJKL")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "MMy_clasMEAAAaAxtendy_classsMYCLASS", ["Aaa", "ZZZZ", "HHHHHH", "ZZZZ"], "MMy_clasMEAAAaAxtendy_classsMYCLASS.HHHHHH")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "", ["HhAas", "okIWILL123"], ".okIWILL123")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "$pecial_&_Cl@ss_name", ["YoUReXt"], "$pecial_&_Cl@ss_name.YoUReXt")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "123ThisIsTheClassName456", ["Ex1", "ex2", "ex3", "EX4"], "123ThisIsTheClassName456.EX4")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "ThisIsTheClassName", ["ThisIsTheExtension"], "ThisIsTheClassName.ThisIsTheExtension")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "NoExtensionHasUpperCaseOrLowerCase", ["1234", "5678", "9987", "hello"], "NoExtensionHasUpperCaseOrLowerCase.1234")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "", ["abc", "DEF", "gHi"], ".DEF")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "SampleClass", ["Abc", "ddD", "eFG"], "SampleClass.eFG")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "SampleClass", ["AAA", "BBB", "CCC"], "SampleClass.AAA")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "SampleClass", ["aBc", "dEf", "Ghi"], "SampleClass.aBc")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "SampleClass", ["AbC", "DeF", "gHI"], "SampleClass.AbC")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "UVWxYZ", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "UVWxYZ.WORLD")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "AAA", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "AAA.UVWxYZ")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "testing1", ["TESTING2", "TOPqrstEST", "test", "tEstin3g"], "testing1.TESTING2")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "MyClass", ["AbcDEFg", "hIjKlmn", "OPqrst"], "MyClass.AbcDEFg")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCdEfG.AAAaA")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "UVWxYZ", ["WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "UVWxYZ.WORLD")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "YetAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "YetAnotherClass.DDDDDD")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "MyClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "MyClass.UVWxYZ")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "My_class", ["Aaa", "ZZZZ", "ddd", "E"], "My_class.ZZZZ")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "AbCdETESTING2fG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCdETESTING2fG.AAAaA")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "AbCdEfG.AAAaA")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "MYCLASS", ["hello", "WORLD", "Python321", "TEST", "Extend"], "MYCLASS.WORLD")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "Tg1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "Tg1.TESTING2")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "fffffBbcdeAaaff", ["AAAaA", "bbBbB", "CcCcC", "ass", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "fffffBbcdeAaaff.AAAaA")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "Another_class", ["AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z"], "Another_class.AbCdEfG")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "Tg", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "Tg.TESTING2")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "TESTING2.AAAaA")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "M1235yClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "M1235yClass.UVWxYZ")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "T1", ["TESTING2", "TOPqrstESST", "TOPqrsttEST", "test", "tEstin3g"], "T1.TESTING2")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "MYCLASS", ["qwerty", "asdfgh", "zxcvbn", "QWERTY", "MYCLASS", "ASDFGHJKL", "ZXCVBNM"], "MYCLASS.ASDFGHJKL")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "1.TESTING2")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "hello", "kLMNop"], "TESTING2.AAAaA")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T1.WORLD")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "TESTING2", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "kLMNop"], "TESTING2.AAAaA")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "OneMorCassNaame", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "OneMorCassNaame.AAAaA")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "testing1", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "testing1.GIMMETH3L00TZ!")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "M1235yClas", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"], "M1235yClas.UVWxYZ")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "T1", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "T1.TESTING2")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend", "WORLD"], "T1.WORLD")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "MCyClass", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"], "MCyClass.UVWxYZ")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "_", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!", "GIMMETH3L00TZ!"], "_.GIMMETH3L00TZ!")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "1234GHIJKLMN5", ["TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"], "1234GHIJKLMN5.TESTING2")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "YetAtEstin3gnotherClass", ["1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"], "YetAtEstin3gnotherClass.DDDDDD")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "Ye1234GHIJKLMN5tAnotherClass", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "Ye1234GHIJKLMN5tAnotherClass.DDDDDD")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "M1235yClass", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"], "M1235yClass.UVWxYZ")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "Tg", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"], "Tg.UVWxYZ")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "Ye1234GHIJKLMN5tAnotherClass", ["HHHHHM1235yClassHExteand1", "BBB", "ccc", "DDDDDD", "ffffff"], "Ye1234GHIJKLMN5tAnotherClass.DDDDDD")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "TESTINT2G2", ["AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"], "TESTINT2G2.AAAaA")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "_Exteasdfghnd", ["yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_Exteasdfghnd.GIMMETH3L00TZ!")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "T11", ["hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T11.WORLD")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "AbCEdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"], "AbCEdEfG.AAAaA")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "YetAtEstin3gnotherClass", ["1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"], "YetAtEstin3gnotherClass.DDDDDD")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "AbCdEfG", ["AAAaA", "bbBbB", "CcCcC", "ddddDDD", "xcvbnAAAaA", "EEE", "FgHiJ", "kLMNop", "ddddDDD"], "AbCdEfG.AAAaA")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "MyClMasss", ["1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"], "MyClMasss.DDDDDD")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "TgTg1", ["AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"], "TgTg1.UVWxYZ")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "Another_class", ["AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z", "Hijklmno"], "Another_class.AbCdEfG")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "YCBBBLASS", ["1", "BBB", "ccc", "DDDDDD", "ffffff"], "YCBBBLASS.DDDDDD")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "T1", ["hello", "Python321", "Exteasdfghnd", "TEST", "Extend"], "T1.TEST")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "M12ss", ["AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"], "M12ss.UVWxYZ")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "BBBB", ["AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"], "BBBB.AAAaA")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "_Exteasdfghnd", ["yMCyClassolo", "yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"], "_Exteasdfghnd.GIMMETH3L00TZ!")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "T1", ["hello", "WORLD", "Python321", "Exteasdfghnd", "helHHHHHHEHxteasdkLMNopfBBBghndo", "TEST", "Extend"], "T1.WORLD")
    puts "ok 202 HEP_OK_TOKEN"
  end
end
