package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, strs []string, expected string) {
	t.Helper()
	got := Concatenate(strs)
	if got != expected {
		t.Fatalf("case %d: got %q, expected %q", c, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{}, "")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"x", "y", "z"}, "xyz")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"x", "y", "z", "w", "k"}, "xyzwk")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"apple", "banana", "orange"}, "applebananaorange")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"python", "is", "a", "great", "language"}, "pythonisagreatlanguage")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"Rock", "Paper", "Scissors"}, "RockPaperScissors")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"123", "456", "789"}, "123456789")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"Hello"}, "Hello")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"hello"}, "hello")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"", "world"}, "world")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"Python", "is", "a", "programming", "language"}, "Pythonisaprogramminglanguage")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"a"}, "a")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"", "", ""}, "")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"python", "is", "pythonhello", "a", "great", "language", "is"}, "pythonispythonhelloagreatlanguageis")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"", "Hello", "world"}, "Helloworld")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"python", "is", "pythonhello", "a", "pyothonhello", "great", "language", "is"}, "pythonispythonhelloapyothonhellogreatlanguageis")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"1323", "pythonhello", "789"}, "1323pythonhello789")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"python", "is", "pythonhello", "great", "language", "is"}, "pythonispythonhellogreatlanguageis")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"python", "is", "laPapernguage", "language"}, "pythonislaPapernguagelanguage")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"Paper", "woorld"}, "Paperwoorld")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"Hello", "world"}, "Helloworld")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"python", "i456", "is", "pyothonhello", "language"}, "pythoni456ispyothonhellolanguage")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"apple", "i456banana", "orange", "apple"}, "applei456bananaorangeapple")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"python", "a", "great", "language", "language"}, "pythonagreatlanguagelanguage")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"Scissors", "python", "a", "great", "language", "language"}, "Scissorspythonagreatlanguagelanguage")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"hellbananao", "hello"}, "hellbananaohello")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"python", "a", "great", "language", "language", "python"}, "pythonagreatlanguagelanguagepython")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"python", "great", "language", "language", "pythoon", "python"}, "pythongreatlanguagelanguagepythoonpython")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"Paper", "Scissorslanguage"}, "PaperScissorslanguage")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"oran456ge", "apple", "banana", "orange"}, "oran456geapplebananaorange")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"Hello", "world", "world"}, "Helloworldworld")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"python", "is", "pythonhello", "a", "great", "language", "is", "is"}, "pythonispythonhelloagreatlanguageisis")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"Rock", "Paper", "Scisi456bananasoors", "Scissoors"}, "RockPaperScisi456bananasoorsScissoors")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"Helloo", "Hello", "wordld", "world"}, "HellooHellowordldworld")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"python", "is", "laPapernguage", "language", "language"}, "pythonislaPapernguagelanguagelanguage")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"", "Hello", "world", ""}, "Helloworld")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"python", "a", "great", "language", "pythlaPapernguageon", "language"}, "pythonagreatlanguagepythlaPapernguageonlanguage")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"Helloo", "Hello", "wordld", "world", "wordld"}, "HellooHellowordldworldwordld")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"Paper", "Hello", "woorld"}, "PaperHellowoorld")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"1323", "789"}, "1323789")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"1323", "great789"}, "1323great789")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"python", "great", "language", "language", "laHelloonguage", "pythoon", "python", "python"}, "pythongreatlanguagelanguagelaHelloonguagepythoonpythonpython")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"orana45e6ge", "apple", "banana", "orange"}, "orana45e6geapplebananaorange")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"orld", "Hello", "world", "world"}, "orldHelloworldworld")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"apple", "i456banana", "apple"}, "applei456bananaapple")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"python", "a", "great", "language", "language", "a"}, "pythonagreatlanguagelanguagea")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"hellbananao", "789", "", "", ""}, "hellbananao789")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"hell"}, "hell")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"python", "is", "laPapernguage", "laPaapernguage", "language", "python"}, "pythonislaPapernguagelaPaapernguagelanguagepython")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"1323", "pythonhello", "789", "pythonhello"}, "1323pythonhello789pythonhello")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"python", "aa", "is", "a", "great", "language"}, "pythonaaisagreatlanguage")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"", "laPapernguage", "", "", "", ""}, "laPapernguage")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"language", "", ""}, "language")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{""}, "")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"python", "is", "a", "gereat", "language"}, "pythonisagereatlanguage")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"python", "is", "a", "programmging", "Python", "language", "gereat"}, "pythonisaprogrammgingPythonlanguagegereat")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"orld", "Hello", "world", "world", "Hello"}, "orldHelloworldworldHello")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"", "Hello", "worldaa", ""}, "Helloworldaa")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"pythoon", "1323", "789"}, "pythoon1323789")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"1323", "789", "1323"}, "13237891323")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"i456banana", "orange"}, "i456bananaorange")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"orana45e6ge", "apple", "banaworldaana", "banana", "orange"}, "orana45e6geapplebanaworldaanabananaorange")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"rPaper", "Peaper", "Hello", "woorld", "Paper"}, "rPaperPeaperHellowoorldPaper")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"rPaper", "Peaper", "Hello", "woorld", "Paper", "rPaper"}, "rPaperPeaperHellowoorldPaperrPaper")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"pythoon", "1323", "789", "pythoon"}, "pythoon1323789pythoon")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"python", "is", "pythonhello", "a", "pyothonhello", "pythgreat789on", "great", "language", "is"}, "pythonispythonhelloapyothonhellopythgreat789ongreatlanguageis")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"orld", "Hello", "pythlaPapernguageon", "world", "worldaa"}, "orldHellopythlaPapernguageonworldworldaa")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"1323", "789", "pythonhello"}, "1323789pythonhello")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"123", "456"}, "123456")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"world", "banana", "orange"}, "worldbananaorange")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"pythoon", "1323", "ppythonhelloythoon", "789", "pythoon"}, "pythoon1323ppythonhelloythoon789pythoon")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"oran456ge", "banana", "orangeoran456ge"}, "oran456gebananaorangeoran456ge")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"python", "laPapernguage", "laPapernguage", "language"}, "pythonlaPapernguagelaPapernguagelanguage")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"python", "is", "pythonhello", "a", "pyothonhello", "pythgreat789on", "great", "language", "is", "language"}, "pythonispythonhelloapyothonhellopythgreat789ongreatlanguageislanguage")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"apple", "i456banana", "apple", "i456banana"}, "applei456bananaapplei456banana")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"sis", "Python", "is", "a", "programming", "language"}, "sisPythonisaprogramminglanguage")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"sis", "1323", "789"}, "sis1323789")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"i456banana", "ppythonhelloythoon", "a", "i456banana"}, "i456bananappythonhelloythoonai456banana")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"python", "is", "pythonhello", "pyothonhello", "great", "language", "is"}, "pythonispythonhellopyothonhellogreatlanguageis")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"oran456ge", "apple", "banana", "orange", "orange"}, "oran456geapplebananaorangeorange")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"python", "a", "great", "language", "python"}, "pythonagreatlanguagepython")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"oran456ge", "bana", "orangeoran456ge"}, "oran456gebanaorangeoran456ge")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"Rock", "orangeoran456ge", "Scisi456bananasoors", "Scissoors"}, "Rockorangeoran456geScisi456bananasoorsScissoors")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"python", "is", "a", "great", "is", "is"}, "pythonisagreatisis")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"Paper", "python", "is", "a", "gereat", "language"}, "Paperpythonisagereatlanguage")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"is", "pythonhello", "great", "language", "is"}, "ispythonhellogreatlanguageis")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"python", "a", "language", "great", "language", "pythlaPapernoguageon", "language"}, "pythonalanguagegreatlanguagepythlaPapernoguageonlanguage")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"python", "a", "great", "apple", "pythlaPapernguageon"}, "pythonagreatapplepythlaPapernguageon")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"pythoon", "1323", "pythoon"}, "pythoon1323pythoon")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"world", "banana", "orang"}, "worldbananaorang")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"orld", "Hello", "world", "world", "world", "orld"}, "orldHelloworldworldworldorld")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"python", "is", "pyothonhello", "pythonhello", "a", "great", "language", "is"}, "pythonispyothonhellopythonhelloagreatlanguageis")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"is", "laPapernguage", "laPaapernguage", "lanuage", "python", "laPapernguage"}, "islaPapernguagelaPaapernguagelanuagepythonlaPapernguage")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"Scissorslanguage", "Helloo", "Hello", "wordld", "world", "wordld"}, "ScissorslanguageHellooHellowordldworldwordld")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"python", "great", "language", "language"}, "pythongreatlanguagelanguage")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"Helloo"}, "Helloo")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"", "laPapernguage", "", "", "", "", ""}, "laPapernguage")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"Hello", "Hello"}, "HelloHello")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"python", "is", "language", "language"}, "pythonislanguagelanguage")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"python", "is", "pythonhello", "a", "pyothonhello", "language", "is"}, "pythonispythonhelloapyothonhellolanguageis")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"R", "Rock", "Paper", "Scissors"}, "RRockPaperScissors")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10"}, "12345678910")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"a", "ab", "abc", "abcd", "abcde", "abcdef"}, "aababcabcdabcdeabcdef")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"Hello, World!"}, "Hello, World!")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"}, "Thequickbrownfoxjumpsoverthelazydog")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18"}, "123456789101112131415161718")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"1", "2", "3", "2\U0001f98c", "4", "5", "6", "7", "8", "9", "10"}, "1232\U0001f98c45678910")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumps")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwood")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "a", "wood"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"How", "much", "wood", "would", "a", "woodchuck", "2", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spaces", "\u2605", "!"}, "\U0001f600\U0001f31ethis\U0001f9d0spaces\u2605!")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"woood", "How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "wooodHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spaces", "\u2605has", "\u2605", "!"}, "\U0001f600\U0001f31ethis\U0001f9d0spaces\u2605has\u2605!")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f", "18"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f18")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"1", "2", "3", "4", "", "6", "7", "8", "9", "10"}, "1234678910")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"This", "is", "a", "long", "list", "betweenn", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"}, "Thisisalonglistbetweennofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spaces", "\u26051", "\u2605", "!"}, "\U0001f600\U0001f31ethis\U0001f9d0spaces\u26051\u2605!")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"How", "much", "wood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood"}, "Howmuchwoodwoulda\U0001f428woodchuckchuckifacouldchuckwood")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f422")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "16", "\U0001f99b", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f16\U0001f99b\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"\U0001f600", "this", "\U0001f9d0", "spaces", "\u2605", "!"}, "\U0001f600this\U0001f9d0spaces\u2605!")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "How"}, "HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "wood"}, "HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHowwood")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"How", "much", "wood", "would", "a", "chuck", "if", "a", "aa", "woodchuck", "could", "wood", "How"}, "HowmuchwoodwouldachuckifaaawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0\U0001f9d0", "spaces", "\u2605has", "\u2605", "!"}, "\U0001f600\U0001f31ethis\U0001f9d0\U0001f9d0spaces\u2605has\u2605!")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "5"}, "123456789105")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "5", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"Hello123orld!", "Hello, World!"}, "Hello123orld!Hello, World!")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck"}, "Howwoodwouldawoodchuckchuckifawoodchuckcouldchuck")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"hello\nworld", "7"}, "hello\nworld7")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"\U0001f600", "\U0001f31e", "\U0001f9d0", "spaces", "\u26051", "\u2605", "!", "\u2605"}, "\U0001f600\U0001f31e\U0001f9d0spaces\u26051\u2605!\u2605")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"a", "ab", "abc", "abcd", "abcde"}, "aababcabcdabcde")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"\U0001f43b", "\U0001f98a", "quick", "\U0001f43c", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "could\U0001f422", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98aquick\U0001f43c\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989could\U0001f422!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"hello\nworld", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps"}, "hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumps")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcould")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spac13s", "\u26051", "\u2605"}, "\U0001f600\U0001f31ethis\U0001f9d0spac13s\u26051\u2605")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"string", "1", "2", "3", "2\U0001f98c", "4", "5", "6", "7", "1or", "8", "9", "10"}, "string1232\U0001f98c45671or8910")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f\U0001f42f18")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"How", "much", "wood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "a", "chuck", "wood"}, "Howmuchwoodwoulda\U0001f428woodchuckchuckifachuckwood")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"Hw", "How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "HwHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"lHello, W,orld!", "Hello, World!", "Hello, W,orld!"}, "lHello, W,orld!Hello, World!Hello, W,orld!")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "woood"}, "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldchuckwoood")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "list", "5"}, "12345678910list5")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428\U0001f428", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f428\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "5", "5"}, "1234567891055")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"\U0001f31e", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!"}, "\U0001f31ethis\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"How", "much", "wood", "a", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood", "\U0001f428"}, "Howmuchwoodawoodchuckchuckifacouldchuckwood\U0001f428")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f989", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f989\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f9a2"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f9a2")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jumps"}, "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumps")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "could"}, "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwoodcould")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck"}, "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"1", "2", "3", "4", "5", "6", "7", "8", "555", "", "9", "10", "list", "5"}, "12345678555910list5")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "How\U0001f98c", "any", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42fHow\U0001f98cany\U0001f99b\U0001f98c\U0001f9a2\U0001f422")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"1", "2", "3", "4", "5", "6", "\u2605", "7", "8", "555", "", "9", "10", "list", "5"}, "123456\u260578555910list5")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!", "\U0001f31e"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!\U0001f31e")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"How", "much", "wvSood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "a", "chuck", "wood", "wood"}, "HowmuchwvSoodwoulda\U0001f428woodchuckchuckifachuckwoodwood")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "5", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps"}, "12jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"}, "123456789102")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"}, "HowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"}, "Howmuchwouldawoodchuckchuckifawoodchuckcould")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"This", "mucch", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"}, "ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "quick"}, "Thequickbrownfoxjumpsoverthelazydogquick")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"Hello, World!", "Hellsingleo, World!"}, "Hello, World!Hellsingleo, World!")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"How", "much", "wvSood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "a", "chuck", "wood", "wood", "much"}, "HowmuchwvSoodwoulda\U0001f428woodchuckchuckifachuckwoodwoodmuch")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f\U0001f42f", "18"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f18")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2"}, "12456789102")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"How", "much", "wood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood", "a"}, "Howmuchwoodwoulda\U0001f428woodchuckchuckifacouldchuckwooda")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"hello\nworld", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"}, "hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"How", "much", "wood", "a", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood"}, "Howmuchwoodawoodchuckchuckifacouldchuckwood")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"hello\nworld", "7", "7"}, "hello\nworld77")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"Hello, World!", "list"}, "Hello, World!list")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"How", "mucuh", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"}, "Howmucuhwoodwouldawoodchuckchuckifawoodchuckcould")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{"woood", "How", "wood", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "wooodHowwoodawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{"How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "\U0001f42f", "wood"}, "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuck\U0001f42fwood")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{"12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums"}, "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{"This", "is", "a", "long", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"}, "Thisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{"string", "1", "2", "3", "2\U0001f98c", "4", "5", "6", "7", "1or", "8", "9"}, "string1232\U0001f98c45671or89")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"1", "2", "3", "4", "\U0001f31e", "5", "6", "7", "8", "555", "", "9", "10", "list", "5", "1", "list"}, "1234\U0001f31e5678555910list51list")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "118", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18", "\U0001f42f"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422118\U0001f989\U0001f42f\U0001f42f\U0001f42f18\U0001f42f")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"hello\nworld"}, "hello\nworld")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"How", "much", "wood", "a", "woodchuck", "if", "a", "could", "chuck", "wood"}, "Howmuchwoodawoodchuckifacouldchuckwood")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"How", "much", "wood", "would", "a", "chuck", "if", "a", "aa", "woodchuck", "could", "wood"}, "Howmuchwoodwouldachuckifaaawoodchuckcouldwood")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{"This", "is", "a", "long", "list", "of", "strings", "spcaces", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsspcacesthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "7\U0001f42f", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f981\U0001f98a\U0001f43c\U0001f4287\U0001f42f\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "would"}, "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwould")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"This", "mucch", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "would"}, "ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHowwould")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck", "woodchuck"}, "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuckwoodchuck")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"\U0001f600", "Hw\u2605", "\U0001f31e", "this", "\U0001f9d0\U0001f9d0", "spaces", "\u2605has", "\u2605", "ithis", "!", "\U0001f9d0\U0001f9d0"}, "\U0001f600Hw\u2605\U0001f31ethis\U0001f9d0\U0001f9d0spaces\u2605has\u2605ithis!\U0001f9d0\U0001f9d0")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"Hello123orld!", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!"}, "Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"hello\nw555orld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring"}, "hello\nw555orldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"woood", "How", "much", "wood", "into", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "wood", "much"}, "wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcouldchuckwoodwoodmuch")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"How", "much", "wowod", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "How"}, "HowmuchwowodawoodchuckchuckifawoodchuckcouldchuckHow")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "\u26051", "5"}, "12345678910\u260515")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"How", "ch\U0001f31euck", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "would", "would"}, "Howch\U0001f31euckmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwouldwould")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "9", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c9\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{"How", "much", "wood", "a", "woodchucmucchk", "if", "a", "could", "wood"}, "Howmuchwoodawoodchucmucchkifacouldwood")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"1", "2", "4", "5", "6", "66", "7", "8", "9", "5"}, "12456667895")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"abc", "abcd"}, "abcabcd")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "over"}, "Thequickbrownfoxjumpsoverthelazydogover")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "chuck", "chthis\nstring\nhas\nmultiple\nnewleinesukck", "woodchuck", "chuck"}, "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldchuckchthis\nstring\nhas\nmultiple\nnewleinesukckwoodchuckchuck")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f9a210", "\U0001f989", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f989"}, "\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f9a210\U0001f989\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f989")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"a", "ab", "abc", "abcd", "\U0001f989", "abc"}, "aababcabcd\U0001f989abc")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"Hello, World!", "Hello, World!"}, "Hello, World!Hello, World!")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "118", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18", "\U0001f42f", ""}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422118\U0001f989\U0001f42f\U0001f42f\U0001f42f18\U0001f42f")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "a", "wood"}, "Howmuchwouldawoodchuckchuckifawoodchuckcouldawood")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"\U0001f31e", "th6is", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!"}, "\U0001f31eth6is\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{"1", "2", "3", "4", "", "66", "7", "8", "9", "10"}, "12346678910")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "a", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldajumpst!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"1", "55", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"}, "15523456789102")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "newline", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2newline\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{"woood", "How", "wood", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "owood", "could", "chuck", "wood"}, "wooodHowwoodawoodchuckchuckifawoodchuckowoodcouldchuckwood")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"How", "much", "wood", "aif", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck"}, "Howmuchwoodaifwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"How", "much", "wood", "a", "woodchuck", "chuck", "a", "could", "chuck", "wood"}, "Howmuchwoodawoodchuckchuckacouldchuckwood")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{"\U0001f31e", "\U0001f9d0", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!", "\U0001f31e", "\U0001f31e"}, "\U0001f31e\U0001f9d0this\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!\U0001f31e\U0001f31e")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuck")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"1", "2", "3", "4that", "5", "6", "7", "8", "9", "10", "list", "5"}, "1234that5678910list5")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{"\U0001f43b", "lHello, W,orld!", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422", "\U0001f98a"}, "\U0001f43blHello, W,orld!\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422\U0001f98a")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jums"}, "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjums")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "could", "chuck", "wood", "much", "woodchuck"}, "Howmuchwouldawoodchuckchuckififwoodchuckcouldchuckwoodmuchwoodchuck")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"\U0001f43b\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"1", "2", "", "3", "4", "5", "6", "7", "8", "9", "10", "5"}, "123456789105")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"Hello123orld!", "\U0001f43bDywneedst", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!"}, "Hello123orld!\U0001f43bDywneedstHello, World!Hello, World!Hello, World!Hello123orld!")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"\U0001f600", "this", "\U0001f9d0", "spaces", "\u2605", "!", "spaces"}, "\U0001f600this\U0001f9d0spaces\u2605!spaces")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{"How", "much", "wowod", "a", "woodchuck", "chuck", "iff", "a", "woodchuck", "could", "chuck"}, "Howmuchwowodawoodchuckchuckiffawoodchuckcouldchuck")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"How", "much", "wood", "a", "woodchuck", "chuck", "\U0001f9d0", "a", "could", "chuck", "wood"}, "Howmuchwoodawoodchuckchuck\U0001f9d0acouldchuckwood")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"1", "2", "3", "4", "This", "6", "\u2605", "7", "8", "555", "", "9", "10", "list", "5"}, "1234This6\u260578555910list5")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"1", "this\nstring\nhas\nmultiple\nnewleines", "", "3", "abcdef", "4", "5", "6", "7", "8", "9", "10", "5"}, "1this\nstring\nhas\nmultiple\nnewleines3abcdef456789105")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"How", "much", "wood", "fox", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodfoxwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"\U0001f600", "\U0001f31e", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!", "\U0001f31e"}, "\U0001f600\U0001f31e\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!\U0001f31e")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18"}, "1234567891011131415161718")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6"}, "1245678910286")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums"}, "jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"1", "2", "3strings", "4that", "5", "6", "7", "8", "9", "10", "list", "5"}, "123strings4that5678910list5")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"\U0001f981", "\U0001f989Hw", "\U0001f98a", "\U0001f43c", "\U0001f428", "7\U0001f42f", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f981\U0001f989Hw\U0001f98a\U0001f43c\U0001f4287\U0001f42f\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "woodchuck", "hello\nworld", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldwoodchuckhello\nworldhello\nworld")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "", "\U0001f9a2", "\U0001f422", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f9a2\U0001f422\U0001f422")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"7"}, "7")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"abc", "abcd", "abc"}, "abcabcdabc")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jumps"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f989")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"How", "much", "wood", "would", "a", "chuck", "a", "aa", "woodchuck", "could", "wood"}, "Howmuchwoodwouldachuckaaawoodchuckcouldwood")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over"}, "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogover")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"1", "2", "4", "without", "6", "7", "8", "9", "10", "\u26051", "5", "6"}, "124without678910\u2605156")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "\U0001f428\U0001f428", "18"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f\U0001f42f\U0001f428\U0001f42818")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989Hw", "\U0001f989"}, "\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989Hw\U0001f989")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"How", "much", "wowod", "would", "a", "woodchuock", "chuck", "if", "a", "woodchuck", "could", "chuck", "\U0001f42f", "wood"}, "Howmuchwowodwouldawoodchuockchuckifawoodchuckcouldchuck\U0001f42fwood")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"1", "2", "", "3", "5", "6", "7", "8", "9", "10", "5"}, "12356789105")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"}, "this\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"1", "2", "3strings", "4that", "88", "5", "6", "7", "8", "9", "10", "list", "5"}, "123strings4that885678910list5")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{"\U0001f43b", "\U0001f98a", "quick", "\U0001f43c", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "this\nstring\nhas\nmulntiple\nnewlines", "\U0001f989", "could\U0001f422", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98aquick\U0001f43c\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2this\nstring\nhas\nmulntiple\nnewlines\U0001f989could\U0001f422!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"\U0001f43b", "2", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b2\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"\U0001f600", "this", "\U0001f9d0", "spaces", "\u2605", "!", "spaces", "!"}, "\U0001f600this\U0001f9d0spaces\u2605!spaces!")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"hello\nworld", "this\ne\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldthis\ne\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"How", "much", "wood", "would", "a", "woodchuck", "2", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "How"}, "Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwoodHow")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{"string", "1", "2", "3", "2\U0001f98c", "4", "6", "7", "1or", "8", "9"}, "string1232\U0001f98c4671or89")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"\U0001f43b", "\U0001f98a", "ch\U0001f31euck", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98ach\U0001f31euck\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{"How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "if"}, "HowmuchwoodwouldachuckifawoodchuckcouldwoodHowif")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "newline", "\U0001f99c", "\U0001f422"}, "\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2newline\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f31e\U0001f31e", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$\U0001f31e\U0001f31e\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "9", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428"}, "\U0001f43b\U0001f981\U0001f98a9\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"1", "2", "3", "4", "5", "Hellsingleo,6", "7", "9", "10", "5", "\U0001f31e\U0001f31e5", "Hellsingleo,6"}, "12345Hellsingleo,679105\U0001f31e\U0001f31e5Hellsingleo,6")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"11", "2", "3strings", "4that", "88", "5", "6", "7", "8", "9", "10", "list", "5"}, "1123strings4that885678910list5")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{"1", "no\nnewline\nthis\nis\na..\nlong\nstring", "2", "110", "5\U0001f989", "", "3", "4", "5", "6", "7", "8", "9", "10", "5"}, "1no\nnewline\nthis\nis\na..\nlong\nstring21105\U0001f9893456789105")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422", "\U0001f98a"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422\U0001f98a")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{"um", "jum", "jumps", "jumps", "jums"}, "umjumjumpsjumpsjums")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"\U0001f99c\U0001f99c", "this\nstring\nhas\nmultiple\nnewlines", "\U0001f99c\U0001f99cbetweenn", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"}, "\U0001f99c\U0001f99cthis\nstring\nhas\nmultiple\nnewlines\U0001f99c\U0001f99cbetweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"um", "jum", "jumps", "jus", "jums", "jum"}, "umjumjumpsjusjumsjum")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"\U0001f428", "Hello, World!"}, "\U0001f428Hello, World!")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"\U0001f99c\U0001f99c", "this\nstring\nhas\nmultiple\nnewlines", "\U0001f99c\U0001f99cbetweenn", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld", "this\nstring\nhas\nmultipule\nnewlines", "this\nstring\nhas\nmultipule\nnewlines"}, "\U0001f99c\U0001f99cthis\nstring\nhas\nmultiple\nnewlines\U0001f99c\U0001f99cbetweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworldthis\nstring\nhas\nmultipule\nnewlinesthis\nstring\nhas\nmultipule\nnewlines")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"\U0001f600", "\U0001f31e", "this", "spaces", "\u2605has", "\u2605", "!"}, "\U0001f600\U0001f31ethisspaces\u2605has\u2605!")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"How", "much", "wvSood", "would", "a", "\U0001f428", "woodchuck", "chuck", "if", "chuck", "wood", "wood", "much"}, "HowmuchwvSoodwoulda\U0001f428woodchuckchuckifchuckwoodwoodmuch")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"1", "11", "55", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"}, "1115523456789102")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"\U0001f981", "\U0001f989Hw", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f989Hw\U0001f98a\U0001f43c\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{"12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jumps"}, "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{"The", "quick", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over", "Hellsingleo, World!"}, "ThequickbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverHellsingleo, World!")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{"\U0001f31e", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\U0001f43ccharacters", "!"}, "\U0001f31ethis\U0001f9d0spaces\U0001f43c\U0001f43c\U0001f43ccharacters!")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{"1", "2", "3", "4", "This", "6", "99", "\u2605", "7", "8", "555", "", "9", "10", "list", "5", "6"}, "1234This699\u260578555910list56")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"\U0001f43b", "\U0001f98a", "quick", "\U0001f43c", "\U0001f42f", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "could\U0001f422", "!!", "\U0001f422"}, "\U0001f43b\U0001f98aquick\U0001f43c\U0001f42f18\U0001f98c\U0001f9a2\U0001f989could\U0001f422!!\U0001f422")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "quick\U0001f99b", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b17\U0001f98c\U0001f989quick\U0001f99b\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f\U0001f42f", "18", "S", "!!"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f18S!!")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"How", "much", "wvSood", "\U0001f98c", "a", "\U0001f428", "woodchuck", "chuck", "if", "chuck", "wood", "wood", "much"}, "HowmuchwvSood\U0001f98ca\U0001f428woodchuckchuckifchuckwoodwoodmuch")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"How", "much", "wood", "woodchuck", "chhuck", "a", "could", "chuck", "wood"}, "Howmuchwoodwoodchuckchhuckacouldchuckwood")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "9", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428", "\U0001f428", "\U0001f98a"}, "\U0001f43b\U0001f981\U0001f98a9\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428\U0001f428\U0001f98a")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"\U0001f43b\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422", "\U0001f43c\U0001f43c"}, "\U0001f43b\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422\U0001f43c\U0001f43c")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "5", "\U0001f422"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "1or", "jumps", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlines1orjumpshello\nw14orldhello\nworldhello\nworldhello\nworld")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "How\U0001f98c", "any", "\U0001f98c8", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42fHow\U0001f98cany\U0001f98c8\U0001f99b\U0001f98c\U0001f9a2\U0001f422")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"This", "mulntiple", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"}, "ThismulntipleHowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{"1", "2", "3", "4", "", "6", "8", "9", "10", "6"}, "1234689106")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"\U0001f981", "\U0001f989w", "\U0001f989\U0001f989", "\U0001f98a", "\U0001f43c", "\U0001f428", "7\U0001f42f", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f98a\U0001f98a", "\U0001f422", "\U0001f989"}, "\U0001f981\U0001f989w\U0001f989\U0001f989\U0001f98a\U0001f43c\U0001f4287\U0001f42f\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f98a\U0001f98a\U0001f422\U0001f989")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "much"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchmuch")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumps")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{"1", "2", "3strings", "5", "6", "7", "8", "9", "10", "list", "5"}, "123strings5678910list5")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spaces", "\u26051", "\u2605"}, "\U0001f600\U0001f31ethis\U0001f9d0spaces\u26051\u2605")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"1", "2", "3", "4", "5", "Hellsingleo,6", "7", "9", "10", "Helabcdelsingleo,6", "5", "\U0001f31e\U0001f31e5", "Hellsingleo,6"}, "12345Hellsingleo,67910Helabcdelsingleo,65\U0001f31e\U0001f31e5Hellsingleo,6")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"1", "2", "3", "4", "5", "6", "7", "555", "", "9", "10", "list", "5", "10", "7"}, "1234567555910list5107")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f989", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f428\U0001f42f\U0001f99b18\U0001f989\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{"1", "2", "3", "2\U0001f98c", "4", "5", "6", "7", "8", "9", "e"}, "1232\U0001f98c456789e")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"How", "much", "wood", "aa", "woodchuck", "if", "a", "\U0001f98aSw", "could", "chuck", "wood"}, "Howmuchwoodaawoodchuckifa\U0001f98aSwcouldchuckwood")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"\U0001f981", "\U0001f43c", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f43c\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld", "hello\nw14orld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "\u26051"}, "12345678910\u26051")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"abcd"}, "abcd")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{"lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!ines", "this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"}, "lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!inesthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "11", "extra", "the", "lazy", "over"}, "ThequickwooodbrownHellsingleo, World!foxjumpsfox11extrathelazyover")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "5", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"1", "2", "3", "4", "", "6", "8", "10", "6"}, "123468106")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworld")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"Hello123orld!", "f"}, "Hello123orld!f")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"string", "1", "2", "3", "2\U0001f98c", "4", "5", "6", "7", "1or", "8", "9", "10", "9"}, "string1232\U0001f98c45671or89109")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"\U0001f99c\U0001f99cbetweenn\U0001f42f", "\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "", "\U0001f989", "!!", "118", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18", "\U0001f42f", ""}, "\U0001f99c\U0001f99cbetweenn\U0001f42f\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f989!!118\U0001f989\U0001f42f\U0001f42f\U0001f42f18\U0001f42f")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "", "5", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "Hw\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cHw\U0001f9a2\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f989\U0001f989", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f989\U0001f989\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "jumps", "fox", "11", "extra", "the", "lazy", "over"}, "ThequickwooodbrownHellsingleo, World!jumpsfox11extrathelazyover")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "over"}, "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazyover")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "1or", "\U0001f43b", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f4221or\U0001f43b\U0001f989")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f\U0001f42f", "18", "S", "!!"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f18S!!")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{"\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"\U0001f981", "\U0001f43c", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "!!", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f43c\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c!!\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"\U0001f43b", "newline", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f422"}, "\U0001f43bnewline\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f422")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"How", "", "much", "wood", "a", "woodchuck", "chuck", "\U0001f9d0", "a", "could", "chuck", "wood"}, "Howmuchwoodawoodchuckchuck\U0001f9d0acouldchuckwood")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"This", "is", "a", "long", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "woHwod", "spaces", "or", "characters", "in", "between", "them", "be"}, "ThisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutwoHwodspacesorcharactersinbetweenthembe")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"hello\nworld", "jum", "jumps", "jumps"}, "hello\nworldjumjumpsjumps")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"How", "much", "wood", "a", "wooodchuck", "chuck", "a", "could", "chuck", "wood"}, "Howmuchwoodawooodchuckchuckacouldchuckwood")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"Hello123orld!", "\U0001f43bDywneedst", "Hello, World!", "Hello, World!", "Hello123orld!"}, "Hello123orld!\U0001f43bDywneedstHello, World!Hello, World!Hello123orld!")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"\U0001f600", "\U0001f31e", "this", "spaces", "\u2605has", "\u2605", "!", "this"}, "\U0001f600\U0001f31ethisspaces\u2605has\u2605!this")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"hello\norld", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jumps"}, "hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld", "hello\nw14orld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"a", "ab", "aabc", "abcd", "abcde"}, "aabaabcabcdabcde")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"1", "this\nstring\nhas\nmultiple\nnewleines", "", "3", "or", "4", "5", "6", "7", "8", "9", "10", "5", "wood"}, "1this\nstring\nhas\nmultiple\nnewleines3or456789105wood")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6", "2"}, "12456789102862")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "ju\U0001f98c8mps", "jumps", "jumps", "jums"}, "jumthis\nstring\nhas\nmultiple\nnewlinesju\U0001f98c8mpsjumpsjumpsjums")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "ju\U0001f98c8mps", "jumps", "this\nstring\nhas\nmultiple\nnewlins", "much", "jumps", "jums", "jum"}, "jumthis\nstring\nhas\nmultiple\nnewlinesju\U0001f98c8mpsjumpsthis\nstring\nhas\nmultiple\nnewlinsmuchjumpsjumsjum")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"\U0001f981", "\U0001f43c", "\U0001f99b", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f43c\U0001f99bmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18", "13"}, "123456789101113141516171813")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9", "0"}, "1234567890")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would"}, "HowmuchwouldawoodchuckchuckififwoodchuckcouldchuckwowoquvSickodmuchwoodchuockwould")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"\U0001f600", "\U0001f31e", "this", "spaces", "chuck", "\u2605", "!", "\U0001f600"}, "\U0001f600\U0001f31ethisspaceschuck\u2605!\U0001f600")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "jumps", "fox", "11", "extra", "the", "or", "lazy", "over"}, "ThequickwooodbrownHellsingleo, World!jumpsfox11extratheorlazyover")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"\U0001f43b", "\U0001f98a", "quick", "\U0001f43c", "\U0001f42f", "\U0001f99b", "188", "\U0001f98c", "\U0001f9a2", "this\nstring\nhas\nmulntiple\nnewlines", "\U0001f989", "could\U0001f422", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98aquick\U0001f43c\U0001f42f\U0001f99b188\U0001f98c\U0001f9a2this\nstring\nhas\nmulntiple\nnewlines\U0001f989could\U0001f422!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{"\U0001f981", "\U0001f989Hw", "\U0001f98a", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f989Hw\U0001f98a\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "woood"}, "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwoood")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "$", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspaces$orcharactersinbetweenthem")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"\U0001f43b", "\U0001f981", "\U0001f99b\U0001f99b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f99b\U0001f99b\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"\U0001f31e", "this", "spaces", "\U0001f43c\U0001f43c", "\U0001f43ccharacters", "!"}, "\U0001f31ethisspaces\U0001f43c\U0001f43c\U0001f43ccharacters!")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "woood", "could"}, "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckwooodcould")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"1", "2", "3", "4", "5", "6", "7", "8", "9"}, "123456789")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"The", "quick", "brown", "fox", "jumps", "over", "lazy", "dog", "quick"}, "Thequickbrownfoxjumpsoverlazydogquick")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"Hello123orld!", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!", "Hello123orld!"}, "Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!Hello123orld!")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"jum", "ju\U0001f98c8mps", "jumps", "jumps", "jums", "jumps"}, "jumju\U0001f98c8mpsjumpsjumpsjumsjumps")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"um", "jum", "jumps", "jumps", "jums", "um"}, "umjumjumpsjumpsjumsum")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{"1", "2", "3", "4", "This", "6", "99", "\u2605", "strings", "8", "555", "", "9", "10", "list", "5", "6"}, "1234This699\u2605strings8555910list56")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{"1", "2", "3", "5", "6", "7", "8", "9", "9"}, "123567899")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{"t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nminultiple\nnewlines"}, "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nminultiple\nnewlines")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "muhch", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f9a2"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42fmuhch18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f9a2")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"1", "2", "3", "", "4", "5", "6", "7", "8", "9", "10", "list", "5"}, "12345678910list5")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "hello\nw14orld", "\U0001f99b", "\U0001f98c", "", "5", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42fhello\nw14orld\U0001f99b\U0001f98c5\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "lthis\nstring\nhas\nmultipule\nnewlines", "7\U0001f42f", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f981\U0001f98a\U0001f43c\U0001f428lthis\nstring\nhas\nmultipule\nnewlines7\U0001f42f\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "muhch", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f99c\U0001f99c\U0001f422", "\U0001f989", "\U0001f9a2"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42fmuhch18\U0001f98c\U0001f9a2\U0001f989!!\U0001f99c\U0001f99c\U0001f422\U0001f989\U0001f9a2")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps"}, "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "7\U0001f42f", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f99c", "\U0001f422", "$multipule", "\U0001f989"}, "\U0001f981\U0001f98a\U0001f43c\U0001f4287\U0001f42f\U0001f99b\U0001f98cmultipule\U0001f99c\U0001f422$multipule\U0001f989")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"\U0001f43b", "\U0001f98a", "quick", "\U0001f43c", "\U0001f42f", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "could\U0001f422", "!!", "\U0001f422", "\U0001f9a2"}, "\U0001f43b\U0001f98aquick\U0001f43c\U0001f42f18\U0001f98c\U0001f9a2\U0001f989could\U0001f422!!\U0001f422\U0001f9a2")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"How", "much", "would", "woodchuck", "chuck", "if", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would"}, "HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwould")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"The", "quick", "brown", "fox", "jumps", "over", "a", "dog", "quick"}, "Thequickbrownfoxjumpsoveradogquick")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\U0001f43ccharacters", "!", "\U0001f43c\U0001f43c"}, "this\U0001f9d0spaces\U0001f43c\U0001f43c\U0001f43ccharacters!\U0001f43c\U0001f43c")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"1", "2", "", "", "5", "6", "7", "8", "9", "10", "5"}, "1256789105")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{"H\U0001f43ccharactersw", "How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "a", "wood"}, "H\U0001f43ccharacterswHowmuchwouldawoodchuckchuckifawoodchuckcouldawood")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{"\U0001f31e", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\U0001f98a", "\U0001f43ccharacters", "!"}, "\U0001f31ethis\U0001f9d0spaces\U0001f43c\U0001f43c\U0001f98a\U0001f43ccharacters!")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"How", "much", "wood", "would", "a", "chuck", "a", "aa", "between", "could", "wood"}, "Howmuchwoodwouldachuckaaabetweencouldwood")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"\U0001f981", "\U0001f99b", "", "multipule", "\U0001f989", "\U0001f99c", "!!", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f99bmultipule\U0001f989\U0001f99c!!\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"How", "much", "would", "a", "chuck", "a", "aa", "woodchuck", "could", "wood"}, "Howmuchwouldachuckaaawoodchuckcouldwood")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"", "Hello, World!", "Hello123orld!"}, "Hello, World!Hello123orld!")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f31e\U0001f31e", "\U0001f9d0", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$\U0001f31e\U0001f31e\U0001f9d0\u2605\U0001f308!")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "hello", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsthatneedstobehellointoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"\U0001f4285", "Hello, World!"}, "\U0001f4285Hello, World!")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hel\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"}, "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "chthis\nstring\nhas\nmultiple\nnewleinesukck", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlineschthis\nstring\nhas\nmultiple\nnewleinesukckthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"um", "jumps", "jums", "jum"}, "umjumpsjumsjum")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "9", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428", "\U0001f428", "\U0001f98a", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a9\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428\U0001f428\U0001f98a\U0001f43b")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{"This", "mucch", "How", "woo\U0001f99b\U0001f99bdchuck", "much", "wood0", "would", "a", "chuck", "Howmuhch", "if", "a", "woodchuck", "could", "wood", "How"}, "ThismucchHowwoo\U0001f99b\U0001f99bdchuckmuchwood0wouldachuckHowmuhchifawoodchuckcouldwoodHow")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"1", "2", "3", "4", "", "6", "8", "9", "10", "6", "6", "3"}, "123468910663")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"this\nstring\nhas\nmultiple\nnewlines\U0001f99c\U0001f99c", "\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f989", "minultiple\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "this\nstring\nhas\nmultiple\nnewlines\U0001f99c\U0001f99c\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f989minultiple\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"How", "much", "would", "woodchuck", "chuck", "f", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "chuck", "chuck"}, "HowmuchwouldwoodchuckchuckfifwookcouldchuckwowoquvSickodmuchwoodchuockwouldchuckchuck")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"hello\nworld", "this\ne\nnewlines", "jumps", "dDywneedsto2\U0001f98ceepuledstg", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldthis\ne\nnewlinesjumpsdDywneedsto2\U0001f98ceepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"hello\nworld", "jumps", "dDywneedsto2\U0001f98ceepuledstg", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldjumpsdDywneedsto2\U0001f98ceepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"\U0001f43b\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422", "\U0001f43c\U0001f43c", "\U0001f43b\U0001f43b"}, "\U0001f43b\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422\U0001f43c\U0001f43c\U0001f43b\U0001f43b")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"1", "2", "3", "5", "6", "7", "8", "9", "8", "9"}, "1235678989")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"\U0001f43b", "\U0001f981", "a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f422"}, "\U0001f43b\U0001f981a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f422")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"12", "jumwowoquvSickod", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12"}, "12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f989", "789", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f989789\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "Hellsingleo,", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cHellsingleo,\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"\U0001f600", "\U0001f31e", "this", "ths", "spaces", "\u2605has", "\u2605", "!"}, "\U0001f600\U0001f31ethisthsspaces\u2605has\u2605!")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"\U0001f600", "\U0001f31e", "spaces", "chuck", "\u2605", "!", "\U0001f600"}, "\U0001f600\U0001f31espaceschuck\u2605!\U0001f600")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"12", "jumwowoquvSickod", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12", "jum"}, "12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "coculd", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwoodwouldawoodchuckchuckacoculdwoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"1", "2", "3", "4", "5woHwod", "6", "7", "8", "9", "10", "\u26051"}, "12345woHwod678910\u26051")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"hello\nworld", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"hello\norld", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jums", "jumps"}, "hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumsjumps")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"\U0001f600", "\U0001f31e", "this", "s", "\u2605hass", "\u2605", "!", "13", "this"}, "\U0001f600\U0001f31ethiss\u2605hass\u2605!13this")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"How", "", "much", "Hw", "a", "woodchuck", "chuck", "\U0001f9d0", "a", "could", "chuck", "wood"}, "HowmuchHwawoodchuckchuck\U0001f9d0acouldchuckwood")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12"}, "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"How", "much", "wood", "couldthis\ne\nnewlines", "would", "a", "woodchuck", "a", "coculd", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckacoculdwoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{"\U0001f31e", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\U0001f98a", "\U0001f43ccharacters"}, "\U0001f31ethis\U0001f9d0spaces\U0001f43c\U0001f43c\U0001f98a\U0001f43ccharacters")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "without", "any", "extra", "spaces", "$", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglewithoutanyextraspaces$orcharactersinbetweenthem")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps", "jumps"}, "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumpsjumps")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "a", "wood"}, "muchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{"The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over", "lazy"}, "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverlazy")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{"\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f989", "\U0001f98c", "\U0001f989"}, "\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f989\U0001f98c\U0001f989")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{"1", "2", "3", "4", "\U0001f31e", "5", "6", "7", "8", "555", "", "9", "10", "list", "5", "1", "list", "5"}, "1234\U0001f31e5678555910list51list5")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18", "\U0001f98c\U0001f98c"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f\U0001f42f18\U0001f98c\U0001f98c")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []string{"1", "3", "Hw\u26054", "", "66", "7", "716", "xoGhI8", "8", "9"}, "13Hw\u26054667716xoGhI889")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []string{"\U0001f99c\U0001f99cbetweenn\U0001f42f", "\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "be", "18", "bEEC", "\U0001f98c", "", "\U0001f989", "!!", "118", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "18", "\U0001f42f", "", "\U0001f42f"}, "\U0001f99c\U0001f99cbetweenn\U0001f42f\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99bbe18bEEC\U0001f98c\U0001f989!!118\U0001f989\U0001f42f\U0001f42f\U0001f42f18\U0001f42f\U0001f42f")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []string{"1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6", "2", "5"}, "124567891028625")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"hello\nworld", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"}, "hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jumps"}, "jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []string{"789", "How", "much", "wood", "a", "woodchucmucchk", "if", "aa", "coDywnesedstld", "wood", "a"}, "789HowmuchwoodawoodchucmucchkifaacoDywnesedstldwooda")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"Hello123orld!", "662\U0001f98ceeds\U0001f99c\U0001f99ct", "\U0001f43bDywneedst", "Hello, World!", "Hello, World!", "Hello, World!", "\U0001f43bDywneeedst", "Hello123orld!", "Hello, World!"}, "Hello123orld!662\U0001f98ceeds\U0001f99c\U0001f99ct\U0001f43bDywneedstHello, World!Hello, World!Hello, World!\U0001f43bDywneeedstHello123orld!Hello, World!")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "9", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428", "\U0001f428", "\U0001f98a", "\U0001f428"}, "\U0001f43b\U0001f981\U0001f98a9\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428\U0001f428\U0001f98a\U0001f428")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []string{"\U0001f31e", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!", "\U0001f31e"}, "\U0001f31ethis\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!\U0001f31e")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []string{"123", "456", "10", "11", "13", "14", "15", "16", "17", "18"}, "1234561011131415161718")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []string{"\U0001f43b", "\U0001f981", "", "\U0001f98a", "\U0001f43c", "9", "\U0001f42f", "\U0001f99b", "17", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f43b", "\U0001f428"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c9\U0001f42f\U0001f99b17\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f43b\U0001f428")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []string{"77"}, "77")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "no", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmultipule\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlinesnohello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlines")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []string{"\U0001f600", "\U0001f31e", "this", "\U0001f9d0", "spaces", "\u2605", "!", "\U0001f31e"}, "\U0001f600\U0001f31ethis\U0001f9d0spaces\u2605!\U0001f31e")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []string{"\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "", "\U0001f98c", "\U0001f9a2\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "5", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c5\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewes", "hello\nworld", "hello\nworlrd", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nneweshello\nworldhello\nworlrdthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []string{"abcd", "this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"}, "abcdthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []string{"\U0001f43b", "lHello, ld!", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422", "\U0001f98a"}, "\U0001f43blHello, ld!\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422\U0001f98a")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []string{"t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "thist!!his\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines", "hel\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines"}, "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthist!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []string{"How", "much", "wowod", "a", "chuck", "if", "a", "woodchuck", "could", "chuck", "How", "much"}, "HowmuchwowodachuckifawoodchuckcouldchuckHowmuch")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []string{"Dywnt\U0001f9a2", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989Hw", "\U0001f989"}, "Dywnt\U0001f9a2\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989Hw\U0001f989")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []string{"Hello123orld!", "f", "Hello123orld!"}, "Hello123orld!fHello123orld!")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []string{"How", "much", "wood", "", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "wood"}, "Howmuchwoodawoodchuckchuckifawoodchuckwood")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []string{"How", "much", "11", "wood", "a", "woodchucmucchk", "if", "a", "could", "wood"}, "Howmuch11woodawoodchucmucchkifacouldwood")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []string{"\U0001f31e", "this", "\U0001f9d0", "spcaces", "\U0001f43c\U0001f43c", "\U0001f98a", "\U0001f43ccharacters"}, "\U0001f31ethis\U0001f9d0spcaces\U0001f43c\U0001f43c\U0001f98a\U0001f43ccharacters")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []string{"\U0001f31e", "this", "\U0001f9d0\U0001f9d0", "spaces", "\u2605", "!"}, "\U0001f31ethis\U0001f9d0\U0001f9d0spaces\u2605!")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []string{"\U0001f43b\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422", "\U0001f43c\U0001f43c", "\U0001f43b\U0001f43b", "\U0001f43bDywneedst"}, "\U0001f43b\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422\U0001f43c\U0001f43c\U0001f43b\U0001f43b\U0001f43bDywneedst")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []string{"woood", "How", "much", "wood", "into", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "coucouldthis\nce\nnewlinesld", "chuck", "wood", "wood", "much", "a"}, "wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcoucouldthis\nce\nnewlinesldchuckwoodwoodmucha")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []string{"\U0001f981", "\U0001f989Hw", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f98c", "multipule", "newlins", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c", "\U0001f422"}, "\U0001f981\U0001f989Hw\U0001f98a\U0001f43c\U0001f428\U0001f98cmultipulenewlins\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c\U0001f422")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []string{"\U0001f31e", "thi\U0001f43cs", "", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!", "\U0001f31e"}, "\U0001f31ethi\U0001f43cs\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!\U0001f31e")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"\U0001f31e", "th6is", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!", "!"}, "\U0001f31eth6is\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!!")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []string{"12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "th6is", "jusmps", "12"}, "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6isjusmps12")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []string{"\U0001f98a", "newlines\U0001f99c\U0001f99c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f98anewlines\U0001f99c\U0001f99c\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []string{"this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jums", "this\nstring\nhas\nmultiple\nnewlines"}, "this\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumsthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []string{"this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\U0001f43ccharacters", "!", "\U0001f43c\U0001f43c", "\U0001f9d0"}, "this\U0001f9d0spaces\U0001f43c\U0001f43c\U0001f43ccharacters!\U0001f43c\U0001f43c\U0001f9d0")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []string{"How", "much", "wood", "couldthis\ne\nnewlines", "would", "a", "woodchuck", "coculd", "woodchuck", "could", "chuck", "wood", "much", "woodchuck"}, "Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckcoculdwoodchuckcouldchuckwoodmuchwoodchuck")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []string{"123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18", "789"}, "1234567891011131415161718789")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []string{"1", "FGgYu2", "3", "", "5", "6", "8Hellsingleo, World!", "7", "8", "9", "10", "list", "5"}, "1FGgYu23568Hellsingleo, World!78910list5")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []string{"in", "this\nstring\nhas\nmultiple\nnewlines", "jumps"}, "inthis\nstring\nhas\nmultiple\nnewlinesjumps")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []string{"How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "\U0001f42f\U0001f42f", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "woodchuck"}, "Howmuchwouldawoodchuckchuckififwoodchuck\U0001f42f\U0001f42fcouldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []string{"The", "brown", "fox", "over", "a", "dog", "quick"}, "Thebrownfoxoveradogquick")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "1or", "hello\nw14orld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworld1orhello\nw14orld")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "aab", "\U0001f989", "\U0001f42f\U0001f42f", "\U0001f428"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!aab\U0001f989\U0001f42f\U0001f42f\U0001f428")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []string{"\U0001f43b\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "between", "\U0001f43bDywneedst", "\U0001f989", "789", "\U0001f99c", "\U0001f422", "\U0001f43c\U0001f43c", "\U0001f43b\U0001f43b", "\U0001f43bDywneedst", "\U0001f981"}, "\U0001f43b\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98cbetween\U0001f43bDywneedst\U0001f989789\U0001f99c\U0001f422\U0001f43c\U0001f43c\U0001f43b\U0001f43b\U0001f43bDywneedst\U0001f981")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "\U0001f422", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "\U0001f428\U0001f428", "18", "\U0001f9a2"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989\U0001f42f\U0001f42f\U0001f42f\U0001f428\U0001f42818\U0001f9a2")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []string{"\U0001f43b", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42fspcaces", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "", "\U0001f989", "!!", "mulntiple\U0001f98c", "\U0001f422", "\U0001f989", "\U0001f42f", "\U0001f42f\U0001f42f", "\U0001f428\U0001f428", "18"}, "\U0001f43b\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42fspcaces\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!mulntiple\U0001f98c\U0001f422\U0001f989\U0001f42f\U0001f42f\U0001f42f\U0001f428\U0001f42818")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []string{"\U0001f43b8Hellsingleo,", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "couldthis\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422", "\U0001f98a"}, "\U0001f43b8Hellsingleo,\U0001f981\U0001f98a\U0001f43c\U0001f428couldthis\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422\U0001f98a")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []string{"\U0001f981", "\U0001f43c", "\U0001f99b", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "wooo\U0001f43ccharactersd", "\U0001f98c"}, "\U0001f981\U0001f43c\U0001f99bmultipule\U0001f989\U0001f99c\U0001f422wooo\U0001f43ccharactersd\U0001f98c")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []string{"1", "2", "aab", "2\U0001f98c", "4", "5", "6", "7", "1or", "8", "9", "10"}, "12aab2\U0001f98c45671or8910")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []string{"\U0001f9d0"}, "\U0001f9d0")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{"\U0001f31e", "\U0001f9d0", "this", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "coDywnesedstld", "\u2605", "!", "\U0001f31e", "\U0001f31e", "\u2605"}, "\U0001f31e\U0001f9d0this\U0001f9d0spaces\U0001f43c\U0001f43ccoDywnesedstld\u2605!\U0001f31e\U0001f31e\u2605")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []string{"\U0001f981", "\U0001f989Hw", "How", "\U0001f98a", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c"}, "\U0001f981\U0001f989HwHow\U0001f98a\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []string{"jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps"}, "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumps")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []string{"\U0001f43b", "\U0001f98a", "\U0001f43c", "\U0001f42f", "\U0001f99b", "18", "\U0001f98c", "\U0001f9a2", "\U0001f989", "!!", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f98a\U0001f43c\U0001f42f\U0001f99b18\U0001f98c\U0001f9a2\U0001f989!!\U0001f422\U0001f989")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []string{"Hello123orld!", "662\U0001f98ceeds\U0001f99c\U0001f99ct", "\U0001f43bDywneedst", "Hello, World!", "Hello, World!", "\U0001f43bDywneeedst", "Hello123orld!", "Hello, World!", "Hello123orld!"}, "Hello123orld!662\U0001f98ceeds\U0001f99c\U0001f99ct\U0001f43bDywneedstHello, World!Hello, World!\U0001f43bDywneeedstHello123orld!Hello, World!Hello123orld!")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wooood"}, "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwooood")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []string{"Ho", "much", "wowod", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "How"}, "HomuchwowodawoodchuckchuckifawoodchuckcouldchuckHow")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []string{"1", "2", "3", "4", "This", "6", "99", "\u2605", "strings", "8", "555", "", "9", "10", "li8Hellsingleo,st", "5", "6"}, "1234This699\u2605strings8555910li8Hellsingleo,st56")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "characters", "\U0001f428", "\U0001f42f", "\U0001f99b", "5", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98acharacters\U0001f428\U0001f42f\U0001f99b5\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []string{"12", "jumwowoquvSickod", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12", "jum"}, "12jumwowoquvSickodthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []string{"12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "th6is", "12", "multipule"}, "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6is12multipule")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f42f", "\U0001f99b", "", "\U0001f9a2", "\U0001f422", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f42f\U0001f99b\U0001f9a2\U0001f422\U0001f422")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []string{"\U0001f31e", "\U0001f9d0\U0001f9d0", "spaces", "\u2605", "!"}, "\U0001f31e\U0001f9d0\U0001f9d0spaces\u2605!")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []string{"How", "much", "would", "woodchuck", "chuck", "if", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "woodchuck"}, "HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []string{"1", "2", "3", "4", "6", "7", "8", "9"}, "12346789")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []string{"be", "How", "much", "would", "a", "woodchuck", "chuck", "if", "wooodchuck", "a", "woodchuck", "could"}, "beHowmuchwouldawoodchuckchuckifwooodchuckawoodchuckcould")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []string{"\U0001f43b", "\U0001f981", "\U0001f98a\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "How\U0001f98c", "minultiple\U0001f99b", "any", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42fHow\U0001f98cminultiple\U0001f99bany\U0001f99b\U0001f98c\U0001f9a2\U0001f422")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []string{"\U0001f31e", "\U0001f9d0\U0001f9d0", "8Hellsingle5woHwodo, World!", "\u2605", "strings!"}, "\U0001f31e\U0001f9d0\U0001f9d08Hellsingle5woHwodo, World!\u2605strings!")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"\u2605\U0001f9a2", "\U0001f31e", "th6is", "\U0001f9d0", "spaces", "\U0001f43c\U0001f43c", "\u2605", "!", "\U0001f31e"}, "\u2605\U0001f9a2\U0001f31eth6is\U0001f9d0spaces\U0001f43c\U0001f43c\u2605!\U0001f31e")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []string{"\U0001f600", "Jy", "$", "\U0001f31e\U0001f31e", "\U0001f9d0", "\u2605", "\U0001f308", "!"}, "\U0001f600Jy$\U0001f31e\U0001f31e\U0001f9d0\u2605\U0001f308!")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43ct!!shis\nstring\nhas\nmultiple\nnewlines", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f99c", "\U0001f422", "\U0001f98a"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43ct!!shis\nstring\nhas\nmultiple\nnewlines\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f99c\U0001f422\U0001f98a")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []string{"How", "mucuh", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "could"}, "Howmucuhwoodwouldawoodchuckchuckifacould")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []string{"\U0001f981", "\U0001f989Hw", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f99b", "\U0001f98c", "multipule", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f98c", "\U0001f428"}, "\U0001f981\U0001f989Hw\U0001f98a\U0001f43c\U0001f428\U0001f99b\U0001f98cmultipule\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f98c\U0001f428")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []string{"A", "b", "C"}, "AbC")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{"x", "Y", "z", "W", "k"}, "xYzWk")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []string{"x", "", "y", "z"}, "xyz")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []string{"x"}, "x")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []string{" "}, " ")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []string{"a", "ab", "abcd", "abcde", "abcdef"}, "aababcdabcdeabcdef")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []string{"123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18"}, "1234567891011121415161718")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11"}, "12345678910111213141516171811")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []string{"123", "456", "789", "10", "11", "12", "13", "14", "needs", "15", "16", "17", "18", "456"}, "1234567891011121314needs15161718456")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []string{"The", "quick", "brown", "strings", "fox", "jumps", "over", "the", "lazy", "dog"}, "Thequickbrownstringsfoxjumpsoverthelazydog")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"How", "much", "wood", "would", "thea", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "chuck"}, "Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckchuck")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{"123", "456", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18"}, "12345678910any11121314string15161718")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []string{"that", "a", "ab", "abc", "abcd", "abcde", "abcdef", "abc"}, "thataababcabcdabcdeabcdefabc")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []string{"123", "456", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18", "any"}, "12345678910any11121314string15161718any")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []string{"How", "much", "wood", "would", "thea", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "cchuck"}, "Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckcchuck")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []string{"a", "amuchb", "abcd", "abcde", "abcdef"}, "aamuchbabcdabcdeabcdef")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []string{"a", "ab", "abcde", "abcdef"}, "aababcdeabcdef")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []string{"a", "amuchb", "abcd"}, "aamuchbabcd")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "18", "11"}, "12345678910111213141516lazy1811")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuck")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []string{"123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123"}, "1234567891011121415161718123")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "18", "\u2605", "\U0001f308", "!", "\U0001f31e"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f18\u2605\U0001f308!\U0001f31e")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11"}, "12345678910111213141516lazy3131811")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []string{"The", "quick", "brown", "fox", "8", "jumps", "over", "the", "lazy", "dog"}, "Thequickbrownfox8jumpsoverthelazydog")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []string{"The", "qu\U0001f9d0ck", "brown", "fox", "jumps", "over", "the", "lazy", "dog"}, "Thequ\U0001f9d0ckbrownfoxjumpsoverthelazydog")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []string{"123", "456", "8789", "10", "11", "12", "\U0001f99b", "14", "15", "16", "lazy", "313", "18", "11"}, "1234568789101112\U0001f99b141516lazy3131811")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "a"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchucka")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11"}, "12345678910111213141516lazy31131811")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []string{"\U0001f43b", "\U0001f981", "\U0001f98a\U0001f98a", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f98a\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "spaces", "or", "characters", "in", "between", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweenthem")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$\U0001f43f\ufe0f\u2605\U0001f308!")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []string{"a", "ab", "abc", "abcd", "\U0001f98c", "abcde", "abcdef"}, "aababcabcd\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []string{"1", "2", "3", "", "5", "66", "8", "9", "10"}, "1235668910")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []string{"Hello, World!", "Hello, Woworldrld!"}, "Hello, World!Hello, Woworldrld!")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []string{"123", "\u2605", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"}, "123\u260545678910111213141516thealazy31131811")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []string{"ab", "abc", "abcd", "\U0001f98c\U0001f98c", "abcde", "abcdef"}, "ababcabcd\U0001f98c\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []string{"quick", "Hello, World!", "sovertrings"}, "quickHello, World!sovertrings")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []string{"thhe", "The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"}, "thheThequickbrownfoxjumpsoverthelazydog")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []string{"123", "456", "8789", "10", "11", "12", "1614", "\U0001f99b", "14", "15", "16", "lazy", "313", "18", "11"}, "12345687891011121614\U0001f99b141516lazy3131811")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "woodchuck", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "no\nnewline\nthis\nis\na..\nlong\nstring\U0001f422", "\U0001f98c", "\U0001f981", "woodchuck", "\U0001f428"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43cwoodchuck\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99cno\nnewline\nthis\nis\na..\nlong\nstring\U0001f422\U0001f98c\U0001f981woodchuck\U0001f428")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f422\U0001f989")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"}, "12345678910111213141516thealazy31131811")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []string{"123", "789", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18"}, "123789101112131415123161718")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []string{"313", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"}, "313hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11", "16"}, "12345678910111213141516lazy3113181116")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []string{"ab", "abc", "abcd", "\U0001f98c", "abcde", "abcdef"}, "ababcabcd\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f43b")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []string{"\U0001f99c", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "\U0001f99cmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []string{"a", "amuchb", "abcd", "chb", "abcde", "abcdef"}, "aamuchbabcdchbabcdeabcdef")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []string{"123", "456", "789", "10", "11", "12", "111", "13", "14", "15", "115", "16", "17", "18"}, "123456789101112111131415115161718")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []string{"How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11"}, "1234567891078111long13141516lazy3131811")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []string{"123", "456", "789", "10", "11", "12", "13", "14", "115", "16", "lazy", "3113", "18", "11", "16"}, "123456789101112131411516lazy3113181116")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "10"}, "12345678910111213141516lazy313181110")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []string{"123", "456", "1amuchb0", "789", "10", "11", "12", "14", "15", "16", "17", "18"}, "1234561amuchb07891011121415161718")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "spaces", "or", "characters", "in", "between", "iin", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweeniinthem")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []string{"This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "or", "characters", "in", "between", "iin", "them"}, "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyorcharactersinbetweeniinthem")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []string{"1", "2", "3", "", "66", "8", "11", "9", "10"}, "12366811910")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "if", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []string{"How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"}, "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwoodmuch")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"}, "12345678910111213141516lazy3131811110")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []string{"\U0001f43b", "chuck", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "\U0001f43bchuck\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []string{"123", "456", "114", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18"}, "12345611478910any11121314string15161718")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []string{"123", "456", "10", "11", "12", "13", "14", "15", "1", "17"}, "123456101112131415117")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f981any", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f981any\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f422\U0001f989")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []string{"The", "qu\U0001f9d0ck", "brown", "spaces", "fox", "jumps", "the", "lazy", "dog"}, "Thequ\U0001f9d0ckbrownspacesfoxjumpsthelazydog")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []string{"chara1longcters", "hello\nworld", "characters", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"}, "chara1longctershello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []string{"123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18", "123"}, "12345678910111211415161718123")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"This", "is", "a", "long", "list", "of", "strings", "needs", "tto", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "or", "characters", "hello\nworld", "in", "between", "them"}, "Thisisalonglistofstringsneedsttobeconcatenatedintoasinglestringwithoutanyextraorcharactershello\nworldinbetweenthem")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"How", "much", "wood", "would", "\U0001f98ca", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "chuck"}, "Howmuchwoodwould\U0001f98cawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f981"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f981")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{"abc", "abcd", "\U0001f98c", "abcde", "abcdef", "abc"}, "abcabcd\U0001f98cabcdeabcdefabc")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "11"}, "1234567891078111long13141516lazy313181111")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"qu\U0001f9d0ck", "brown", "spaces", "fox", "jumps", "the", "lazy", "dog"}, "qu\U0001f9d0ckbrownspacesfoxjumpsthelazydog")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "17", "18"}, "123456789\U0001f98c1112131415161718")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "world", "11"}, "1234567891078111long13141516lazy31318world11")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f99c\U0001f422\U0001f989\U0001f43b")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []string{"The", "qu\U0001f9d0ck", "brown", "spaces", "fox", "jumps", "lazy", "dog", "The"}, "Thequ\U0001f9d0ckbrownspacesfoxjumpslazydogThe")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c", "9"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c9")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []string{"How", "much", "wood", "cck", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"}, "Howmuchwoodcckwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"hello", "a", "ammuchb", "amuchb", "abcd"}, "helloaammuchbamuchbabcd")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []string{"quick", "\U0001f99c", "Hello, World!", "sovertrings"}, "quick\U0001f99cHello, World!sovertrings")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []string{"ab", "abc", "abcd", "betweenab", "\U0001f98c\U0001f98c", "abcde", "abcdef"}, "ababcabcdbetweenab\U0001f98c\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f989", "9", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f9899\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []string{"that", "a", "ab", "abc", "abcd", "abcde", "abcdef", "abc", "a"}, "thataababcabcdabcdeabcdefabca")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "wocodchuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"}, "Howmuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []string{"a", "ab", "abc", "abcd", "\U0001f98c", "abcde", "abc8789d", "abcdef"}, "aababcabcd\U0001f98cabcdeabc8789dabcdef")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []string{"a", "ab", "abc", "abcd", "\U0001f98c", "abcde", "ab", "\U0001f98c"}, "aababcabcd\U0001f98cabcdeab\U0001f98c")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []string{"123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "17", "18", "13"}, "123456789\U0001f98c111213141516171813")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []string{"123", "456", "789", "10", "11", "12", "111", "13", "14", "15", "115", "16", "18"}, "1234567891011121111314151151618")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []string{"313", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"}, "313this\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "cotheauld", "chuck", "wood", "chuck"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuckcotheauldchuckwoodchuck")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []string{"chara1longHello, Woworldrld!rs", "hello\nworld", "characters", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"}, "chara1longHello, Woworldrld!rshello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []string{"111", "123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18", "123"}, "11112345678910111211415161718123")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []string{"ab", "abc", "abcd", "\U0001f98c\U0001f98c", "abcde", "abcdef", "abcde"}, "ababcabcd\U0001f98c\U0001f98cabcdeabcdefabcde")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []string{"1", "2", "3", "", "66", "8", "11", "9", "10", "2"}, "123668119102")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []string{"123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "14"}, "12345610111213141511714")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []string{"123", "amuchb", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789"}, "123amuchb7891078111long13141516lazy3131811789")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789", "13"}, "1234567891078111long13141516lazy313181178913")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []string{"woodch8789uck", "How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "wood"}, "woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwood")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []string{"a", "amuchb", "chb", "313", "abcdef"}, "aamuchbchb313abcdef")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []string{"123", "456", "that", "10", "11", "12", "fox", "13", "14", "15", "16", "lazy", "18", "be"}, "123456that101112fox13141516lazy18be")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []string{"1", "2", "3", "", "66", "8", "11", "9", "10", "2", "10"}, "12366811910210")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []string{"The", "quick", "brown", "xfox", "8", "jumps", "over", "the", "lazy", "dog"}, "Thequickbrownxfox8jumpsoverthelazydog")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []string{"123", "456", "789", "10", "11", "14", "15", "16", "17", "18"}, "12345678910111415161718")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "The", "lazy", "313", "18", "11", "11"}, "1234567891078111long13141516Thelazy313181111")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "10"}, "1234567891011121314151617181110")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []string{"1", "2", "3", "", "66", "8", "11", "9", "10", "9"}, "123668119109")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []string{"123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"}, "1231645678910111213141516lazy3131811110")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []string{"amucmhb", "a", "amuchb", "abcd"}, "amucmhbaamuchbabcd")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []string{"123", "456", "10", "11", "12", "13", "144", "15", "1", "17"}, "1234561011121314415117")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []string{"thhe", "The", "quick", "brown", "fox", "jupmps", "over", "the", "lazy", "dog"}, "thheThequickbrownfoxjupmpsoverthelazydog")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f428", "\U0001f42f", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f428\U0001f42f\U0001f98c\U0001f9a2\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []string{"123", "no", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"}, "123no78910111213141516thealazy31131811")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []string{"\U0001f43b", "\U0001f981", "10", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f9a2", "12", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f98110\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f9a212\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []string{"123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "without", "18", "13", "12"}, "123456789\U0001f98c111213141516without181312")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []string{"chtock", "\U0001f43b", "chuck", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "chtock\U0001f43bchuck\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []string{"\U0001f43b", "\U0001f981", "\U0001f98c\U0001f98c", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422How", "\U0001f98c"}, "\U0001f43b\U0001f981\U0001f98c\U0001f98c\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422How\U0001f98c")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []string{"single", "ab", "abcde", "abcdef"}, "singleababcdeabcdef")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []string{"123", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18"}, "123789101112131415161718")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13"}, "1234567891078111long1314115166313181178913")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"thhe", "The", "quick", "brown", "fox", "jupmps", "over", "the", "dog"}, "thheThequickbrownfoxjupmpsoverthedog")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "10", "123"}, "1234567891078111long131411516631318117891310123")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []string{"\U0001f43b", "chuck", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c", "\U0001f43c"}, "\U0001f43bchuck\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c9\U0001f989\U0001f99c\U0001f422\U0001f98c\U0001f43c")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f43f\ufe0f", "\u2605", "!"}, "\U0001f600\U0001f31e$\U0001f43f\ufe0f\u2605!")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []string{"1", "2", "3", "", "5", "8", "9", "10"}, "12358910")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []string{"123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15"}, "1231645678910111213141516lazy313181111015")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []string{"123", "456", "789", "10", "11", "12", "13", "15", "16", "17", "18", "11"}, "123456789101112131516171811")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []string{"a", "ab", "abcd", "\U0001f98c", "abcde", "achara1longctersbc8789d", "abcdef"}, "aababcd\U0001f98cabcdeachara1longctersbc8789dabcdef")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []string{"1", "2", "3", "", "5", "66", "8", "9", "3jupmps", "10"}, "123566893jupmps10")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []string{"789", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18"}, "789101112131415123161718")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []string{"no", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18"}, "no78910111213141516thealazy311318")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []string{"123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"}, "123133456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "18"}, "12345678910111213141516171818")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []string{"woodch8789uck", "How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "wood", "wood"}, "woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwoodwood")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "woodchuck"}, "Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwoodchuck")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []string{"extra123", "456", "between789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"}, "extra123456between78910111213141516lazy3131811110")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "much", "313", "18", "11", "10", "10"}, "12345678910111213141516lazymuch31318111010")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []string{"a", "ab", "abcde", "abcdef", "abcde"}, "aababcdeabcdefabcde")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []string{"qu\U0001f9d0ck", "brown", "spaces", "fox", "jumps", "the", "this\nstring\nhas\nmultiple\nnewlines", "dog"}, "qu\U0001f9d0ckbrownspacesfoxjumpsthethis\nstring\nhas\nmultiple\nnewlinesdog")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []string{"hello\nwrld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nwrldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []string{"How", "much", "wood", "would", "\U0001f98ca", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "chuck"}, "Howmuchwoodwould\U0001f98cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []string{"cotheauld14", "no", "789", "10", "11", "13", "14", "15", "16", "thea", "lazy", "3113", "18"}, "cotheauld14no789101113141516thealazy311318")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []string{"The", "qu\U0001f9d0ck", "brown", "sspaces", "fox", "jumps", "lazy", "dog", "The"}, "Thequ\U0001f9d0ckbrownsspacesfoxjumpslazydogThe")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []string{"123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "133", "16", "without", "18", "13", "133", "12", "12"}, "123456789\U0001f98c1112131413316without18131331212")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "78"}, "1234567891078111long131411516631318117891378")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f422")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []string{"123", "amuchb", "789", "10", "78", "newlines", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789"}, "123amuchb7891078newlines1long13141516lazy3131811789")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []string{"much", "wood", "would", "\U0001f43c", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "a"}, "muchwoodwould\U0001f43cawoodchuckchuckifawoodchuckcouldchuckwoodchucka")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []string{"How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood"}, "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcoulldchuckwood")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "coulld", "woodchuck", "could", "chuck", "wood", "chuck", "a", "a"}, "Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckaa")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []string{"6", "123", "456", "789", "10", "11", "12", "13", "14", "115", "16", "lazy", "much", "313", "18", "11", "10", "10"}, "6123456789101112131411516lazymuch31318111010")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []string{"Ho", "much", "wood", "would", "a", "woodchuck", "chuck", "wocodchuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"}, "Homuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []string{"amucmhb", "a", "!amuchb", "abcd"}, "amucmhba!amuchbabcd")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []string{"123", "56", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11"}, "1235678910111213141516lazy3131811")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "18", "\u2605", "\U0001f308", "!", "\U0001f31e", "18"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f18\u2605\U0001f308!\U0001f31e18")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []string{"How", "much", "wood", "would", "\U0001f98ca", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck"}, "Howmuchwoodwould\U0001f98cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuck")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []string{"123", "456", "\U0001f98c", "11", "12", "13", "14", "15", "16", "17", "18", "114"}, "123456\U0001f98c1112131415161718114")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []string{"123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "abc8789d"}, "123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []string{"no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18"}, "no78910111213141516lazy311318")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []string{"a", "ab", "abcd", "abcde", "abcdef", "abcd"}, "aababcdabcdeabcdefabcd")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []string{"hello", "amhb", "a", "ammuchb", "amuchb", "abcd"}, "helloamhbaammuchbamuchbabcd")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []string{"123", "456", "1a..", "789", "10", "11", "100", "\U0001f981any", "1", "14", "15", "16", "17", "18", "123"}, "1234561a..7891011100\U0001f981any11415161718123")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "amucmhb", "17", "18", "18"}, "12345678910111213141516amucmhb171818")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []string{"How", "much", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood", "chuck"}, "Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuck")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "18", "456"}, "12345678910111213141516171818456")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []string{"123", "456", "789", "\U0001f98c", "111", "12", "13", "14", "15", "16", "17", "18"}, "123456789\U0001f98c11112131415161718")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []string{"123", "6", "10", "11", "12", "13", "14", "15", "16", "lazy", "18", "11", "10"}, "123610111213141516lazy181110")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11", "3113"}, "12345678910111213141516thealazy311318113113")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []string{"123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "abc8789d", "11"}, "123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d11")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []string{"123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"}, "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []string{"123", "456", "789", "10", "11", "12", "13", "15", "16", "17", "18", "11", "11"}, "12345678910111213151617181111")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []string{"chtock", "\U0001f43b", "8789", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "chtock\U0001f43b8789\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "strings", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f981"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99bstrings\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f981")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f99b", "9"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f99b9")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []string{"123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "144", "15", "1", "17", "15"}, "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121441511715")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []string{"1", "chara1longcters", "3", "", "66", "8", "the", "9", "10"}, "1chara1longcters3668the910")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []string{"brownthis\nstring\nhas\nmultiple\nnewlines7789", "1", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "no\nnewline\nthis\nis\na..\nlong\nstring"}, "brownthis\nstring\nhas\nmultiple\nnewlines77891hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringno\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []string{"a", "\U0001f99b", "abc", "abcd", "abcdef", "ab"}, "a\U0001f99babcabcdabcdefab")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []string{"How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "coulld", "chuck", "wood", "wood"}, "Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwoodwood")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []string{"1", "2", "3", "", "456", "66", "8", "11", "9", "10", ""}, "12345666811910")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []string{"abc", "no\nnewline\nthis\nis\na..\nlong\nstring\U0001f422", "abcd", "\U0001f98c", "abcde", "abcdef", "abc", "no\nnewline\nthis\nis\na..\nlong\nstring\U0001f422"}, "abcno\nnewline\nthis\nis\na..\nlong\nstring\U0001f422abcd\U0001f98cabcdeabcdefabcno\nnewline\nthis\nis\na..\nlong\nstring\U0001f422")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []string{"123", "456", "1amuchb0", "7abcde89", "10", "118", "11", "12", "14", "15", "16", "17", "18"}, "1234561amuchb07abcde891011811121415161718")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "1jupmps0"}, "12345678910111213141516lazy31318111jupmps0")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []string{"123", "789", "10", "11", "12", "13", "\U0001f98c\U0001f98c", "16", "17", "18"}, "12378910111213\U0001f98c\U0001f98c161718")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []string{"123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "1"}, "1234561011121314151171")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "77\U0001f422", "\U0001f989", "\U0001f43b", "\U0001f43b", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c77\U0001f422\U0001f989\U0001f43b\U0001f43b\U0001f43b")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []string{"123", "456", "1amuchb0", "7abcde89", "10", "118", "11", "12", "14", "15", "16", "17", "18", "11"}, "1234561amuchb07abcde89101181112141516171811")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []string{"How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"}, "Howmuchwoodwouldachuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []string{"123", "456", "789", "10", "11", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11", "3113"}, "123456789101113141516thealazy311318113113")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []string{"123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123"}, "123457891011121415161718123")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []string{"123", "456", "789", "10", "11", "12", "15", "16", "17", "18"}, "12345678910111215161718")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []string{"789", "10", "6", "11", "12", "13", "14", "15", "123", "12abc3", "16", "17", "18"}, "789106111213141512312abc3161718")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []string{"456", "789", "10", "11", "12", "13", "17", "18", "11", "123!amuchb", "11"}, "45678910111213171811123!amuchb11")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []string{"The", "qu\U0001f9d0ck", "brown", "spaces", "fox", "the", "lazy", "dog"}, "Thequ\U0001f9d0ckbrownspacesfoxthelazydog")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []string{"between", "789", "10", "11", "12", "13", "\U0001f98c\U0001f98c", "16", "17", "18"}, "between78910111213\U0001f98c\U0001f98c161718")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []string{"123", "456", "789", "10", "11", "12", "spaces", "13", "14", "15", "16", "17", "18", "15", "10"}, "123456789101112spaces1314151617181510")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []string{"456", "789", "10", "11", "12", "13", "17", "18", "11", "123!amuchb", "11", "123!amuchb"}, "45678910111213171811123!amuchb11123!amuchb")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []string{"single", "aab", "abcde", "abcdef"}, "singleaababcdeabcdef")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []string{"123", "6", "11", "12", "13", "14", "15", "16", "lazy", "18", "11", "10"}, "1236111213141516lazy181110")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []string{"Hello, World!", "Hello, Waborld!", "Hello, Woworldrld!"}, "Hello, World!Hello, Waborld!Hello, Woworldrld!")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []string{"123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "3jupmps", "11", "12", "13", "144", "15", "1", "abc8789d"}, "123133456456no\nnewline\nthis\nis\na..\nlong\nstring103jupmps111213144151abc8789d")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []string{"a", "amuchb", "abcd", "amuchb"}, "aamuchbabcdamuchb")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []string{"123", "456", "1amuchb0", "789", "10", "11", "12", "14", "16", "117", "18"}, "1234561amuchb0789101112141611718")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []string{"abcdefHello, Woworldrld!", "a", "ab", "abc", "abcd", "\U0001f98c", "abcde", "abcdef"}, "abcdefHello, Woworldrld!aababcabcd\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []string{"a", "ab", "abcde", "abcdef", "this", "a"}, "aababcdeabcdefthisa")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []string{"123", "456", "789", "10", "11", "12", "14", "15", "16", "17"}, "12345678910111214151617")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []string{"How", "much", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood", "chuck", "much"}, "Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuckmuch")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "9", "\U0001f989", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c9\U0001f989\U0001f422\U0001f989")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []string{"123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "abc878Dr\U0001f99b9d", "10", "3jupmps", "11", "12", "13", "144", "15", "1", "abc8789d", "15"}, "123133456456no\nnewline\nthis\nis\na..\nlong\nstringabc878Dr\U0001f99b9d103jupmps111213144151abc8789d15")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "a"}, "12345678910111213141516171811a")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f422")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []string{"How", "much", "wood", "\U0001f98ca", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "1amuchb0chuck", "woodchuck", "much", "chuck"}, "Howmuchwood\U0001f98cawoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuck")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []string{"a", "amuchb", "abcd", "abcde", "abcdef", "abcdef"}, "aamuchbabcdabcdeabcdefabcdef")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []string{"hello\nwrld", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nwrldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []string{"a", "ab", "abcde", "abcde"}, "aababcdeabcde")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []string{"12", "456", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10"}, "124567891011121314lazyy1516thealazy31131811311310")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []string{"123", "6", "10", "11", "12", "13", "14", "15", "lazy", "18", "11", "10"}, "1236101112131415lazy181110")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []string{"12", "456", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10", "12"}, "124567891011121314lazyy1516thealazy3113181131131012")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []string{"123", "456", "10", "11", "13", "14", "15", "1", "17", "14"}, "123456101113141511714")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []string{"123", "456", "8789", "10", "11", "12", "1614", "\U0001f99b", "14", "15", "16", "3123", "lazy", "313", "18", "11"}, "12345687891011121614\U0001f99b1415163123lazy3131811")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []string{"The", "quick", "brown", "strings", "fox", "jumps", "over", "the", "lazy", "dog", "the"}, "Thequickbrownstringsfoxjumpsoverthelazydogthe")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "\U0001f989", "\U0001f99b\U0001f99b", "9", "\U0001f989", "\U0001f99c", "\U0001f422"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a2\U0001f989\U0001f99b\U0001f99b9\U0001f989\U0001f99c\U0001f422")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []string{"How", "much", "wood", "would", "\U0001f98ca", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck", "woodchuck"}, "Howmuchwoodwould\U0001f98cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "14", "could", "chuck", "wood", "chuck", "a"}, "Howmuchwoodwouldawoodchuckchuckifawoodchuck14couldchuckwoodchucka")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []string{"no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18", "18"}, "no78910111213141516lazy31131818")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []string{"123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18characters", "123"}, "12345678910111211415161718characters123")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []string{"123", "456", "", "7879", "10", "78", "11", "1long", "13", "1", "15", "16", "lazy", "313", "18", "11"}, "12345678791078111long1311516lazy3131811")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "18", "\u2605", "\U0001f308", "!", "achara1longctersbc8789d", "\U0001f31e"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f18\u2605\U0001f308!achara1longctersbc8789d\U0001f31e")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []string{"quick", "\U0001f99c", "Hello, World!", "sovertrings", "quick"}, "quick\U0001f99cHello, World!sovertringsquick")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []string{"How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "coulld", "chuck", "woood", "wood"}, "Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwooodwood")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []string{"a", "ab18characters", "ab", "abcd", "\U0001f98c", "\U0001f42f", "abcde", "achara1longctersbc8789d", "abcdef"}, "aab18charactersababcd\U0001f98c\U0001f42fabcdeachara1longctersbc8789dabcdef")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f422\U0001f989")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []string{"chtock", "\U0001f43b", "chuck", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f42f", "\U0001f99b", "", "\U0001f98c", "\U0001f9a2", "9", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f98c"}, "chtock\U0001f43bchuck\U0001f981\U0001f98a\U0001f43c\U0001f42f\U0001f99b\U0001f98c\U0001f9a29\U0001f989\U0001f99c\U0001f422\U0001f98c")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []string{"a", "abc1amuchb0d", "amuchb", "abcd"}, "aabc1amuchb0damuchbabcd")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "couldd", "a", "woodchuck", "could", "chuck", "wood", "woodchuck"}, "Howmuchwoodwouisldifwoodchuckchuckifcoulddawoodchuckcouldchuckwoodwoodchuck")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []string{"456", "789", "10", "11", "12", "13", "17", "78", "11", "123!amuchb", "11", "123!amuchb"}, "45678910111213177811123!amuchb11123!amuchb")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "cotheauld", "chuck", "wood", "chuck"}, "Howmuchwoodwouldawoodchuckchuckawoodchuckcotheauldchuckwoodchuck")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []string{"The", "qu\U0001f9d0ck", "brown", "spaces", "fox", "the", "lazy", "fox"}, "Thequ\U0001f9d0ckbrownspacesfoxthelazyfox")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []string{"a", "ab", "abcde", "ab13cde"}, "aababcdeab13cde")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []string{"a", "ab", "abc", "abcd", "\U0001f98c", "abcde", "abc8789d", "abcdef", "abcd"}, "aababcabcd\U0001f98cabcdeabc8789dabcdefabcd")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []string{"123", "789", "10", "11", "12", "13", "\U0001f98c\U0001f98c", "16", "1", "18"}, "12378910111213\U0001f98c\U0001f98c16118")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []string{"123", "456", "that", "10", "11", "12", "fox", "13", "wouisld", "14", "characters", "15", "16", "lazy", "18", "be"}, "123456that101112fox13wouisld14characters1516lazy18be")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []string{"111", "123", "456", "789", "10", "11", "12", "1", "14", "15", "world", "17", "18", "123"}, "11112345678910111211415world1718123")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []string{"456", "10", "11", "12", "18characters10", "13", "14", "15", "1", "17", "14"}, "45610111218characters1013141511714")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []string{"123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "12"}, "12345610111213141511712")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []string{"123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "or", "18", "123"}, "1234578910111214151617or18123")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []string{"a", "aa..b", "abc", "abcd", "\U0001f98c", "abcde", "abcdef"}, "aaa..babcabcd\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []string{"12", "cckS", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10"}, "12cckS7891011121314lazyy1516thealazy31131811311310")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []string{"123", "456", "789", "10", "11", "12", "13", "14", "1ab18characters5", "16", "17", "18"}, "12345678910111213141ab18characters5161718")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []string{"hello\nworld", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"}, "hello\nworldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []string{"456", "789", "10", "11", "12", "113", "17", "woodch8789uck", "11", "123!amuchb", "11", "123!amuchb"}, "45678910111211317woodch8789uck11123!amuchb11123!amuchb")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []string{"123", "456", "1a..", "789", "10", "11", "100", "\U0001f981any", "1", "14", "15", "16", "17", "18", "123", "\U0001f981any", "16"}, "1234561a..7891011100\U0001f981any11415161718123\U0001f981any16")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []string{"123", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"}, "123456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []string{"\U0001f600", "\U0001f31e", "$", "!!", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "!"}, "\U0001f600\U0001f31e$!!\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308!")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []string{"123", "456", "789", "10", "111", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11"}, "12345678910111111213141516lazy31131811")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []string{"123", "amuchb", "789", "10", "78", "newlines", "1long", "13", "14", "15", "16", "lazy", "iif3\U0001f9d0", "18", "11", "789"}, "123amuchb7891078newlines1long13141516lazyiif3\U0001f9d01811789")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []string{"The", "qu\U0001f9d0ck", "brown", "fox", "jumps", "the", "lazy", "dog", "dog"}, "Thequ\U0001f9d0ckbrownfoxjumpsthelazydogdog")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []string{"123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123", "11"}, "12345789101112141516171812311")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f422\U0001f422", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f422", "\U0001f989"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f422\U0001f422\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f422\U0001f989")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []string{"The", "quick", "brown", "strings66trsings", "fox", "jumps", "over", "the", "lazy", "dog"}, "Thequickbrownstrings66trsingsfoxjumpsoverthelazydog")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []string{"123", "789", "10", "11", "12", "13", "14", "16", "17", "18"}, "1237891011121314161718")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f9a2", "9", "1", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f981"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f9a291\U0001f989\U0001f99c\U0001f422\U0001f981")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []string{"How", "much", "wood", "would", "\U0001f98ca", "mucch", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck", "woodchuck"}, "Howmuchwoodwould\U0001f98camucchwoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f422\U0001f422", "\U0001f98c", "\U0001f989", "\U0001f99c", "\U0001f422", "\U0001f989", "\U0001f422", "\U0001f989", "\U0001f43c"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f422\U0001f422\U0001f98c\U0001f989\U0001f99c\U0001f422\U0001f989\U0001f422\U0001f989\U0001f43c")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []string{"much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "wouisld"}, "muchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwouisld")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []string{"much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck"}, "muchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []string{"\U0001f43b", "\U0001f981", "10", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f9a2", "12", "\U0001f99c", "\U0001f422", "\U0001f43b"}, "\U0001f43b\U0001f98110\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f9a212\U0001f99c\U0001f422\U0001f43b")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []string{"123", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18", "11"}, "12310111213141512316171811")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "wouisold", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckifawouisoldwoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []string{"\U0001f600", "\U0001f31e", "$", "\U0001f9d0", "\U0001f43f\ufe0f", "18", "\u2605", "!", "\U0001f31e"}, "\U0001f600\U0001f31e$\U0001f9d0\U0001f43f\ufe0f18\u2605!\U0001f31e")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []string{"The", "quick", "brown", "fox", "jumps", "laz\U0001f98cy", "over", "the", "lazy", "dog"}, "Thequickbrownfoxjumpslaz\U0001f98cyoverthelazydog")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "a", "15", "123"}, "12345678910111213141516171811a15123")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "aHw", "woodchuck", "could", "chuck", "wood"}, "HowmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifaHwwoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []string{"123", "789", "10", "11", "12", "", "\U0001f42f", "13", "15", "123", "16", "17", "18"}, "123789101112\U0001f42f1315123161718")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []string{"\U0001f43b", "\U0001f981", "\U0001f98a", "\U0001f43c", "\U0001f428", "\U0001f42f", "\U0001f99b", "\U0001f98c", "\U0001f989", "\U0001f99c", "77\U0001f422", "abcdefHello, Woworldrld!\U0001f31e\U0001f43b", "\U0001f43b", "\U0001f43b"}, "\U0001f43b\U0001f981\U0001f98a\U0001f43c\U0001f428\U0001f42f\U0001f99b\U0001f98c\U0001f989\U0001f99c77\U0001f422abcdefHello, Woworldrld!\U0001f31e\U0001f43b\U0001f43b\U0001f43b")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []string{"123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "10", "123", "456"}, "1234567891078111long131411516631318117891310123456")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "a", "woodchuck", "could", "chuck", "wood"}, "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodawoodchuckcouldchuckwood")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []string{"123", "456", "789", "10", "1cotheauld14", "12", "14", "15", "this\nstring\nhas\nmultiple\nnewlines", "16", "17", "18"}, "123456789101cotheauld14121415this\nstring\nhas\nmultiple\nnewlines161718")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []string{"12newlines77893", "456", "10", "11", "12", "13", "144", "15", "1", "17"}, "12newlines778934561011121314415117")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []string{"How", "much", "wood", "\U0001f98ca", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "1amuchb0chuck", "woodchuck", "much", "chuck", "woodchuck"}, "Howmuchwood\U0001f98cawoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuckwoodchuck")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []string{"no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18", "3113"}, "no78910111213141516lazy3113183113")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []string{"1123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "17", "18"}, "1123456789\U0001f98c1112131415161718")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []string{"no", "789", "10", "11", "extra123", "12", "14", "15", "16", "", "3113", "18"}, "no7891011extra12312141516311318")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []string{"123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17", "1", "123"}, "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151171123")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []string{"quick", "\U0001f99c", "144", "Hello, World!", "sovertrings"}, "quick\U0001f99c144Hello, World!sovertrings")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []string{"123", "6", "10", "11", "1", "13", "14", "15", "qX", "\U0001f98a", "11", "10"}, "123610111131415qX\U0001f98a1110")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []string{"hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []string{"123", "456", "1amuchb0", "789", "10", "11", "12", "14", "16", "117", "8789", "18"}, "1234561amuchb07891011121416117878918")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []string{"123", "456", "7989", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "78", "18"}, "12345679891078111long13141151663131811789137818")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []string{"123", "456", "1a..", "789", "10", "11", "100", "\U0001f981any", "1", "14", "15", "16", "17", "18", "123", "123"}, "1234561a..7891011100\U0001f981any11415161718123123")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []string{"123", "no", "789", "10", "11", "12", "13", "14", "15woodch8789uck", "16", "thea", "lazy", "3113", "laaoQsy", "18", "11", "laaoQsy"}, "123no789101112131415woodch8789uck16thealazy3113laaoQsy1811laaoQsy")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []string{"quick", "Hello, World!", "sovertrings", "sovertrings"}, "quickHello, World!sovertringssovertrings")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []string{"123", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "without", "18", "13", "12", "13", "13"}, "123456789\U0001f98c111213141516without1813121313")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []string{"How", "much", "wood", "would", "\U0001f98ca", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "odchuck", "much", "chuck"}, "Howmuchwoodwould\U0001f98cawoodchuckchuckifawoodchuckcouldchuckwoodchuckodchuckmuchchuck")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []string{"hello\nworld", "newlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"}, "hello\nworldnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []string{"a", "amumchb", "abcd", "amuchb"}, "aamumchbabcdamuchb")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []string{"456", "10", "11", "12", "18characters10", "13", "14", "15", "1", "17", "14", "1"}, "45610111218characters10131415117141")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []string{"\U0001f99c", "Hello, World!", "sovertrings", "cuvYLYH", "quick"}, "\U0001f99cHello, World!sovertringscuvYLYHquick")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []string{"123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15", "456"}, "1231645678910111213141516lazy313181111015456")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []string{"123", "16", "456", "789", "10", "11", "Hello, Woworldrld!", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15"}, "123164567891011Hello, Woworldrld!1213141516lazy313181111015")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []string{"123", "456", "789", "10", "11", "12", "15", "16", "17", "18", "123"}, "12345678910111215161718123")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []string{"123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "456"}, "123456789101112131415161718456")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []string{"123", "456", "10", "11", "12", "13", "14", "15", "16", "amucmhb", "17", "18", "18"}, "12345610111213141516amucmhb171818")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []string{"1", "33", "2", "3", "", "5", "66", "8", "9", "3jupmps", "10", "2"}, "13323566893jupmps102")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []string{"How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "coulld", "woodchuck", "could", "chuck", "wood", "chuck", "a", "chubrownthisck", "a"}, "Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckachubrownthiscka")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []string{"How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "a", "woodchuck", "could", "chuck"}, "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuck")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []string{"123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17", "456no\nnewline\nthis\nis\na..\nlong\nstring"}, "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117456no\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []string{"123", "456", "789", "111", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11"}, "12345678911178111long13141516lazy3131811")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []string{"\U0001f600", "\U0001f31e", "$", "!!", "\U0001f9d0", "\U0001f43f\ufe0f", "\u2605", "\U0001f308", "114\U0001f600", "!"}, "\U0001f600\U0001f31e$!!\U0001f9d0\U0001f43f\ufe0f\u2605\U0001f308114\U0001f600!")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []string{"313", "456no", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"}, "313456nothis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []string{"123", "454", "789", "10", "11", "13", "14", "1ab18characters5", "16", "17", "18", "14"}, "123454789101113141ab18characters516171814")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []string{"1123", "9789", "456", "789", "\U0001f98c", "11", "12", "13", "14", "15", "16", "17", "18", "11"}, "11239789456789\U0001f98c111213141516171811")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []string{"123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123", "11"}, "123456789101112141516171812311")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []string{"313", "this\nstring\nhas\nmultiple\nnewlines"}, "313this\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []string{"chara1longHello, Woworldrld!rs", "hello\nworld", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"}, "chara1longHello, Woworldrld!rshello\nworldno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []string{"a", "aa..b", "abc", "\U0001f98c", "abcde", "abcdef"}, "aaa..babc\U0001f98cabcdeabcdef")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []string{"Hello, World!", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "hello\nworld", "hello\nworld"}, "Hello, World!hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringhello\nworldhello\nworld")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []string{"2", "3", "", "5", "66", "8", "9", "3jupmps", "10"}, "23566893jupmps10")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []string{"1", "33", "2", "3", "", "5", "66", "8", "9", "10", "2"}, "1332356689102")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []string{"789", "10", "11", "extra123", "12", "14", "15", "16", "", "3113", "18"}, "7891011extra12312141516311318")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []string{"The", "qu\U0001f9d0ck", "brown", "spaces", "fox", "jumps", "if", "lazy", "dog", "The"}, "Thequ\U0001f9d0ckbrownspacesfoxjumpsiflazydogThe")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []string{"amucmhb", "a", "amuchb", "1jupmps0"}, "amucmhbaamuchb1jupmps0")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []string{"\U0001f600", "\U0001f31e", "$", "10", "\U0001f9d0", "\U0001f43f\ufe0f", "18", "\u2605", "!", "\U0001f31e"}, "\U0001f600\U0001f31e$10\U0001f9d0\U0001f43f\ufe0f18\u2605!\U0001f31e")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
}
