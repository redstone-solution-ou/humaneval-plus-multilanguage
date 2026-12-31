#include "solution.cpp"
#include <algorithm>
#include <any>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <optional>
#include <set>
#include <sstream>
#include <string>
#include <string_view>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <variant>
#include <vector>
#include <expected>
#include <format>
#include <print>
#include <ranges>
#include <span>

static void test_check(int c, const std::string& class_name, const std::vector<std::string>& extensions, const std::string& expected) {
    const std::string result = strongest_extension(class_name, extensions);
    if (result != expected) {
        std::cerr << "case " << c << ": got \"" << result << "\", expected \"" << expected << "\"" << std::endl;
        std::exit(1);
    }
}

static void hep_chunk_0000() {
    test_check(0, std::string("Watashi"), std::vector<std::string>{std::string("tEN"), std::string("niNE"), std::string("eIGHt8OKe")}, std::string("Watashi.eIGHt8OKe"));
    std::cout << "ok 0 HEP_OK_TOKEN" << std::endl;
    test_check(1, std::string("Boku123"), std::vector<std::string>{std::string("nani"), std::string("NazeDa"), std::string("YEs.WeCaNe"), std::string("32145tggg")}, std::string("Boku123.YEs.WeCaNe"));
    std::cout << "ok 1 HEP_OK_TOKEN" << std::endl;
    test_check(2, std::string("__YESIMHERE"), std::vector<std::string>{std::string("t"), std::string("eMptY"), std::string("nothing"), std::string("zeR00"), std::string("NuLl__"), std::string("123NoooneB321")}, std::string("__YESIMHERE.NuLl__"));
    std::cout << "ok 2 HEP_OK_TOKEN" << std::endl;
    test_check(3, std::string("K"), std::vector<std::string>{std::string("Ta"), std::string("TAR"), std::string("t234An"), std::string("cosSo")}, std::string("K.TAR"));
    std::cout << "ok 3 HEP_OK_TOKEN" << std::endl;
    test_check(4, std::string("__HAHA"), std::vector<std::string>{std::string("Tab"), std::string("123"), std::string("781345"), std::string("-_-")}, std::string("__HAHA.123"));
    std::cout << "ok 4 HEP_OK_TOKEN" << std::endl;
    test_check(5, std::string("YameRore"), std::vector<std::string>{std::string("HhAas"), std::string("okIWILL123"), std::string("WorkOut"), std::string("Fails"), std::string("-_-")}, std::string("YameRore.okIWILL123"));
    std::cout << "ok 5 HEP_OK_TOKEN" << std::endl;
    test_check(6, std::string("finNNalLLly"), std::vector<std::string>{std::string("Die"), std::string("NowW"), std::string("Wow"), std::string("WoW")}, std::string("finNNalLLly.WoW"));
    std::cout << "ok 6 HEP_OK_TOKEN" << std::endl;
    test_check(7, std::string("_"), std::vector<std::string>{std::string("Bb"), std::string("91245")}, std::string("_.Bb"));
    std::cout << "ok 7 HEP_OK_TOKEN" << std::endl;
    test_check(8, std::string("Sp"), std::vector<std::string>{std::string("671235"), std::string("Bb")}, std::string("Sp.671235"));
    std::cout << "ok 8 HEP_OK_TOKEN" << std::endl;
    test_check(9, std::string("Test1"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("1111")}, std::string("Test1.UPPERCASE"));
    std::cout << "ok 9 HEP_OK_TOKEN" << std::endl;
    test_check(10, std::string("Test2"), std::vector<std::string>{std::string("capitalLETTERS"), std::string("lowercaseletters"), std::string("mIxEdcAsE")}, std::string("Test2.capitalLETTERS"));
    std::cout << "ok 10 HEP_OK_TOKEN" << std::endl;
    test_check(11, std::string("Test3"), std::vector<std::string>{std::string("oneUPPERcaseletter"), std::string("TWoUPPERcaseletTErs"), std::string("threeUppercaseletters"), std::string("fourlowercaseletters")}, std::string("Test3.TWoUPPERcaseletTErs"));
    std::cout << "ok 11 HEP_OK_TOKEN" << std::endl;
    test_check(12, std::string("Test4"), std::vector<std::string>{std::string("ALLUPPERcaseletters"), std::string("ALLlowercaseletters"), std::string("Nolettersatall123"), std::string("12345")}, std::string("Test4.12345"));
    std::cout << "ok 12 HEP_OK_TOKEN" << std::endl;
    test_check(13, std::string("Test5"), std::vector<std::string>{std::string("ZERO"), std::string("one"), std::string("Two"), std::string("THREE"), std::string("four"), std::string("FIVE"), std::string("six"), std::string("seven"), std::string("eight"), std::string("nine"), std::string("10")}, std::string("Test5.THREE"));
    std::cout << "ok 13 HEP_OK_TOKEN" << std::endl;
    test_check(14, std::string("Person"), std::vector<std::string>{std::string("TEst"), std::string("Name"), std::string("naMe"), std::string("AGE")}, std::string("Person.AGE"));
    std::cout << "ok 14 HEP_OK_TOKEN" << std::endl;
    test_check(15, std::string("Animal"), std::vector<std::string>{std::string("CAMel"), std::string("hOrSE"), std::string("DoG")}, std::string("Animal.CAMel"));
    std::cout << "ok 15 HEP_OK_TOKEN" << std::endl;
    test_check(16, std::string("Vehicle"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("SuPerbIkE"), std::string("Z")}, std::string("Vehicle.CAR"));
    std::cout << "ok 16 HEP_OK_TOKEN" << std::endl;
    test_check(17, std::string("Computer"), std::vector<std::string>{std::string("Laptop"), std::string("DEsktop"), std::string("TABLET"), std::string("MONITOR"), std::string("MOUSE"), std::string("KEYboard")}, std::string("Computer.MONITOR"));
    std::cout << "ok 17 HEP_OK_TOKEN" << std::endl;
    test_check(18, std::string("Book"), std::vector<std::string>{std::string("NOVEL"), std::string("picturebook"), std::string("COOkbook"), std::string("Dictionary"), std::string("Encyclopedia")}, std::string("Book.NOVEL"));
    std::cout << "ok 18 HEP_OK_TOKEN" << std::endl;
    test_check(19, std::string("Computer"), std::vector<std::string>{std::string("Laptop"), std::string("DEsktop"), std::string("TABLET"), std::string("MONITOR"), std::string("MOUSE"), std::string("KEYboard"), std::string("KEYeightboard")}, std::string("Computer.MONITOR"));
    std::cout << "ok 19 HEP_OK_TOKEN" << std::endl;
    test_check(20, std::string("Compter"), std::vector<std::string>{std::string("Laptop"), std::string("DEsktop"), std::string("TABLET"), std::string("MONITOR"), std::string("MOUSE"), std::string("KEYboard"), std::string("KEYeightboard")}, std::string("Compter.MONITOR"));
    std::cout << "ok 20 HEP_OK_TOKEN" << std::endl;
    test_check(21, std::string("Computer"), std::vector<std::string>{std::string("Laptop"), std::string("DEsktop"), std::string("TABLET"), std::string("MONITOR"), std::string("MOUSE"), std::string("KEYeightboard")}, std::string("Computer.MONITOR"));
    std::cout << "ok 21 HEP_OK_TOKEN" << std::endl;
    test_check(22, std::string("Vehcice"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("Vehicle"), std::string("SuPerbIkE"), std::string("")}, std::string("Vehcice.CAR"));
    std::cout << "ok 22 HEP_OK_TOKEN" << std::endl;
    test_check(23, std::string("VehciceBook"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("Vehicle"), std::string("SuPerbIkE"), std::string("")}, std::string("VehciceBook.CAR"));
    std::cout << "ok 23 HEP_OK_TOKEN" << std::endl;
    test_check(24, std::string("Animaal"), std::vector<std::string>{std::string("CAMel"), std::string("hOrSE"), std::string("DoG")}, std::string("Animaal.CAMel"));
    std::cout << "ok 24 HEP_OK_TOKEN" << std::endl;
    test_check(25, std::string("Animal"), std::vector<std::string>{std::string("capitalLETTERS"), std::string("lowercaseletters"), std::string("mIxEdcAsE")}, std::string("Animal.capitalLETTERS"));
    std::cout << "ok 25 HEP_OK_TOKEN" << std::endl;
    test_check(26, std::string("Test1"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("uppercasse"), std::string("1111")}, std::string("Test1.UPPERCASE"));
    std::cout << "ok 26 HEP_OK_TOKEN" << std::endl;
    test_check(27, std::string("Test1"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("Animal")}, std::string("Test1.UPPERCASE"));
    std::cout << "ok 27 HEP_OK_TOKEN" << std::endl;
    test_check(28, std::string("Vehcice"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("Vehicele"), std::string("SuPerbIkE"), std::string("")}, std::string("Vehcice.CAR"));
    std::cout << "ok 28 HEP_OK_TOKEN" << std::endl;
    test_check(29, std::string("T1e1st1"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("1111")}, std::string("T1e1st1.UPPERCASE"));
    std::cout << "ok 29 HEP_OK_TOKEN" << std::endl;
    test_check(30, std::string("Test3"), std::vector<std::string>{std::string("oneUPPERcaseletter"), std::string("threeUppercaseletters"), std::string("fourlowercaseletters"), std::string("threeUppercaseletters")}, std::string("Test3.oneUPPERcaseletter"));
    std::cout << "ok 30 HEP_OK_TOKEN" << std::endl;
    test_check(31, std::string("Vehcice"), std::vector<std::string>{std::string("bIkE"), std::string("Automobile"), std::string("CAR"), std::string("Vehicle"), std::string("SuPerbIkE"), std::string("")}, std::string("Vehcice.CAR"));
    std::cout << "ok 31 HEP_OK_TOKEN" << std::endl;
    test_check(32, std::string("eightTeste3"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("Animal")}, std::string("eightTeste3.UPPERCASE"));
    std::cout << "ok 32 HEP_OK_TOKEN" << std::endl;
    test_check(33, std::string("AniVehcicemal"), std::vector<std::string>{std::string("CAMel"), std::string("hOrSE"), std::string("DoG")}, std::string("AniVehcicemal.CAMel"));
    std::cout << "ok 33 HEP_OK_TOKEN" << std::endl;
    test_check(34, std::string("Test5"), std::vector<std::string>{std::string("ZERO"), std::string("one"), std::string("Two"), std::string("THREE"), std::string("four"), std::string("FIVE"), std::string("six"), std::string("FVIVE"), std::string("seven"), std::string("eight"), std::string("nine"), std::string("10")}, std::string("Test5.THREE"));
    std::cout << "ok 34 HEP_OK_TOKEN" << std::endl;
    test_check(35, std::string("VehciceBo"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("Vehicle"), std::string("SuPerbIkE"), std::string("")}, std::string("VehciceBo.CAR"));
    std::cout << "ok 35 HEP_OK_TOKEN" << std::endl;
    test_check(36, std::string("Test1"), std::vector<std::string>{std::string("UPPERSCASE"), std::string("uppercase"), std::string("Animal")}, std::string("Test1.UPPERSCASE"));
    std::cout << "ok 36 HEP_OK_TOKEN" << std::endl;
    test_check(37, std::string("Test1"), std::vector<std::string>{std::string("UPPERCASE"), std::string("uppercase"), std::string("uppercasse"), std::string("1Test5111")}, std::string("Test1.UPPERCASE"));
    std::cout << "ok 37 HEP_OK_TOKEN" << std::endl;
    test_check(38, std::string("Animal"), std::vector<std::string>{std::string("Do"), std::string("CAMel"), std::string("hOrSE"), std::string("ZERO")}, std::string("Animal.ZERO"));
    std::cout << "ok 38 HEP_OK_TOKEN" << std::endl;
    test_check(39, std::string("eightTeste3"), std::vector<std::string>{std::string("aAnimal"), std::string("UPPERCASE"), std::string("uppercase"), std::string("Animal")}, std::string("eightTeste3.UPPERCASE"));
    std::cout << "ok 39 HEP_OK_TOKEN" << std::endl;
    test_check(40, std::string("TeTst3CTest3omputer"), std::vector<std::string>{std::string("oneUPPERcaseletter"), std::string("TWoUPPERcaseletTErs"), std::string("fourlowercaseletteNamers"), std::string("threeUppercaseletters"), std::string("fourlowercaseletters")}, std::string("TeTst3CTest3omputer.TWoUPPERcaseletTErs"));
    std::cout << "ok 40 HEP_OK_TOKEN" << std::endl;
    test_check(41, std::string("Vehcpicturebccookoobk"), std::vector<std::string>{std::string("Automobile"), std::string("CAR"), std::string("Vehicle"), std::string("SuPerbIkE"), std::string("")}, std::string("Vehcpicturebccookoobk.CAR"));
    std::cout << "ok 41 HEP_OK_TOKEN" << std::endl;
    test_check(42, std::string("Test5"), std::vector<std::string>{std::string("ZERO"), std::string("one"), std::string("Two"), std::string("THREE"), std::string("fur"), std::string("four"), std::string("FIVE"), std::string("six"), std::string("FVIVE"), std::string("seven"), std::string("eight"), std::string("nine"), std::string("10")}, std::string("Test5.THREE"));
    std::cout << "ok 42 HEP_OK_TOKEN" << std::endl;
    test_check(43, std::string("AnimAnimaonelal"), std::vector<std::string>{std::string("CAMel"), std::string("hOrSE"), std::string("DoG")}, std::string("AnimAnimaonelal.CAMel"));
    std::cout << "ok 43 HEP_OK_TOKEN" << std::endl;
    test_check(44, std::string("_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("_.GIMMETH3L00TZ!"));
    std::cout << "ok 44 HEP_OK_TOKEN" << std::endl;
    test_check(45, std::string("ClassName"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLMN")}, std::string("ClassName.GHIJKLMN"));
    std::cout << "ok 45 HEP_OK_TOKEN" << std::endl;
    test_check(46, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH")}, std::string("My_class.HHHHHH"));
    std::cout << "ok 46 HEP_OK_TOKEN" << std::endl;
    test_check(47, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 47 HEP_OK_TOKEN" << std::endl;
    test_check(48, std::string("MYCLASS"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("ZXCVBNM")}, std::string("MYCLASS.ASDFGHJKL"));
    std::cout << "ok 48 HEP_OK_TOKEN" << std::endl;
    test_check(49, std::string("testing1"), std::vector<std::string>{std::string("TESTING2"), std::string("TEST"), std::string("test"), std::string("tEstin3g")}, std::string("testing1.TESTING2"));
    std::cout << "ok 49 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0001() {
    test_check(50, std::string("AnotherClass"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Extend")}, std::string("AnotherClass.WORLD"));
    std::cout << "ok 50 HEP_OK_TOKEN" << std::endl;
    test_check(51, std::string("MyClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ")}, std::string("MyClass.UVWxYZ"));
    std::cout << "ok 51 HEP_OK_TOKEN" << std::endl;
    test_check(52, std::string("YetAnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("EEEeeeE"), std::string("ffffff")}, std::string("YetAnotherClass.DDDDDD"));
    std::cout << "ok 52 HEP_OK_TOKEN" << std::endl;
    test_check(53, std::string("OneMoreClass"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("OneMoreClass.AAAaA"));
    std::cout << "ok 53 HEP_OK_TOKEN" << std::endl;
    test_check(54, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z")}, std::string("s3cr3tK3y.AbCdEfG"));
    std::cout << "ok 54 HEP_OK_TOKEN" << std::endl;
    test_check(55, std::string("MyCslass"), std::vector<std::string>{std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ")}, std::string("MyCslass.UVWxYZ"));
    std::cout << "ok 55 HEP_OK_TOKEN" << std::endl;
    test_check(56, std::string("AnotherClass_"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Python3yolo21"), std::string("Extend")}, std::string("AnotherClass_.WORLD"));
    std::cout << "ok 56 HEP_OK_TOKEN" << std::endl;
    test_check(57, std::string("MExtendy_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH")}, std::string("MExtendy_class.HHHHHH"));
    std::cout << "ok 57 HEP_OK_TOKEN" << std::endl;
    test_check(58, std::string("MYCLASS"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("qweqrty"), std::string("ZXCVBNM")}, std::string("MYCLASS.ASDFGHJKL"));
    std::cout << "ok 58 HEP_OK_TOKEN" << std::endl;
    test_check(59, std::string("My_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("My_classMYCLASS.HHHHHH"));
    std::cout << "ok 59 HEP_OK_TOKEN" << std::endl;
    test_check(60, std::string("ClassaName"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLMN")}, std::string("ClassaName.GHIJKLMN"));
    std::cout << "ok 60 HEP_OK_TOKEN" << std::endl;
    test_check(61, std::string("ClassaName"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLN")}, std::string("ClassaName.GHIJKLN"));
    std::cout << "ok 61 HEP_OK_TOKEN" << std::endl;
    test_check(62, std::string("otherClahellorss"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Extend")}, std::string("otherClahellorss.WORLD"));
    std::cout << "ok 62 HEP_OK_TOKEN" << std::endl;
    test_check(63, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("Hijklmno"), std::string("pqrstuvwxy"), std::string("Z")}, std::string("s3cr3tK3y.Z"));
    std::cout << "ok 63 HEP_OK_TOKEN" << std::endl;
    test_check(64, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("Hijklmno")}, std::string("s3cr3tK3y.Z"));
    std::cout << "ok 64 HEP_OK_TOKEN" << std::endl;
    test_check(65, std::string("ClassaName"), std::vector<std::string>{std::string("GHIHJKLN"), std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLN")}, std::string("ClassaName.GHIHJKLN"));
    std::cout << "ok 65 HEP_OK_TOKEN" << std::endl;
    test_check(66, std::string("otherClahellorss"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("ExtAbCdEfGend"), std::string("TEST"), std::string("Extend")}, std::string("otherClahellorss.WORLD"));
    std::cout << "ok 66 HEP_OK_TOKEN" << std::endl;
    test_check(67, std::string("My_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("dddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("My_classMYCLASS.HHHHHH"));
    std::cout << "ok 67 HEP_OK_TOKEN" << std::endl;
    test_check(68, std::string("Python321_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("Python321_.GIMMETH3L00TZ!"));
    std::cout << "ok 68 HEP_OK_TOKEN" << std::endl;
    test_check(69, std::string("My_classLMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("My_classLMYCLASS.HHHHHH"));
    std::cout << "ok 69 HEP_OK_TOKEN" << std::endl;
    test_check(70, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy")}, std::string("s3cr3tK3y.AbCdEfG"));
    std::cout << "ok 70 HEP_OK_TOKEN" << std::endl;
    test_check(71, std::string("YetAnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("GIMMETH3L00TZ!"), std::string("ccc"), std::string("DDDDDD"), std::string("EEEeeeE"), std::string("ffffff")}, std::string("YetAnotherClass.GIMMETH3L00TZ!"));
    std::cout << "ok 71 HEP_OK_TOKEN" << std::endl;
    test_check(72, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 72 HEP_OK_TOKEN" << std::endl;
    test_check(73, std::string("MExtendy_class"), std::vector<std::string>{std::string("Aaa"), std::string("ddd"), std::string("E"), std::string("HHHHHH")}, std::string("MExtendy_class.HHHHHH"));
    std::cout << "ok 73 HEP_OK_TOKEN" << std::endl;
    test_check(74, std::string("My_class"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbn"), std::string("ASDFGHJKL"), std::string("qwewrty"), std::string("ZXCVBNM")}, std::string("My_class.ASDFGHJKL"));
    std::cout << "ok 74 HEP_OK_TOKEN" << std::endl;
    test_check(75, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("AbCdEfASDFGHJKLG"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345")}, std::string("Another_class.AbCdEfASDFGHJKLG"));
    std::cout << "ok 75 HEP_OK_TOKEN" << std::endl;
    test_check(76, std::string("dddd"), std::vector<std::string>{std::string("Hijklmno"), std::string("pqrstuvwxy"), std::string("Hijklmno")}, std::string("dddd.Hijklmno"));
    std::cout << "ok 76 HEP_OK_TOKEN" << std::endl;
    test_check(77, std::string("ClassaNamse"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLMN"), std::string("XXXXXXx")}, std::string("ClassaNamse.GHIJKLMN"));
    std::cout << "ok 77 HEP_OK_TOKEN" << std::endl;
    test_check(78, std::string("MyClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVotherClahellorssWxYZ")}, std::string("MyClass.AbcDEFg"));
    std::cout << "ok 78 HEP_OK_TOKEN" << std::endl;
    test_check(79, std::string("_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tKK3y"), std::string("GIMMETH3L00TZ!")}, std::string("_.GIMMETH3L00TZ!"));
    std::cout << "ok 79 HEP_OK_TOKEN" << std::endl;
    test_check(80, std::string("My_classLMYCLASS_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("My_classLMYCLASS_.GIMMETH3L00TZ!"));
    std::cout << "ok 80 HEP_OK_TOKEN" << std::endl;
    test_check(81, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("My__classMYCLASS"), std::string("pqrstuvwxy"), std::string("Hijklmno")}, std::string("s3cr3tK3y.My__classMYCLASS"));
    std::cout << "ok 81 HEP_OK_TOKEN" << std::endl;
    test_check(82, std::string("_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y")}, std::string("_.900000000"));
    std::cout << "ok 82 HEP_OK_TOKEN" << std::endl;
    test_check(83, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("Hijklmno"), std::string("pqrstuvwxy"), std::string("Z"), std::string("pqrstuvwxy")}, std::string("s3cr3tK3y.Z"));
    std::cout << "ok 83 HEP_OK_TOKEN" << std::endl;
    test_check(84, std::string("ClassaName"), std::vector<std::string>{std::string("XXXXXX"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLN")}, std::string("ClassaName.GHIJKLN"));
    std::cout << "ok 84 HEP_OK_TOKEN" << std::endl;
    test_check(85, std::string("MYCLASS"), std::vector<std::string>{std::string("qwerty"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("ZXCVBNM")}, std::string("MYCLASS.ASDFGHJKL"));
    std::cout << "ok 85 HEP_OK_TOKEN" << std::endl;
    test_check(86, std::string("MyClasss"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ")}, std::string("MyClasss.UVWxYZ"));
    std::cout << "ok 86 HEP_OK_TOKEN" << std::endl;
    test_check(87, std::string("s3cr3tK3y"), std::vector<std::string>{std::string("AbCdEfG"), std::string("My__classMYCLASS"), std::string("pqrstuvwxy"), std::string("Hijklmno")}, std::string("s3cr3tK3y.My__classMYCLASS"));
    std::cout << "ok 87 HEP_OK_TOKEN" << std::endl;
    test_check(88, std::string("otherClahellorss"), std::vector<std::string>{std::string("ClassaNamse"), std::string("WORLD"), std::string("ExtAbCdEfGend"), std::string("TEST"), std::string("Extend")}, std::string("otherClahellorss.WORLD"));
    std::cout << "ok 88 HEP_OK_TOKEN" << std::endl;
    test_check(89, std::string("My_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("dddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ"), std::string("ZZZZ")}, std::string("My_classMYCLASS.HHHHHH"));
    std::cout << "ok 89 HEP_OK_TOKEN" << std::endl;
    test_check(90, std::string("MYCLASMyClasssS"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("qweqrty"), std::string("ZXCVBNM")}, std::string("MYCLASMyClasssS.ASDFGHJKL"));
    std::cout << "ok 90 HEP_OK_TOKEN" << std::endl;
    test_check(91, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345"), std::string("AbCdEfG")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 91 HEP_OK_TOKEN" << std::endl;
    test_check(92, std::string("AnotherClas_"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Python3nyolo21"), std::string("Extend"), std::string("Python3yolo21")}, std::string("AnotherClas_.WORLD"));
    std::cout << "ok 92 HEP_OK_TOKEN" << std::endl;
    test_check(93, std::string("ClassaNamse"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("bbBbB"), std::string("Bbcde"), std::string("MyClasss"), std::string("XXXXXXx")}, std::string("ClassaNamse.XXXXXXx"));
    std::cout << "ok 93 HEP_OK_TOKEN" << std::endl;
    test_check(94, std::string("ddGHIHJKLNdd"), std::vector<std::string>{std::string("Hijklmno"), std::string("pqrstuvwxy"), std::string("Hijklmno")}, std::string("ddGHIHJKLNdd.Hijklmno"));
    std::cout << "ok 94 HEP_OK_TOKEN" << std::endl;
    test_check(95, std::string("qwewrty"), std::vector<std::string>{std::string("ylo"), std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y")}, std::string("qwewrty.900000000"));
    std::cout << "ok 95 HEP_OK_TOKEN" << std::endl;
    test_check(96, std::string("OPqrst"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy")}, std::string("OPqrst.AbCdEfG"));
    std::cout << "ok 96 HEP_OK_TOKEN" << std::endl;
    test_check(97, std::string("MExtendy_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MExtendy_class.HHHHHH"));
    std::cout << "ok 97 HEP_OK_TOKEN" << std::endl;
    test_check(98, std::string("AnotAbCdEfASDFGHJKLGher_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("AbCdEfASDFGHJKLG"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345")}, std::string("AnotAbCdEfASDFGHJKLGher_class.AbCdEfASDFGHJKLG"));
    std::cout << "ok 98 HEP_OK_TOKEN" << std::endl;
    test_check(99, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZzxcvbnZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH")}, std::string("My_class.HHHHHH"));
    std::cout << "ok 99 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0002() {
    test_check(100, std::string("otherClahellorss"), std::vector<std::string>{std::string("ClassaNamsse"), std::string("WORLD"), std::string("ExtAbCdEfGend"), std::string("TEST"), std::string("Extend")}, std::string("otherClahellorss.WORLD"));
    std::cout << "ok 100 HEP_OK_TOKEN" << std::endl;
    test_check(101, std::string("ys3cr3tK3y"), std::vector<std::string>{std::string("Hijklmno"), std::string("pqrstuvwxy"), std::string("Z")}, std::string("ys3cr3tK3y.Z"));
    std::cout << "ok 101 HEP_OK_TOKEN" << std::endl;
    test_check(102, std::string("YetAnotherClasUVWxYZs"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("EEEeeeE"), std::string("ffffff"), std::string("EEEeeeE")}, std::string("YetAnotherClasUVWxYZs.DDDDDD"));
    std::cout << "ok 102 HEP_OK_TOKEN" << std::endl;
    test_check(103, std::string("MnYetAnSlaassYCLASS"), std::vector<std::string>{std::string("qwerty"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("ZXCVBNM")}, std::string("MnYetAnSlaassYCLASS.ASDFGHJKL"));
    std::cout << "ok 103 HEP_OK_TOKEN" << std::endl;
    test_check(104, std::string("My_class"), std::vector<std::string>{std::string("ddddDDD"), std::string("asdfgh"), std::string("zxcvbn"), std::string("ASDFGHJKL"), std::string("qwewrty"), std::string("ZXCVBNM"), std::string("asdfgh")}, std::string("My_class.ASDFGHJKL"));
    std::cout << "ok 104 HEP_OK_TOKEN" << std::endl;
    test_check(105, std::string("nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass"), std::vector<std::string>{std::string("qwerty"), std::string("zxcvbn"), std::string("QWERTY"), std::string("ASDFGHJKL"), std::string("ZXCVBNM")}, std::string("nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass.ASDFGHJKL"));
    std::cout << "ok 105 HEP_OK_TOKEN" << std::endl;
    test_check(106, std::string("ClassaName"), std::vector<std::string>{std::string("XXXXXX"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLN"), std::string("GHIJKLN")}, std::string("ClassaName.GHIJKLN"));
    std::cout << "ok 106 HEP_OK_TOKEN" << std::endl;
    test_check(107, std::string("Python321_"), std::vector<std::string>{std::string("yolo"), std::string("nYetAnotherCMYCLASSlaass"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("Python321_.GIMMETH3L00TZ!"));
    std::cout << "ok 107 HEP_OK_TOKEN" << std::endl;
    test_check(108, std::string("test"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345"), std::string("AbCdEfG")}, std::string("test.AbCdEfG"));
    std::cout << "ok 108 HEP_OK_TOKEN" << std::endl;
    test_check(109, std::string("MMy_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MMy_classMYCLASS.HHHHHH"));
    std::cout << "ok 109 HEP_OK_TOKEN" << std::endl;
    test_check(110, std::string("x1UXXXXXXxVWxYZ"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("EEEeeeE"), std::string("ffffff"), std::string("EEEeeeE")}, std::string("x1UXXXXXXxVWxYZ.DDDDDD"));
    std::cout << "ok 110 HEP_OK_TOKEN" << std::endl;
    test_check(111, std::string("Another_css"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345")}, std::string("Another_css.AbCdEfG"));
    std::cout << "ok 111 HEP_OK_TOKEN" << std::endl;
    test_check(112, std::string("test"), std::vector<std::string>{std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345"), std::string("AbCdEfG")}, std::string("test.Z"));
    std::cout << "ok 112 HEP_OK_TOKEN" << std::endl;
    test_check(113, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("E")}, std::string("My_class.HHHHHH"));
    std::cout << "ok 113 HEP_OK_TOKEN" << std::endl;
    test_check(114, std::string("MMy_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MMy_classMYCLASS.HHHHHH"));
    std::cout << "ok 114 HEP_OK_TOKEN" << std::endl;
    test_check(115, std::string("My_class"), std::vector<std::string>{std::string("ddddDDD"), std::string("asdfgh"), std::string("Aaa"), std::string("zxcvbn"), std::string("ASDFGHJKL"), std::string("qwewrty"), std::string("ZXCVBNM"), std::string("asdfgh")}, std::string("My_class.ASDFGHJKL"));
    std::cout << "ok 115 HEP_OK_TOKEN" << std::endl;
    test_check(116, std::string("MYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MYCLASS.HHHHHH"));
    std::cout << "ok 116 HEP_OK_TOKEN" << std::endl;
    test_check(117, std::string("My_classMYCLASS"), std::vector<std::string>{std::string("Aa"), std::string("ZZZZ"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("My_classMYCLASS.HHHHHH"));
    std::cout << "ok 117 HEP_OK_TOKEN" << std::endl;
    test_check(118, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("AbCdEfG")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 118 HEP_OK_TOKEN" << std::endl;
    test_check(119, std::string("ClassNaMqwertyy_classLMYCLA_e"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLMN")}, std::string("ClassNaMqwertyy_classLMYCLA_e.GHIJKLMN"));
    std::cout << "ok 119 HEP_OK_TOKEN" << std::endl;
    test_check(120, std::string("My__classMYCLASS"), std::vector<std::string>{std::string("ZZZZ"), std::string("dddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ"), std::string("ZZZZ"), std::string("ZZZZ")}, std::string("My__classMYCLASS.HHHHHH"));
    std::cout << "ok 120 HEP_OK_TOKEN" << std::endl;
    test_check(121, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("HHHMeyOneMoreClassClass"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("E"), std::string("ZZZZ")}, std::string("My_class.HHHHHH"));
    std::cout << "ok 121 HEP_OK_TOKEN" << std::endl;
    test_check(122, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHH"), std::string("HHHHHH")}, std::string("My_class.HHHHHH"));
    std::cout << "ok 122 HEP_OK_TOKEN" << std::endl;
    test_check(123, std::string("ddGHIHJKLNdd"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Python3yolo21"), std::string("Extend")}, std::string("ddGHIHJKLNdd.WORLD"));
    std::cout << "ok 123 HEP_OK_TOKEN" << std::endl;
    test_check(124, std::string("OPqrst"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("12345")}, std::string("OPqrst.AbCdEfG"));
    std::cout << "ok 124 HEP_OK_TOKEN" << std::endl;
    test_check(125, std::string("ClassaNamse"), std::vector<std::string>{std::string("XXXXXX"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLN"), std::string("GHIJKLN")}, std::string("ClassaNamse.GHIJKLN"));
    std::cout << "ok 125 HEP_OK_TOKEN" << std::endl;
    test_check(126, std::string("otherClahellorss"), std::vector<std::string>{std::string("ClassaNamsse"), std::string("WORLD"), std::string("ExtAbCdEfGend"), std::string("Extend")}, std::string("otherClahellorss.WORLD"));
    std::cout << "ok 126 HEP_OK_TOKEN" << std::endl;
    test_check(127, std::string("ClassaNamse"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("ClassaNamse.HHHHHH"));
    std::cout << "ok 127 HEP_OK_TOKEN" << std::endl;
    test_check(128, std::string("MExty_class"), std::vector<std::string>{std::string("Aaa"), std::string("ddd"), std::string("E"), std::string("HHYetAnotherClassHHHH")}, std::string("MExty_class.E"));
    std::cout << "ok 128 HEP_OK_TOKEN" << std::endl;
    test_check(129, std::string("MMExtendy_classy_classMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("dddd"), std::string("AAaa"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MMExtendy_classy_classMYCLASS.HHHHHH"));
    std::cout << "ok 129 HEP_OK_TOKEN" << std::endl;
    test_check(130, std::string("s3cr3tKK3y"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345")}, std::string("s3cr3tKK3y.AbCdEfG"));
    std::cout << "ok 130 HEP_OK_TOKEN" << std::endl;
    test_check(131, std::string("MExtendy_clasAnotherClasss"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MExtendy_clasAnotherClasss.HHHHHH"));
    std::cout << "ok 131 HEP_OK_TOKEN" << std::endl;
    test_check(132, std::string("My_class"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbHHHMeyOneMoreClassClassn"), std::string("ASDFGHJKL"), std::string("qwewrty"), std::string("ZXCVBNM")}, std::string("My_class.ASDFGHJKL"));
    std::cout << "ok 132 HEP_OK_TOKEN" << std::endl;
    test_check(133, std::string("JDLRFD"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVotherClahellorssWxYZ"), std::string("hIjKlmn")}, std::string("JDLRFD.AbcDEFg"));
    std::cout << "ok 133 HEP_OK_TOKEN" << std::endl;
    test_check(134, std::string("test"), std::vector<std::string>{std::string("AbCdEfG"), std::string("Hijklmno"), std::string("12345"), std::string("pqrstuvwxy"), std::string("Z"), std::string("12345"), std::string("AbCdEfG"), std::string("pqrstuvwxy")}, std::string("test.AbCdEfG"));
    std::cout << "ok 134 HEP_OK_TOKEN" << std::endl;
    test_check(135, std::string("My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass.GIMMETH3L00TZ!"));
    std::cout << "ok 135 HEP_OK_TOKEN" << std::endl;
    test_check(136, std::string("YoetAnoEEErClasslassaName"), std::vector<std::string>{std::string("XXXXXXx"), std::string("AAA"), std::string("ffffff"), std::string("Bbcde"), std::string("GHIJKLMN")}, std::string("YoetAnoEEErClasslassaName.GHIJKLMN"));
    std::cout << "ok 136 HEP_OK_TOKEN" << std::endl;
    test_check(137, std::string("MExtendyc_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("E"), std::string("HHHHHH")}, std::string("MExtendyc_class.HHHHHH"));
    std::cout << "ok 137 HEP_OK_TOKEN" << std::endl;
    test_check(138, std::string("MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ"), std::string("OPqrst")}, std::string("MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_.UVWxYZ"));
    std::cout << "ok 138 HEP_OK_TOKEN" << std::endl;
    test_check(139, std::string("My_class"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgCcCcC"), std::string("zxcvbHHHMeyOneMoreClassClassn"), std::string("ASDFGHJKL"), std::string("qwewrty"), std::string("ZXCVBNM")}, std::string("My_class.ASDFGHJKL"));
    std::cout << "ok 139 HEP_OK_TOKEN" << std::endl;
    test_check(140, std::string("MMy_clasMEAAAaAxtendy_classsMYCLASS"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("HHHHHH"), std::string("ZZZZ")}, std::string("MMy_clasMEAAAaAxtendy_classsMYCLASS.HHHHHH"));
    std::cout << "ok 140 HEP_OK_TOKEN" << std::endl;
    test_check(141, std::string(""), std::vector<std::string>{std::string("HhAas"), std::string("okIWILL123")}, std::string(".okIWILL123"));
    std::cout << "ok 141 HEP_OK_TOKEN" << std::endl;
    test_check(142, std::string("$pecial_&_Cl@ss_name"), std::vector<std::string>{std::string("YoUReXt")}, std::string("$pecial_&_Cl@ss_name.YoUReXt"));
    std::cout << "ok 142 HEP_OK_TOKEN" << std::endl;
    test_check(143, std::string("123ThisIsTheClassName456"), std::vector<std::string>{std::string("Ex1"), std::string("ex2"), std::string("ex3"), std::string("EX4")}, std::string("123ThisIsTheClassName456.EX4"));
    std::cout << "ok 143 HEP_OK_TOKEN" << std::endl;
    test_check(144, std::string("ThisIsTheClassName"), std::vector<std::string>{std::string("ThisIsTheExtension")}, std::string("ThisIsTheClassName.ThisIsTheExtension"));
    std::cout << "ok 144 HEP_OK_TOKEN" << std::endl;
    test_check(145, std::string("NoExtensionHasUpperCaseOrLowerCase"), std::vector<std::string>{std::string("1234"), std::string("5678"), std::string("9987"), std::string("hello")}, std::string("NoExtensionHasUpperCaseOrLowerCase.1234"));
    std::cout << "ok 145 HEP_OK_TOKEN" << std::endl;
    test_check(146, std::string(""), std::vector<std::string>{std::string("abc"), std::string("DEF"), std::string("gHi")}, std::string(".DEF"));
    std::cout << "ok 146 HEP_OK_TOKEN" << std::endl;
    test_check(147, std::string("SampleClass"), std::vector<std::string>{std::string("Abc"), std::string("ddD"), std::string("eFG")}, std::string("SampleClass.eFG"));
    std::cout << "ok 147 HEP_OK_TOKEN" << std::endl;
    test_check(148, std::string("SampleClass"), std::vector<std::string>{std::string("AAA"), std::string("BBB"), std::string("CCC")}, std::string("SampleClass.AAA"));
    std::cout << "ok 148 HEP_OK_TOKEN" << std::endl;
    test_check(149, std::string("SampleClass"), std::vector<std::string>{std::string("aBc"), std::string("dEf"), std::string("Ghi")}, std::string("SampleClass.aBc"));
    std::cout << "ok 149 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0003() {
    test_check(150, std::string("SampleClass"), std::vector<std::string>{std::string("AbC"), std::string("DeF"), std::string("gHI")}, std::string("SampleClass.AbC"));
    std::cout << "ok 150 HEP_OK_TOKEN" << std::endl;
    test_check(151, std::string("UVWxYZ"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend")}, std::string("UVWxYZ.WORLD"));
    std::cout << "ok 151 HEP_OK_TOKEN" << std::endl;
    test_check(152, std::string("AAA"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ")}, std::string("AAA.UVWxYZ"));
    std::cout << "ok 152 HEP_OK_TOKEN" << std::endl;
    test_check(153, std::string("testing1"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("test"), std::string("tEstin3g")}, std::string("testing1.TESTING2"));
    std::cout << "ok 153 HEP_OK_TOKEN" << std::endl;
    test_check(154, std::string("MyClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst")}, std::string("MyClass.AbcDEFg"));
    std::cout << "ok 154 HEP_OK_TOKEN" << std::endl;
    test_check(155, std::string("AbCdEfG"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("AbCdEfG.AAAaA"));
    std::cout << "ok 155 HEP_OK_TOKEN" << std::endl;
    test_check(156, std::string("UVWxYZ"), std::vector<std::string>{std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend")}, std::string("UVWxYZ.WORLD"));
    std::cout << "ok 156 HEP_OK_TOKEN" << std::endl;
    test_check(157, std::string("YetAnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("ffffff")}, std::string("YetAnotherClass.DDDDDD"));
    std::cout << "ok 157 HEP_OK_TOKEN" << std::endl;
    test_check(158, std::string("MyClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("Bbcde"), std::string("UVWxYZ")}, std::string("MyClass.UVWxYZ"));
    std::cout << "ok 158 HEP_OK_TOKEN" << std::endl;
    test_check(159, std::string("My_class"), std::vector<std::string>{std::string("Aaa"), std::string("ZZZZ"), std::string("ddd"), std::string("E")}, std::string("My_class.ZZZZ"));
    std::cout << "ok 159 HEP_OK_TOKEN" << std::endl;
    test_check(160, std::string("AbCdETESTING2fG"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("AbCdETESTING2fG.AAAaA"));
    std::cout << "ok 160 HEP_OK_TOKEN" << std::endl;
    test_check(161, std::string("AbCdEfG"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop"), std::string("ddddDDD")}, std::string("AbCdEfG.AAAaA"));
    std::cout << "ok 161 HEP_OK_TOKEN" << std::endl;
    test_check(162, std::string("MYCLASS"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("TEST"), std::string("Extend")}, std::string("MYCLASS.WORLD"));
    std::cout << "ok 162 HEP_OK_TOKEN" << std::endl;
    test_check(163, std::string("Tg1"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("Tg1.TESTING2"));
    std::cout << "ok 163 HEP_OK_TOKEN" << std::endl;
    test_check(164, std::string("fffffBbcdeAaaff"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ass"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop"), std::string("ddddDDD")}, std::string("fffffBbcdeAaaff.AAAaA"));
    std::cout << "ok 164 HEP_OK_TOKEN" << std::endl;
    test_check(165, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("1235"), std::string("Hijklmno"), std::string("12345"), std::string("vpqrstuvwxy"), std::string("Z")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 165 HEP_OK_TOKEN" << std::endl;
    test_check(166, std::string("Tg"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("Tg.TESTING2"));
    std::cout << "ok 166 HEP_OK_TOKEN" << std::endl;
    test_check(167, std::string("TESTING2"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("TESTING2.AAAaA"));
    std::cout << "ok 167 HEP_OK_TOKEN" << std::endl;
    test_check(168, std::string("M1235yClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("Bbcde"), std::string("UVWxYZ")}, std::string("M1235yClass.UVWxYZ"));
    std::cout << "ok 168 HEP_OK_TOKEN" << std::endl;
    test_check(169, std::string("T1"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstESST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("T1.TESTING2"));
    std::cout << "ok 169 HEP_OK_TOKEN" << std::endl;
    test_check(170, std::string("MYCLASS"), std::vector<std::string>{std::string("qwerty"), std::string("asdfgh"), std::string("zxcvbn"), std::string("QWERTY"), std::string("MYCLASS"), std::string("ASDFGHJKL"), std::string("ZXCVBNM")}, std::string("MYCLASS.ASDFGHJKL"));
    std::cout << "ok 170 HEP_OK_TOKEN" << std::endl;
    test_check(171, std::string("1"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("1.TESTING2"));
    std::cout << "ok 171 HEP_OK_TOKEN" << std::endl;
    test_check(172, std::string("TESTING2"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("hello"), std::string("kLMNop")}, std::string("TESTING2.AAAaA"));
    std::cout << "ok 172 HEP_OK_TOKEN" << std::endl;
    test_check(173, std::string("T1"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend")}, std::string("T1.WORLD"));
    std::cout << "ok 173 HEP_OK_TOKEN" << std::endl;
    test_check(174, std::string("TESTING2"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("kLMNop")}, std::string("TESTING2.AAAaA"));
    std::cout << "ok 174 HEP_OK_TOKEN" << std::endl;
    test_check(175, std::string("OneMorCassNaame"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("OneMorCassNaame.AAAaA"));
    std::cout << "ok 175 HEP_OK_TOKEN" << std::endl;
    test_check(176, std::string("testing1"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("testing1.GIMMETH3L00TZ!"));
    std::cout << "ok 176 HEP_OK_TOKEN" << std::endl;
    test_check(177, std::string("M1235yClas"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("Bbcde"), std::string("UVWxYZ")}, std::string("M1235yClas.UVWxYZ"));
    std::cout << "ok 177 HEP_OK_TOKEN" << std::endl;
    test_check(178, std::string("T1"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("T1.TESTING2"));
    std::cout << "ok 178 HEP_OK_TOKEN" << std::endl;
    test_check(179, std::string("T1"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend"), std::string("WORLD")}, std::string("T1.WORLD"));
    std::cout << "ok 179 HEP_OK_TOKEN" << std::endl;
    test_check(180, std::string("MCyClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ")}, std::string("MCyClass.UVWxYZ"));
    std::cout << "ok 180 HEP_OK_TOKEN" << std::endl;
    test_check(181, std::string("_"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!"), std::string("GIMMETH3L00TZ!")}, std::string("_.GIMMETH3L00TZ!"));
    std::cout << "ok 181 HEP_OK_TOKEN" << std::endl;
    test_check(182, std::string("1234GHIJKLMN5"), std::vector<std::string>{std::string("TESTING2"), std::string("TOPqrstEST"), std::string("TOPqrsttEST"), std::string("test"), std::string("tEstin3g")}, std::string("1234GHIJKLMN5.TESTING2"));
    std::cout << "ok 182 HEP_OK_TOKEN" << std::endl;
    test_check(183, std::string("YetAtEstin3gnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("EEEeeeE"), std::string("ffffff")}, std::string("YetAtEstin3gnotherClass.DDDDDD"));
    std::cout << "ok 183 HEP_OK_TOKEN" << std::endl;
    test_check(184, std::string("Ye1234GHIJKLMN5tAnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("ffffff")}, std::string("Ye1234GHIJKLMN5tAnotherClass.DDDDDD"));
    std::cout << "ok 184 HEP_OK_TOKEN" << std::endl;
    test_check(185, std::string("M1235yClass"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("Bbcde"), std::string("UVWxYZ"), std::string("AbcDEFg")}, std::string("M1235yClass.UVWxYZ"));
    std::cout << "ok 185 HEP_OK_TOKEN" << std::endl;
    test_check(186, std::string("Tg"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ"), std::string("UVWxYZ")}, std::string("Tg.UVWxYZ"));
    std::cout << "ok 186 HEP_OK_TOKEN" << std::endl;
    test_check(187, std::string("Ye1234GHIJKLMN5tAnotherClass"), std::vector<std::string>{std::string("HHHHHM1235yClassHExteand1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("ffffff")}, std::string("Ye1234GHIJKLMN5tAnotherClass.DDDDDD"));
    std::cout << "ok 187 HEP_OK_TOKEN" << std::endl;
    test_check(188, std::string("TESTINT2G2"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("testiffffffngg1"), std::string("EEE"), std::string("kLMNop"), std::string("bbBbB")}, std::string("TESTINT2G2.AAAaA"));
    std::cout << "ok 188 HEP_OK_TOKEN" << std::endl;
    test_check(189, std::string("_Exteasdfghnd"), std::vector<std::string>{std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("_Exteasdfghnd.GIMMETH3L00TZ!"));
    std::cout << "ok 189 HEP_OK_TOKEN" << std::endl;
    test_check(190, std::string("T11"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend")}, std::string("T11.WORLD"));
    std::cout << "ok 190 HEP_OK_TOKEN" << std::endl;
    test_check(191, std::string("AbCEdEfG"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop")}, std::string("AbCEdEfG.AAAaA"));
    std::cout << "ok 191 HEP_OK_TOKEN" << std::endl;
    test_check(192, std::string("YetAtEstin3gnotherClass"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("bbBbBeeE"), std::string("ffffff")}, std::string("YetAtEstin3gnotherClass.DDDDDD"));
    std::cout << "ok 192 HEP_OK_TOKEN" << std::endl;
    test_check(193, std::string("AbCdEfG"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("ddddDDD"), std::string("xcvbnAAAaA"), std::string("EEE"), std::string("FgHiJ"), std::string("kLMNop"), std::string("ddddDDD")}, std::string("AbCdEfG.AAAaA"));
    std::cout << "ok 193 HEP_OK_TOKEN" << std::endl;
    test_check(194, std::string("MyClMasss"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("bbBbBeeE"), std::string("ffffff")}, std::string("MyClMasss.DDDDDD"));
    std::cout << "ok 194 HEP_OK_TOKEN" << std::endl;
    test_check(195, std::string("TgTg1"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("OPqrst"), std::string("UVWxYZ"), std::string("UVWxYZ")}, std::string("TgTg1.UVWxYZ"));
    std::cout << "ok 195 HEP_OK_TOKEN" << std::endl;
    test_check(196, std::string("Another_class"), std::vector<std::string>{std::string("AbCdEfG"), std::string("1235"), std::string("Hijklmno"), std::string("12345"), std::string("vpqrstuvwxy"), std::string("Z"), std::string("Hijklmno")}, std::string("Another_class.AbCdEfG"));
    std::cout << "ok 196 HEP_OK_TOKEN" << std::endl;
    test_check(197, std::string("YCBBBLASS"), std::vector<std::string>{std::string("1"), std::string("BBB"), std::string("ccc"), std::string("DDDDDD"), std::string("ffffff")}, std::string("YCBBBLASS.DDDDDD"));
    std::cout << "ok 197 HEP_OK_TOKEN" << std::endl;
    test_check(198, std::string("T1"), std::vector<std::string>{std::string("hello"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("TEST"), std::string("Extend")}, std::string("T1.TEST"));
    std::cout << "ok 198 HEP_OK_TOKEN" << std::endl;
    test_check(199, std::string("M12ss"), std::vector<std::string>{std::string("AbcDEFg"), std::string("hIjKlmn"), std::string("Bbcde"), std::string("UVWxYZ"), std::string("AbcDEFg")}, std::string("M12ss.UVWxYZ"));
    std::cout << "ok 199 HEP_OK_TOKEN" << std::endl;
}

static void hep_chunk_0004() {
    test_check(200, std::string("BBBB"), std::vector<std::string>{std::string("AAAaA"), std::string("bbBbB"), std::string("CcCcC"), std::string("testiffffffngg1"), std::string("EEE"), std::string("kLMNop"), std::string("bbBbB")}, std::string("BBBB.AAAaA"));
    std::cout << "ok 200 HEP_OK_TOKEN" << std::endl;
    test_check(201, std::string("_Exteasdfghnd"), std::vector<std::string>{std::string("yMCyClassolo"), std::string("yolo"), std::string("900000000"), std::string("s3cr3tK3y"), std::string("GIMMETH3L00TZ!")}, std::string("_Exteasdfghnd.GIMMETH3L00TZ!"));
    std::cout << "ok 201 HEP_OK_TOKEN" << std::endl;
    test_check(202, std::string("T1"), std::vector<std::string>{std::string("hello"), std::string("WORLD"), std::string("Python321"), std::string("Exteasdfghnd"), std::string("helHHHHHHEHxteasdkLMNopfBBBghndo"), std::string("TEST"), std::string("Extend")}, std::string("T1.WORLD"));
    std::cout << "ok 202 HEP_OK_TOKEN" << std::endl;
}

int main() {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    hep_chunk_0004();
    std::cout << "OK\n";
    return 0;
}
