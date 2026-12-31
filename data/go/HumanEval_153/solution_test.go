package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, className string, extensions []string, expected string) {
	t.Helper()
	result := StrongestExtension(className, extensions)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Watashi", []string{"tEN", "niNE", "eIGHt8OKe"}, "Watashi.eIGHt8OKe")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "Boku123", []string{"nani", "NazeDa", "YEs.WeCaNe", "32145tggg"}, "Boku123.YEs.WeCaNe")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "__YESIMHERE", []string{"t", "eMptY", "nothing", "zeR00", "NuLl__", "123NoooneB321"}, "__YESIMHERE.NuLl__")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "K", []string{"Ta", "TAR", "t234An", "cosSo"}, "K.TAR")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "__HAHA", []string{"Tab", "123", "781345", "-_-"}, "__HAHA.123")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "YameRore", []string{"HhAas", "okIWILL123", "WorkOut", "Fails", "-_-"}, "YameRore.okIWILL123")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "finNNalLLly", []string{"Die", "NowW", "Wow", "WoW"}, "finNNalLLly.WoW")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "_", []string{"Bb", "91245"}, "_.Bb")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "Sp", []string{"671235", "Bb"}, "Sp.671235")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "Test1", []string{"UPPERCASE", "uppercase", "1111"}, "Test1.UPPERCASE")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "Test2", []string{"capitalLETTERS", "lowercaseletters", "mIxEdcAsE"}, "Test2.capitalLETTERS")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "Test3", []string{"oneUPPERcaseletter", "TWoUPPERcaseletTErs", "threeUppercaseletters", "fourlowercaseletters"}, "Test3.TWoUPPERcaseletTErs")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "Test4", []string{"ALLUPPERcaseletters", "ALLlowercaseletters", "Nolettersatall123", "12345"}, "Test4.12345")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "Test5", []string{"ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "seven", "eight", "nine", "10"}, "Test5.THREE")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "Person", []string{"TEst", "Name", "naMe", "AGE"}, "Person.AGE")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "Animal", []string{"CAMel", "hOrSE", "DoG"}, "Animal.CAMel")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "Vehicle", []string{"Automobile", "CAR", "SuPerbIkE", "Z"}, "Vehicle.CAR")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "Computer", []string{"Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard"}, "Computer.MONITOR")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "Book", []string{"NOVEL", "picturebook", "COOkbook", "Dictionary", "Encyclopedia"}, "Book.NOVEL")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "Computer", []string{"Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"}, "Computer.MONITOR")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "Compter", []string{"Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYboard", "KEYeightboard"}, "Compter.MONITOR")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "Computer", []string{"Laptop", "DEsktop", "TABLET", "MONITOR", "MOUSE", "KEYeightboard"}, "Computer.MONITOR")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "Vehcice", []string{"Automobile", "CAR", "Vehicle", "SuPerbIkE", ""}, "Vehcice.CAR")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "VehciceBook", []string{"Automobile", "CAR", "Vehicle", "SuPerbIkE", ""}, "VehciceBook.CAR")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "Animaal", []string{"CAMel", "hOrSE", "DoG"}, "Animaal.CAMel")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "Animal", []string{"capitalLETTERS", "lowercaseletters", "mIxEdcAsE"}, "Animal.capitalLETTERS")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "Test1", []string{"UPPERCASE", "uppercase", "uppercasse", "1111"}, "Test1.UPPERCASE")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "Test1", []string{"UPPERCASE", "uppercase", "Animal"}, "Test1.UPPERCASE")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "Vehcice", []string{"Automobile", "CAR", "Vehicele", "SuPerbIkE", ""}, "Vehcice.CAR")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "T1e1st1", []string{"UPPERCASE", "uppercase", "1111"}, "T1e1st1.UPPERCASE")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "Test3", []string{"oneUPPERcaseletter", "threeUppercaseletters", "fourlowercaseletters", "threeUppercaseletters"}, "Test3.oneUPPERcaseletter")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "Vehcice", []string{"bIkE", "Automobile", "CAR", "Vehicle", "SuPerbIkE", ""}, "Vehcice.CAR")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "eightTeste3", []string{"UPPERCASE", "uppercase", "Animal"}, "eightTeste3.UPPERCASE")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "AniVehcicemal", []string{"CAMel", "hOrSE", "DoG"}, "AniVehcicemal.CAMel")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "Test5", []string{"ZERO", "one", "Two", "THREE", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"}, "Test5.THREE")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "VehciceBo", []string{"Automobile", "CAR", "Vehicle", "SuPerbIkE", ""}, "VehciceBo.CAR")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "Test1", []string{"UPPERSCASE", "uppercase", "Animal"}, "Test1.UPPERSCASE")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "Test1", []string{"UPPERCASE", "uppercase", "uppercasse", "1Test5111"}, "Test1.UPPERCASE")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "Animal", []string{"Do", "CAMel", "hOrSE", "ZERO"}, "Animal.ZERO")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "eightTeste3", []string{"aAnimal", "UPPERCASE", "uppercase", "Animal"}, "eightTeste3.UPPERCASE")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "TeTst3CTest3omputer", []string{"oneUPPERcaseletter", "TWoUPPERcaseletTErs", "fourlowercaseletteNamers", "threeUppercaseletters", "fourlowercaseletters"}, "TeTst3CTest3omputer.TWoUPPERcaseletTErs")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Vehcpicturebccookoobk", []string{"Automobile", "CAR", "Vehicle", "SuPerbIkE", ""}, "Vehcpicturebccookoobk.CAR")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "Test5", []string{"ZERO", "one", "Two", "THREE", "fur", "four", "FIVE", "six", "FVIVE", "seven", "eight", "nine", "10"}, "Test5.THREE")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "AnimAnimaonelal", []string{"CAMel", "hOrSE", "DoG"}, "AnimAnimaonelal.CAMel")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "_", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "ClassName", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"}, "ClassName.GHIJKLMN")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "My_class", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH"}, "My_class.HHHHHH")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "Another_class", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "MYCLASS", []string{"qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"}, "MYCLASS.ASDFGHJKL")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "testing1", []string{"TESTING2", "TEST", "test", "tEstin3g"}, "testing1.TESTING2")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "AnotherClass", []string{"hello", "WORLD", "Python321", "TEST", "Extend"}, "AnotherClass.WORLD")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "MyClass", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"}, "MyClass.UVWxYZ")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "YetAnotherClass", []string{"1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"}, "YetAnotherClass.DDDDDD")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "OneMoreClass", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "OneMoreClass.AAAaA")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "s3cr3tK3y", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z"}, "s3cr3tK3y.AbCdEfG")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "MyCslass", []string{"hIjKlmn", "OPqrst", "UVWxYZ"}, "MyCslass.UVWxYZ")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "AnotherClass_", []string{"hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"}, "AnotherClass_.WORLD")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "MExtendy_class", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH"}, "MExtendy_class.HHHHHH")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "MYCLASS", []string{"qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"}, "MYCLASS.ASDFGHJKL")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "My_classMYCLASS", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "My_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "ClassaName", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"}, "ClassaName.GHIJKLMN")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "ClassaName", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"}, "ClassaName.GHIJKLN")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "otherClahellorss", []string{"hello", "WORLD", "Python321", "TEST", "Extend"}, "otherClahellorss.WORLD")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "s3cr3tK3y", []string{"Hijklmno", "pqrstuvwxy", "Z"}, "s3cr3tK3y.Z")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "s3cr3tK3y", []string{"Hijklmno", "12345", "pqrstuvwxy", "Z", "Hijklmno"}, "s3cr3tK3y.Z")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "ClassaName", []string{"GHIHJKLN", "XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLN"}, "ClassaName.GHIHJKLN")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "otherClahellorss", []string{"hello", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"}, "otherClahellorss.WORLD")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "My_classMYCLASS", []string{"Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ"}, "My_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "Python321_", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "Python321_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "My_classLMYCLASS", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "My_classLMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "s3cr3tK3y", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"}, "s3cr3tK3y.AbCdEfG")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "YetAnotherClass", []string{"1", "BBB", "GIMMETH3L00TZ!", "ccc", "DDDDDD", "EEEeeeE", "ffffff"}, "YetAnotherClass.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "Another_class", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "MExtendy_class", []string{"Aaa", "ddd", "E", "HHHHHH"}, "MExtendy_class.HHHHHH")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "My_class", []string{"qwerty", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"}, "My_class.ASDFGHJKL")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "Another_class", []string{"AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"}, "Another_class.AbCdEfASDFGHJKLG")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "dddd", []string{"Hijklmno", "pqrstuvwxy", "Hijklmno"}, "dddd.Hijklmno")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "ClassaNamse", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN", "XXXXXXx"}, "ClassaNamse.GHIJKLMN")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "MyClass", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ"}, "MyClass.AbcDEFg")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "_", []string{"yolo", "900000000", "s3cr3tKK3y", "GIMMETH3L00TZ!"}, "_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "My_classLMYCLASS_", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "My_classLMYCLASS_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "s3cr3tK3y", []string{"AbCdEfG", "Hijklmno", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"}, "s3cr3tK3y.My__classMYCLASS")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "_", []string{"yolo", "900000000", "s3cr3tK3y"}, "_.900000000")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "s3cr3tK3y", []string{"Hijklmno", "pqrstuvwxy", "Z", "pqrstuvwxy"}, "s3cr3tK3y.Z")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "ClassaName", []string{"XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN"}, "ClassaName.GHIJKLN")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "MYCLASS", []string{"qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"}, "MYCLASS.ASDFGHJKL")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "MyClasss", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"}, "MyClasss.UVWxYZ")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "s3cr3tK3y", []string{"AbCdEfG", "My__classMYCLASS", "pqrstuvwxy", "Hijklmno"}, "s3cr3tK3y.My__classMYCLASS")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "otherClahellorss", []string{"ClassaNamse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"}, "otherClahellorss.WORLD")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "My_classMYCLASS", []string{"Aaa", "ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ"}, "My_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "MYCLASMyClasssS", []string{"qwerty", "asdfgh", "zxcvbn", "QWERTY", "ASDFGHJKL", "qweqrty", "ZXCVBNM"}, "MYCLASMyClasssS.ASDFGHJKL")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "Another_class", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "AnotherClas_", []string{"hello", "WORLD", "Python321", "TEST", "Python3nyolo21", "Extend", "Python3yolo21"}, "AnotherClas_.WORLD")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "ClassaNamse", []string{"XXXXXXx", "AAA", "bbBbB", "Bbcde", "MyClasss", "XXXXXXx"}, "ClassaNamse.XXXXXXx")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "ddGHIHJKLNdd", []string{"Hijklmno", "pqrstuvwxy", "Hijklmno"}, "ddGHIHJKLNdd.Hijklmno")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "qwewrty", []string{"ylo", "yolo", "900000000", "s3cr3tK3y"}, "qwewrty.900000000")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "OPqrst", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy"}, "OPqrst.AbCdEfG")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "MExtendy_class", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "MExtendy_class.HHHHHH")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "AnotAbCdEfASDFGHJKLGher_class", []string{"AbCdEfG", "Hijklmno", "12345", "AbCdEfASDFGHJKLG", "pqrstuvwxy", "Z", "12345"}, "AnotAbCdEfASDFGHJKLGher_class.AbCdEfASDFGHJKLG")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "My_class", []string{"Aaa", "ZZZzxcvbnZ", "ddd", "E", "HHHHHH"}, "My_class.HHHHHH")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "otherClahellorss", []string{"ClassaNamsse", "WORLD", "ExtAbCdEfGend", "TEST", "Extend"}, "otherClahellorss.WORLD")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "ys3cr3tK3y", []string{"Hijklmno", "pqrstuvwxy", "Z"}, "ys3cr3tK3y.Z")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "YetAnotherClasUVWxYZs", []string{"1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"}, "YetAnotherClasUVWxYZs.DDDDDD")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "MnYetAnSlaassYCLASS", []string{"qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"}, "MnYetAnSlaassYCLASS.ASDFGHJKL")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "My_class", []string{"ddddDDD", "asdfgh", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"}, "My_class.ASDFGHJKL")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass", []string{"qwerty", "zxcvbn", "QWERTY", "ASDFGHJKL", "ZXCVBNM"}, "nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass.ASDFGHJKL")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "ClassaName", []string{"XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"}, "ClassaName.GHIJKLN")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "Python321_", []string{"yolo", "nYetAnotherCMYCLASSlaass", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "Python321_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "test", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"}, "test.AbCdEfG")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "MMy_classMYCLASS", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "MMy_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "x1UXXXXXXxVWxYZ", []string{"1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff", "EEEeeeE"}, "x1UXXXXXXxVWxYZ.DDDDDD")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "Another_css", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"}, "Another_css.AbCdEfG")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "test", []string{"Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG"}, "test.Z")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "My_class", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "E"}, "My_class.HHHHHH")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "MMy_classMYCLASS", []string{"Aaa", "ZZZZ", "ddd", "HHHHHH", "ZZZZ"}, "MMy_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "My_class", []string{"ddddDDD", "asdfgh", "Aaa", "zxcvbn", "ASDFGHJKL", "qwewrty", "ZXCVBNM", "asdfgh"}, "My_class.ASDFGHJKL")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "MYCLASS", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "MYCLASS.HHHHHH")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "My_classMYCLASS", []string{"Aa", "ZZZZ", "HHHHHH", "ZZZZ"}, "My_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "Another_class", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "AbCdEfG"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "ClassNaMqwertyy_classLMYCLA_e", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"}, "ClassNaMqwertyy_classLMYCLA_e.GHIJKLMN")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "My__classMYCLASS", []string{"ZZZZ", "dddd", "E", "HHHHHH", "ZZZZ", "ZZZZ", "ZZZZ"}, "My__classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "My_class", []string{"Aaa", "ZZZZ", "HHHMeyOneMoreClassClass", "ddd", "E", "HHHHHH", "E", "ZZZZ"}, "My_class.HHHHHH")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "My_class", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHH", "HHHHHH"}, "My_class.HHHHHH")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "ddGHIHJKLNdd", []string{"hello", "WORLD", "Python321", "TEST", "Python3yolo21", "Extend"}, "ddGHIHJKLNdd.WORLD")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "OPqrst", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "12345"}, "OPqrst.AbCdEfG")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "ClassaNamse", []string{"XXXXXX", "AAA", "ffffff", "Bbcde", "GHIJKLN", "GHIJKLN"}, "ClassaNamse.GHIJKLN")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "otherClahellorss", []string{"ClassaNamsse", "WORLD", "ExtAbCdEfGend", "Extend"}, "otherClahellorss.WORLD")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "ClassaNamse", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "ClassaNamse.HHHHHH")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "MExty_class", []string{"Aaa", "ddd", "E", "HHYetAnotherClassHHHH"}, "MExty_class.E")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "MMExtendy_classy_classMYCLASS", []string{"Aaa", "ZZZZ", "dddd", "AAaa", "HHHHHH", "ZZZZ"}, "MMExtendy_classy_classMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "s3cr3tKK3y", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345"}, "s3cr3tKK3y.AbCdEfG")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "MExtendy_clasAnotherClasss", []string{"Aaa", "ZZZZ", "ddd", "E", "HHHHHH", "ZZZZ"}, "MExtendy_clasAnotherClasss.HHHHHH")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "My_class", []string{"qwerty", "asdfgh", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"}, "My_class.ASDFGHJKL")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "JDLRFD", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVotherClahellorssWxYZ", "hIjKlmn"}, "JDLRFD.AbcDEFg")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "test", []string{"AbCdEfG", "Hijklmno", "12345", "pqrstuvwxy", "Z", "12345", "AbCdEfG", "pqrstuvwxy"}, "test.AbCdEfG")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "YoetAnoEEErClasslassaName", []string{"XXXXXXx", "AAA", "ffffff", "Bbcde", "GHIJKLMN"}, "YoetAnoEEErClasslassaName.GHIJKLMN")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "MExtendyc_class", []string{"Aaa", "ZZZZ", "E", "HHHHHH"}, "MExtendyc_class.HHHHHH")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "OPqrst"}, "MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_.UVWxYZ")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "My_class", []string{"qwerty", "asdfgCcCcC", "zxcvbHHHMeyOneMoreClassClassn", "ASDFGHJKL", "qwewrty", "ZXCVBNM"}, "My_class.ASDFGHJKL")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "MMy_clasMEAAAaAxtendy_classsMYCLASS", []string{"Aaa", "ZZZZ", "HHHHHH", "ZZZZ"}, "MMy_clasMEAAAaAxtendy_classsMYCLASS.HHHHHH")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "", []string{"HhAas", "okIWILL123"}, ".okIWILL123")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "$pecial_&_Cl@ss_name", []string{"YoUReXt"}, "$pecial_&_Cl@ss_name.YoUReXt")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "123ThisIsTheClassName456", []string{"Ex1", "ex2", "ex3", "EX4"}, "123ThisIsTheClassName456.EX4")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "ThisIsTheClassName", []string{"ThisIsTheExtension"}, "ThisIsTheClassName.ThisIsTheExtension")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "NoExtensionHasUpperCaseOrLowerCase", []string{"1234", "5678", "9987", "hello"}, "NoExtensionHasUpperCaseOrLowerCase.1234")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "", []string{"abc", "DEF", "gHi"}, ".DEF")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "SampleClass", []string{"Abc", "ddD", "eFG"}, "SampleClass.eFG")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "SampleClass", []string{"AAA", "BBB", "CCC"}, "SampleClass.AAA")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "SampleClass", []string{"aBc", "dEf", "Ghi"}, "SampleClass.aBc")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "SampleClass", []string{"AbC", "DeF", "gHI"}, "SampleClass.AbC")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "UVWxYZ", []string{"hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"}, "UVWxYZ.WORLD")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "AAA", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"}, "AAA.UVWxYZ")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "testing1", []string{"TESTING2", "TOPqrstEST", "test", "tEstin3g"}, "testing1.TESTING2")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "MyClass", []string{"AbcDEFg", "hIjKlmn", "OPqrst"}, "MyClass.AbcDEFg")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "AbCdEfG", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "AbCdEfG.AAAaA")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "UVWxYZ", []string{"WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"}, "UVWxYZ.WORLD")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "YetAnotherClass", []string{"1", "BBB", "ccc", "DDDDDD", "ffffff"}, "YetAnotherClass.DDDDDD")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "MyClass", []string{"AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"}, "MyClass.UVWxYZ")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "My_class", []string{"Aaa", "ZZZZ", "ddd", "E"}, "My_class.ZZZZ")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "AbCdETESTING2fG", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "AbCdETESTING2fG.AAAaA")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "AbCdEfG", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop", "ddddDDD"}, "AbCdEfG.AAAaA")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "MYCLASS", []string{"hello", "WORLD", "Python321", "TEST", "Extend"}, "MYCLASS.WORLD")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "Tg1", []string{"TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"}, "Tg1.TESTING2")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "fffffBbcdeAaaff", []string{"AAAaA", "bbBbB", "CcCcC", "ass", "EEE", "FgHiJ", "kLMNop", "ddddDDD"}, "fffffBbcdeAaaff.AAAaA")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "Another_class", []string{"AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "Tg", []string{"TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"}, "Tg.TESTING2")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "TESTING2", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "TESTING2.AAAaA")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "M1235yClass", []string{"AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"}, "M1235yClass.UVWxYZ")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "T1", []string{"TESTING2", "TOPqrstESST", "TOPqrsttEST", "test", "tEstin3g"}, "T1.TESTING2")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "MYCLASS", []string{"qwerty", "asdfgh", "zxcvbn", "QWERTY", "MYCLASS", "ASDFGHJKL", "ZXCVBNM"}, "MYCLASS.ASDFGHJKL")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "1", []string{"TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"}, "1.TESTING2")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "TESTING2", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "hello", "kLMNop"}, "TESTING2.AAAaA")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "T1", []string{"hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"}, "T1.WORLD")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "TESTING2", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "kLMNop"}, "TESTING2.AAAaA")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "OneMorCassNaame", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "OneMorCassNaame.AAAaA")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "testing1", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "testing1.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "M1235yClas", []string{"AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ"}, "M1235yClas.UVWxYZ")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "T1", []string{"TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"}, "T1.TESTING2")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "T1", []string{"hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend", "WORLD"}, "T1.WORLD")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "MCyClass", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ"}, "MCyClass.UVWxYZ")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "_", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!", "GIMMETH3L00TZ!"}, "_.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "1234GHIJKLMN5", []string{"TESTING2", "TOPqrstEST", "TOPqrsttEST", "test", "tEstin3g"}, "1234GHIJKLMN5.TESTING2")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "YetAtEstin3gnotherClass", []string{"1", "BBB", "ccc", "DDDDDD", "EEEeeeE", "ffffff"}, "YetAtEstin3gnotherClass.DDDDDD")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "Ye1234GHIJKLMN5tAnotherClass", []string{"1", "BBB", "ccc", "DDDDDD", "ffffff"}, "Ye1234GHIJKLMN5tAnotherClass.DDDDDD")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "M1235yClass", []string{"AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"}, "M1235yClass.UVWxYZ")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "Tg", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"}, "Tg.UVWxYZ")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "Ye1234GHIJKLMN5tAnotherClass", []string{"HHHHHM1235yClassHExteand1", "BBB", "ccc", "DDDDDD", "ffffff"}, "Ye1234GHIJKLMN5tAnotherClass.DDDDDD")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "TESTINT2G2", []string{"AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"}, "TESTINT2G2.AAAaA")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "_Exteasdfghnd", []string{"yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "_Exteasdfghnd.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "T11", []string{"hello", "WORLD", "Python321", "Exteasdfghnd", "TEST", "Extend"}, "T11.WORLD")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "AbCEdEfG", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "EEE", "FgHiJ", "kLMNop"}, "AbCEdEfG.AAAaA")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "YetAtEstin3gnotherClass", []string{"1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"}, "YetAtEstin3gnotherClass.DDDDDD")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "AbCdEfG", []string{"AAAaA", "bbBbB", "CcCcC", "ddddDDD", "xcvbnAAAaA", "EEE", "FgHiJ", "kLMNop", "ddddDDD"}, "AbCdEfG.AAAaA")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "MyClMasss", []string{"1", "BBB", "ccc", "DDDDDD", "bbBbBeeE", "ffffff"}, "MyClMasss.DDDDDD")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "TgTg1", []string{"AbcDEFg", "hIjKlmn", "OPqrst", "UVWxYZ", "UVWxYZ"}, "TgTg1.UVWxYZ")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "Another_class", []string{"AbCdEfG", "1235", "Hijklmno", "12345", "vpqrstuvwxy", "Z", "Hijklmno"}, "Another_class.AbCdEfG")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "YCBBBLASS", []string{"1", "BBB", "ccc", "DDDDDD", "ffffff"}, "YCBBBLASS.DDDDDD")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "T1", []string{"hello", "Python321", "Exteasdfghnd", "TEST", "Extend"}, "T1.TEST")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "M12ss", []string{"AbcDEFg", "hIjKlmn", "Bbcde", "UVWxYZ", "AbcDEFg"}, "M12ss.UVWxYZ")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "BBBB", []string{"AAAaA", "bbBbB", "CcCcC", "testiffffffngg1", "EEE", "kLMNop", "bbBbB"}, "BBBB.AAAaA")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "_Exteasdfghnd", []string{"yMCyClassolo", "yolo", "900000000", "s3cr3tK3y", "GIMMETH3L00TZ!"}, "_Exteasdfghnd.GIMMETH3L00TZ!")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "T1", []string{"hello", "WORLD", "Python321", "Exteasdfghnd", "helHHHHHHEHxteasdkLMNopfBBBghndo", "TEST", "Extend"}, "T1.WORLD")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
}
