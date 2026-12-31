require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, strings, expected)
    got = concatenate(strings)
    return if expected == got

    flunk("case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, [], "")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["x", "y", "z"], "xyz")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, ["x", "y", "z", "w", "k"], "xyzwk")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["apple", "banana", "orange"], "applebananaorange")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["python", "is", "a", "great", "language"], "pythonisagreatlanguage")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["Rock", "Paper", "Scissors"], "RockPaperScissors")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ["123", "456", "789"], "123456789")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, ["Hello"], "Hello")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["hello"], "hello")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, ["", "world"], "world")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["Python", "is", "a", "programming", "language"], "Pythonisaprogramminglanguage")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["a"], "a")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["", "", ""], "")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["python", "is", "pythonhello", "a", "great", "language", "is"], "pythonispythonhelloagreatlanguageis")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["", "Hello", "world"], "Helloworld")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, ["python", "is", "pythonhello", "a", "pyothonhello", "great", "language", "is"], "pythonispythonhelloapyothonhellogreatlanguageis")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, ["1323", "pythonhello", "789"], "1323pythonhello789")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["python", "is", "pythonhello", "great", "language", "is"], "pythonispythonhellogreatlanguageis")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, ["python", "is", "laPapernguage", "language"], "pythonislaPapernguagelanguage")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, ["Paper", "woorld"], "Paperwoorld")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, ["Hello", "world"], "Helloworld")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, ["python", "i456", "is", "pyothonhello", "language"], "pythoni456ispyothonhellolanguage")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, ["apple", "i456banana", "orange", "apple"], "applei456bananaorangeapple")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, ["python", "a", "great", "language", "language"], "pythonagreatlanguagelanguage")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ["Scissors", "python", "a", "great", "language", "language"], "Scissorspythonagreatlanguagelanguage")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, ["hellbananao", "hello"], "hellbananaohello")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, ["python", "a", "great", "language", "language", "python"], "pythonagreatlanguagelanguagepython")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, ["python", "great", "language", "language", "pythoon", "python"], "pythongreatlanguagelanguagepythoonpython")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["Paper", "Scissorslanguage"], "PaperScissorslanguage")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, ["oran456ge", "apple", "banana", "orange"], "oran456geapplebananaorange")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, ["Hello", "world", "world"], "Helloworldworld")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ["python", "is", "pythonhello", "a", "great", "language", "is", "is"], "pythonispythonhelloagreatlanguageisis")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, ["Rock", "Paper", "Scisi456bananasoors", "Scissoors"], "RockPaperScisi456bananasoorsScissoors")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["Helloo", "Hello", "wordld", "world"], "HellooHellowordldworld")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, ["python", "is", "laPapernguage", "language", "language"], "pythonislaPapernguagelanguagelanguage")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ["", "Hello", "world", ""], "Helloworld")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ["python", "a", "great", "language", "pythlaPapernguageon", "language"], "pythonagreatlanguagepythlaPapernguageonlanguage")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ["Helloo", "Hello", "wordld", "world", "wordld"], "HellooHellowordldworldwordld")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, ["Paper", "Hello", "woorld"], "PaperHellowoorld")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ["1323", "789"], "1323789")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ["1323", "great789"], "1323great789")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ["python", "great", "language", "language", "laHelloonguage", "pythoon", "python", "python"], "pythongreatlanguagelanguagelaHelloonguagepythoonpythonpython")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ["orana45e6ge", "apple", "banana", "orange"], "orana45e6geapplebananaorange")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ["orld", "Hello", "world", "world"], "orldHelloworldworld")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ["apple", "i456banana", "apple"], "applei456bananaapple")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ["python", "a", "great", "language", "language", "a"], "pythonagreatlanguagelanguagea")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, ["hellbananao", "789", "", "", ""], "hellbananao789")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ["hell"], "hell")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, ["python", "is", "laPapernguage", "laPaapernguage", "language", "python"], "pythonislaPapernguagelaPaapernguagelanguagepython")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, ["1323", "pythonhello", "789", "pythonhello"], "1323pythonhello789pythonhello")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, ["python", "aa", "is", "a", "great", "language"], "pythonaaisagreatlanguage")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["", "laPapernguage", "", "", "", ""], "laPapernguage")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, ["language", "", ""], "language")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, [""], "")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["python", "is", "a", "gereat", "language"], "pythonisagereatlanguage")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, ["python", "is", "a", "programmging", "Python", "language", "gereat"], "pythonisaprogrammgingPythonlanguagegereat")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ["orld", "Hello", "world", "world", "Hello"], "orldHelloworldworldHello")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, ["", "Hello", "worldaa", ""], "Helloworldaa")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ["pythoon", "1323", "789"], "pythoon1323789")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ["1323", "789", "1323"], "13237891323")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, ["i456banana", "orange"], "i456bananaorange")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ["orana45e6ge", "apple", "banaworldaana", "banana", "orange"], "orana45e6geapplebanaworldaanabananaorange")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, ["rPaper", "Peaper", "Hello", "woorld", "Paper"], "rPaperPeaperHellowoorldPaper")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, ["rPaper", "Peaper", "Hello", "woorld", "Paper", "rPaper"], "rPaperPeaperHellowoorldPaperrPaper")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ["pythoon", "1323", "789", "pythoon"], "pythoon1323789pythoon")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, ["python", "is", "pythonhello", "a", "pyothonhello", "pythgreat789on", "great", "language", "is"], "pythonispythonhelloapyothonhellopythgreat789ongreatlanguageis")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["orld", "Hello", "pythlaPapernguageon", "world", "worldaa"], "orldHellopythlaPapernguageonworldworldaa")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, ["1323", "789", "pythonhello"], "1323789pythonhello")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ["123", "456"], "123456")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, ["world", "banana", "orange"], "worldbananaorange")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ["pythoon", "1323", "ppythonhelloythoon", "789", "pythoon"], "pythoon1323ppythonhelloythoon789pythoon")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, ["oran456ge", "banana", "orangeoran456ge"], "oran456gebananaorangeoran456ge")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, ["python", "laPapernguage", "laPapernguage", "language"], "pythonlaPapernguagelaPapernguagelanguage")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, ["python", "is", "pythonhello", "a", "pyothonhello", "pythgreat789on", "great", "language", "is", "language"], "pythonispythonhelloapyothonhellopythgreat789ongreatlanguageislanguage")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ["apple", "i456banana", "apple", "i456banana"], "applei456bananaapplei456banana")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, ["sis", "Python", "is", "a", "programming", "language"], "sisPythonisaprogramminglanguage")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, ["sis", "1323", "789"], "sis1323789")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ["i456banana", "ppythonhelloythoon", "a", "i456banana"], "i456bananappythonhelloythoonai456banana")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ["python", "is", "pythonhello", "pyothonhello", "great", "language", "is"], "pythonispythonhellopyothonhellogreatlanguageis")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, ["oran456ge", "apple", "banana", "orange", "orange"], "oran456geapplebananaorangeorange")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ["python", "a", "great", "language", "python"], "pythonagreatlanguagepython")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, ["oran456ge", "bana", "orangeoran456ge"], "oran456gebanaorangeoran456ge")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, ["Rock", "orangeoran456ge", "Scisi456bananasoors", "Scissoors"], "Rockorangeoran456geScisi456bananasoorsScissoors")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ["python", "is", "a", "great", "is", "is"], "pythonisagreatisis")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ["Paper", "python", "is", "a", "gereat", "language"], "Paperpythonisagereatlanguage")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ["is", "pythonhello", "great", "language", "is"], "ispythonhellogreatlanguageis")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, ["python", "a", "language", "great", "language", "pythlaPapernoguageon", "language"], "pythonalanguagegreatlanguagepythlaPapernoguageonlanguage")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ["python", "a", "great", "apple", "pythlaPapernguageon"], "pythonagreatapplepythlaPapernguageon")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ["pythoon", "1323", "pythoon"], "pythoon1323pythoon")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, ["world", "banana", "orang"], "worldbananaorang")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, ["orld", "Hello", "world", "world", "world", "orld"], "orldHelloworldworldworldorld")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, ["python", "is", "pyothonhello", "pythonhello", "a", "great", "language", "is"], "pythonispyothonhellopythonhelloagreatlanguageis")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ["is", "laPapernguage", "laPaapernguage", "lanuage", "python", "laPapernguage"], "islaPapernguagelaPaapernguagelanuagepythonlaPapernguage")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, ["Scissorslanguage", "Helloo", "Hello", "wordld", "world", "wordld"], "ScissorslanguageHellooHellowordldworldwordld")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, ["python", "great", "language", "language"], "pythongreatlanguagelanguage")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, ["Helloo"], "Helloo")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ["", "laPapernguage", "", "", "", "", ""], "laPapernguage")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ["Hello", "Hello"], "HelloHello")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ["python", "is", "language", "language"], "pythonislanguagelanguage")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, ["python", "is", "pythonhello", "a", "pyothonhello", "language", "is"], "pythonispythonhelloapyothonhellolanguageis")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, ["R", "Rock", "Paper", "Scissors"], "RRockPaperScissors")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"], "12345678910")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["a", "ab", "abc", "abcd", "abcde", "abcdef"], "aababcabcdabcdeabcdef")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["Hello, World!"], "Hello, World!")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], "Thequickbrownfoxjumpsoverthelazydog")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18"], "123456789101112131415161718")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, ["1", "2", "3", "2\u{1f98c}", "4", "5", "6", "7", "8", "9", "10"], "1232\u{1f98c}45678910")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumps")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwood")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, ["How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "a", "wood"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["How", "much", "wood", "would", "a", "woodchuck", "2", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwood")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{2605}", "!"], "\u{1f600}\u{1f31e}this\u{1f9d0}spaces\u{2605}!")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, ["t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ["woood", "How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "wooodHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{2605}has", "\u{2605}", "!"], "\u{1f600}\u{1f31e}this\u{1f9d0}spaces\u{2605}has\u{2605}!")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "18"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}18")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["1", "2", "3", "4", "", "6", "7", "8", "9", "10"], "1234678910")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["This", "is", "a", "long", "list", "betweenn", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"], "Thisisalonglistbetweennofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{2605}1", "\u{2605}", "!"], "\u{1f600}\u{1f31e}this\u{1f9d0}spaces\u{2605}1\u{2605}!")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, ["How", "much", "wood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood"], "Howmuchwoodwoulda\u{1f428}woodchuckchuckifacouldchuckwood")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f422}")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "16", "\u{1f99b}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}16\u{1f99b}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, ["\u{1f600}", "this", "\u{1f9d0}", "spaces", "\u{2605}", "!"], "\u{1f600}this\u{1f9d0}spaces\u{2605}!")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "How"], "HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHow")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "wood"], "HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHowwood")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["How", "much", "wood", "would", "a", "chuck", "if", "a", "aa", "woodchuck", "could", "wood", "How"], "HowmuchwoodwouldachuckifaaawoodchuckcouldwoodHow")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}\u{1f9d0}", "spaces", "\u{2605}has", "\u{2605}", "!"], "\u{1f600}\u{1f31e}this\u{1f9d0}\u{1f9d0}spaces\u{2605}has\u{2605}!")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "5"], "123456789105")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "5", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["Hello123orld!", "Hello, World!"], "Hello123orld!Hello, World!")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck"], "Howwoodwouldawoodchuckchuckifawoodchuckcouldchuck")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, ["hello\nworld", "7"], "hello\nworld7")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, ["\u{1f600}", "\u{1f31e}", "\u{1f9d0}", "spaces", "\u{2605}1", "\u{2605}", "!", "\u{2605}"], "\u{1f600}\u{1f31e}\u{1f9d0}spaces\u{2605}1\u{2605}!\u{2605}")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, ["a", "ab", "abc", "abcd", "abcde"], "aababcabcdabcde")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, ["\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, ["\u{1f43b}", "\u{1f98a}", "quick", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "could\u{1f422}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}quick\u{1f43c}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}could\u{1f422}!!\u{1f422}\u{1f989}")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, ["hello\nworld", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps"], "hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumps")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcould")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spac13s", "\u{2605}1", "\u{2605}"], "\u{1f600}\u{1f31e}this\u{1f9d0}spac13s\u{2605}1\u{2605}")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["string", "1", "2", "3", "2\u{1f98c}", "4", "5", "6", "7", "1or", "8", "9", "10"], "string1232\u{1f98c}45671or8910")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["How", "much", "wood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "a", "chuck", "wood"], "Howmuchwoodwoulda\u{1f428}woodchuckchuckifachuckwood")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, ["Hw", "How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "HwHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, ["lHello, W,orld!", "Hello, World!", "Hello, W,orld!"], "lHello, W,orld!Hello, World!Hello, W,orld!")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, ["Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "woood"], "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldchuckwoood")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "list", "5"], "12345678910list5")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}\u{1f428}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f428}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "5", "5"], "1234567891055")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, ["\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!"], "\u{1f31e}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, ["How", "much", "wood", "a", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood", "\u{1f428}"], "Howmuchwoodawoodchuckchuckifacouldchuckwood\u{1f428}")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, ["\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f989}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f989}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f9a2}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f9a2}")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jumps"], "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumps")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "could"], "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwoodcould")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck"], "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, ["1", "2", "3", "4", "5", "6", "7", "8", "555", "", "9", "10", "list", "5"], "12345678555910list5")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "How\u{1f98c}", "any", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}How\u{1f98c}any\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f422}")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, ["1", "2", "3", "4", "5", "6", "\u{2605}", "7", "8", "555", "", "9", "10", "list", "5"], "123456\u{2605}78555910list5")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!\u{1f31e}")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, ["How", "much", "wvSood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "a", "chuck", "wood", "wood"], "HowmuchwvSoodwoulda\u{1f428}woodchuckchuckifachuckwoodwood")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "5", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}\u{1f98c}")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ["12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps"], "12jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"], "123456789102")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"], "HowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"], "Howmuchwouldawoodchuckchuckifawoodchuckcould")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, ["This", "mucch", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"], "ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "quick"], "Thequickbrownfoxjumpsoverthelazydogquick")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, ["Hello, World!", "Hellsingleo, World!"], "Hello, World!Hellsingleo, World!")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, ["How", "much", "wvSood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "a", "chuck", "wood", "wood", "much"], "HowmuchwvSoodwoulda\u{1f428}woodchuckchuckifachuckwoodwoodmuch")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}\u{1f42f}", "18"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}18")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, ["1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2"], "12456789102")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, ["How", "much", "wood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood", "a"], "Howmuchwoodwoulda\u{1f428}woodchuckchuckifacouldchuckwooda")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, ["hello\nworld", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"], "hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, ["How", "much", "wood", "a", "woodchuck", "chuck", "if", "a", "could", "chuck", "wood"], "Howmuchwoodawoodchuckchuckifacouldchuckwood")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, ["hello\nworld", "7", "7"], "hello\nworld77")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, ["Hello, World!", "list"], "Hello, World!list")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, ["How", "mucuh", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could"], "Howmucuhwoodwouldawoodchuckchuckifawoodchuckcould")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, ["woood", "How", "wood", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "wooodHowwoodawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, ["How", "much", "wowod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "\u{1f42f}", "wood"], "Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuck\u{1f42f}wood")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, ["12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums"], "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, ["This", "is", "a", "long", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them", "be"], "Thisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, ["string", "1", "2", "3", "2\u{1f98c}", "4", "5", "6", "7", "1or", "8", "9"], "string1232\u{1f98c}45671or89")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ["1", "2", "3", "4", "\u{1f31e}", "5", "6", "7", "8", "555", "", "9", "10", "list", "5", "1", "list"], "1234\u{1f31e}5678555910list51list")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "118", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18", "\u{1f42f}"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}118\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18\u{1f42f}")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, ["hello\nworld"], "hello\nworld")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, ["How", "much", "wood", "a", "woodchuck", "if", "a", "could", "chuck", "wood"], "Howmuchwoodawoodchuckifacouldchuckwood")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, ["How", "much", "wood", "would", "a", "chuck", "if", "a", "aa", "woodchuck", "could", "wood"], "Howmuchwoodwouldachuckifaaawoodchuckcouldwood")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, ["This", "is", "a", "long", "list", "of", "strings", "spcaces", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsspcacesthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "7\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}7\u{1f42f}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "would"], "Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwould")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, ["This", "mucch", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "would"], "ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHowwould")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck", "woodchuck"], "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuckwoodchuck")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, ["\u{1f600}", "Hw\u{2605}", "\u{1f31e}", "this", "\u{1f9d0}\u{1f9d0}", "spaces", "\u{2605}has", "\u{2605}", "ithis", "!", "\u{1f9d0}\u{1f9d0}"], "\u{1f600}Hw\u{2605}\u{1f31e}this\u{1f9d0}\u{1f9d0}spaces\u{2605}has\u{2605}ithis!\u{1f9d0}\u{1f9d0}")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, ["Hello123orld!", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!"], "Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, ["hello\nw555orld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring"], "hello\nw555orldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, ["woood", "How", "much", "wood", "into", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "wood", "much"], "wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcouldchuckwoodwoodmuch")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, ["How", "much", "wowod", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "How"], "HowmuchwowodawoodchuckchuckifawoodchuckcouldchuckHow")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "\u{2605}1", "5"], "12345678910\u{2605}15")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, ["How", "ch\u{1f31e}uck", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "would", "would"], "Howch\u{1f31e}uckmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwouldwould")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "9", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}9\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, ["How", "much", "wood", "a", "woodchucmucchk", "if", "a", "could", "wood"], "Howmuchwoodawoodchucmucchkifacouldwood")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, ["1", "2", "4", "5", "6", "66", "7", "8", "9", "5"], "12456667895")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, ["abc", "abcd"], "abcabcd")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "over"], "Thequickbrownfoxjumpsoverthelazydogover")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "chuck", "chthis\nstring\nhas\nmultiple\nnewleinesukck", "woodchuck", "chuck"], "Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldchuckchthis\nstring\nhas\nmultiple\nnewleinesukckwoodchuckchuck")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, ["\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f9a2}10", "\u{1f989}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f989}"], "\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f9a2}10\u{1f989}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f989}")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, ["a", "ab", "abc", "abcd", "\u{1f989}", "abc"], "aababcabcd\u{1f989}abc")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, ["Hello, World!", "Hello, World!"], "Hello, World!Hello, World!")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "118", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18", "\u{1f42f}", ""], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}118\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18\u{1f42f}")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "a", "wood"], "Howmuchwouldawoodchuckchuckifawoodchuckcouldawood")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, ["\u{1f31e}", "th6is", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!"], "\u{1f31e}th6is\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, ["1", "2", "3", "4", "", "66", "7", "8", "9", "10"], "12346678910")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, ["t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "a", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldajumpst!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, ["1", "55", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"], "15523456789102")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "newline", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}newline\u{1f99c}\u{1f422}")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, ["woood", "How", "wood", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "owood", "could", "chuck", "wood"], "wooodHowwoodawoodchuckchuckifawoodchuckowoodcouldchuckwood")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, ["How", "much", "wood", "aif", "would", "a", "woodchuck", "chuck", "chukck", "if", "a", "woodchuck", "could", "wood", "chuck"], "Howmuchwoodaifwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, ["How", "much", "wood", "a", "woodchuck", "chuck", "a", "could", "chuck", "wood"], "Howmuchwoodawoodchuckchuckacouldchuckwood")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, ["\u{1f31e}", "\u{1f9d0}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!", "\u{1f31e}", "\u{1f31e}"], "\u{1f31e}\u{1f9d0}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!\u{1f31e}\u{1f31e}")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuck")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, ["1", "2", "3", "4that", "5", "6", "7", "8", "9", "10", "list", "5"], "1234that5678910list5")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, ["\u{1f43b}", "lHello, W,orld!", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}", "\u{1f98a}"], "\u{1f43b}lHello, W,orld!\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}\u{1f98a}")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ["12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jums"], "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjums")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "could", "chuck", "wood", "much", "woodchuck"], "Howmuchwouldawoodchuckchuckififwoodchuckcouldchuckwoodmuchwoodchuck")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, ["\u{1f43b}\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, ["1", "2", "", "3", "4", "5", "6", "7", "8", "9", "10", "5"], "123456789105")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, ["Hello123orld!", "\u{1f43b}Dywneedst", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!"], "Hello123orld!\u{1f43b}DywneedstHello, World!Hello, World!Hello, World!Hello123orld!")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, ["\u{1f600}", "this", "\u{1f9d0}", "spaces", "\u{2605}", "!", "spaces"], "\u{1f600}this\u{1f9d0}spaces\u{2605}!spaces")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, ["How", "much", "wowod", "a", "woodchuck", "chuck", "iff", "a", "woodchuck", "could", "chuck"], "Howmuchwowodawoodchuckchuckiffawoodchuckcouldchuck")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwood")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, ["How", "much", "wood", "a", "woodchuck", "chuck", "\u{1f9d0}", "a", "could", "chuck", "wood"], "Howmuchwoodawoodchuckchuck\u{1f9d0}acouldchuckwood")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, ["1", "2", "3", "4", "This", "6", "\u{2605}", "7", "8", "555", "", "9", "10", "list", "5"], "1234This6\u{2605}78555910list5")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, ["1", "this\nstring\nhas\nmultiple\nnewleines", "", "3", "abcdef", "4", "5", "6", "7", "8", "9", "10", "5"], "1this\nstring\nhas\nmultiple\nnewleines3abcdef456789105")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, ["How", "much", "wood", "fox", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodfoxwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, ["\u{1f600}", "\u{1f31e}", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!\u{1f31e}")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, ["123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18"], "1234567891011131415161718")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, ["\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ["1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6"], "1245678910286")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums"], "jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ["1", "2", "3strings", "4that", "5", "6", "7", "8", "9", "10", "list", "5"], "123strings4that5678910list5")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, ["\u{1f981}", "\u{1f989}Hw", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "7\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f981}\u{1f989}Hw\u{1f98a}\u{1f43c}\u{1f428}7\u{1f42f}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "woodchuck", "hello\nworld", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldwoodchuckhello\nworldhello\nworld")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "", "\u{1f9a2}", "\u{1f422}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f9a2}\u{1f422}\u{1f422}")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, ["7"], "7")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, ["abc", "abcd", "abc"], "abcabcdabc")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jumps"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f989}")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, ["How", "much", "wood", "would", "a", "chuck", "a", "aa", "woodchuck", "could", "wood"], "Howmuchwoodwouldachuckaaawoodchuckcouldwood")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over"], "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogover")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, ["1", "2", "4", "without", "6", "7", "8", "9", "10", "\u{2605}1", "5", "6"], "124without678910\u{2605}156")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "\u{1f428}\u{1f428}", "18"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}\u{1f428}\u{1f428}18")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, ["\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}Hw", "\u{1f989}"], "\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}Hw\u{1f989}")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, ["How", "much", "wowod", "would", "a", "woodchuock", "chuck", "if", "a", "woodchuck", "could", "chuck", "\u{1f42f}", "wood"], "Howmuchwowodwouldawoodchuockchuckifawoodchuckcouldchuck\u{1f42f}wood")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, ["1", "2", "", "3", "5", "6", "7", "8", "9", "10", "5"], "12356789105")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, ["this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"], "this\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, ["1", "2", "3strings", "4that", "88", "5", "6", "7", "8", "9", "10", "list", "5"], "123strings4that885678910list5")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, ["\u{1f43b}", "\u{1f98a}", "quick", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "this\nstring\nhas\nmulntiple\nnewlines", "\u{1f989}", "could\u{1f422}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}quick\u{1f43c}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}this\nstring\nhas\nmulntiple\nnewlines\u{1f989}could\u{1f422}!!\u{1f422}\u{1f989}")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, ["\u{1f43b}", "2", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}2\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, ["\u{1f600}", "this", "\u{1f9d0}", "spaces", "\u{2605}", "!", "spaces", "!"], "\u{1f600}this\u{1f9d0}spaces\u{2605}!spaces!")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, ["hello\nworld", "this\ne\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldthis\ne\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, ["How", "much", "wood", "would", "a", "woodchuck", "2", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "How"], "Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwoodHow")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, ["string", "1", "2", "3", "2\u{1f98c}", "4", "6", "7", "1or", "8", "9"], "string1232\u{1f98c}4671or89")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, ["\u{1f43b}", "\u{1f98a}", "ch\u{1f31e}uck", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}ch\u{1f31e}uck\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, ["How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How", "if"], "HowmuchwoodwouldachuckifawoodchuckcouldwoodHowif")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "newline", "\u{1f99c}", "\u{1f422}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}newline\u{1f99c}\u{1f422}")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f31e}\u{1f31e}", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$\u{1f31e}\u{1f31e}\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "9", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}"], "\u{1f43b}\u{1f981}\u{1f98a}9\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, ["1", "2", "3", "4", "5", "Hellsingleo,6", "7", "9", "10", "5", "\u{1f31e}\u{1f31e}5", "Hellsingleo,6"], "12345Hellsingleo,679105\u{1f31e}\u{1f31e}5Hellsingleo,6")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, ["11", "2", "3strings", "4that", "88", "5", "6", "7", "8", "9", "10", "list", "5"], "1123strings4that885678910list5")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, ["1", "no\nnewline\nthis\nis\na..\nlong\nstring", "2", "110", "5\u{1f989}", "", "3", "4", "5", "6", "7", "8", "9", "10", "5"], "1no\nnewline\nthis\nis\na..\nlong\nstring21105\u{1f989}3456789105")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}", "\u{1f98a}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}\u{1f98a}")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, ["um", "jum", "jumps", "jumps", "jums"], "umjumjumpsjumpsjums")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, ["\u{1f99c}\u{1f99c}", "this\nstring\nhas\nmultiple\nnewlines", "\u{1f99c}\u{1f99c}betweenn", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"], "\u{1f99c}\u{1f99c}this\nstring\nhas\nmultiple\nnewlines\u{1f99c}\u{1f99c}betweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, ["um", "jum", "jumps", "jus", "jums", "jum"], "umjumjumpsjusjumsjum")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, ["\u{1f428}", "Hello, World!"], "\u{1f428}Hello, World!")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, ["\u{1f99c}\u{1f99c}", "this\nstring\nhas\nmultiple\nnewlines", "\u{1f99c}\u{1f99c}betweenn", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hellld", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld", "this\nstring\nhas\nmultipule\nnewlines", "this\nstring\nhas\nmultipule\nnewlines"], "\u{1f99c}\u{1f99c}this\nstring\nhas\nmultiple\nnewlines\u{1f99c}\u{1f99c}betweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworldthis\nstring\nhas\nmultipule\nnewlinesthis\nstring\nhas\nmultipule\nnewlines")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, ["\u{1f600}", "\u{1f31e}", "this", "spaces", "\u{2605}has", "\u{2605}", "!"], "\u{1f600}\u{1f31e}thisspaces\u{2605}has\u{2605}!")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, ["How", "much", "wvSood", "would", "a", "\u{1f428}", "woodchuck", "chuck", "if", "chuck", "wood", "wood", "much"], "HowmuchwvSoodwoulda\u{1f428}woodchuckchuckifchuckwoodwoodmuch")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, ["1", "11", "55", "2", "3", "4", "5", "6", "7", "8", "9", "10", "2"], "1115523456789102")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, ["\u{1f981}", "\u{1f989}Hw", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f989}Hw\u{1f98a}\u{1f43c}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, ["12", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jumps"], "12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, ["The", "quick", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over", "Hellsingleo, World!"], "ThequickbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverHellsingleo, World!")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, ["\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f43c}characters", "!"], "\u{1f31e}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{1f43c}characters!")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, ["1", "2", "3", "4", "This", "6", "99", "\u{2605}", "7", "8", "555", "", "9", "10", "list", "5", "6"], "1234This699\u{2605}78555910list56")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, ["\u{1f43b}", "\u{1f98a}", "quick", "\u{1f43c}", "\u{1f42f}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "could\u{1f422}", "!!", "\u{1f422}"], "\u{1f43b}\u{1f98a}quick\u{1f43c}\u{1f42f}18\u{1f98c}\u{1f9a2}\u{1f989}could\u{1f422}!!\u{1f422}")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "quick\u{1f99b}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}quick\u{1f99b}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}\u{1f42f}", "18", "S", "!!"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}18S!!")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, ["How", "much", "wvSood", "\u{1f98c}", "a", "\u{1f428}", "woodchuck", "chuck", "if", "chuck", "wood", "wood", "much"], "HowmuchwvSood\u{1f98c}a\u{1f428}woodchuckchuckifchuckwoodwoodmuch")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, ["How", "much", "wood", "woodchuck", "chhuck", "a", "could", "chuck", "wood"], "Howmuchwoodwoodchuckchhuckacouldchuckwood")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "9", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}", "\u{1f428}", "\u{1f98a}"], "\u{1f43b}\u{1f981}\u{1f98a}9\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}\u{1f428}\u{1f98a}")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, ["\u{1f43b}\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}", "\u{1f43c}\u{1f43c}"], "\u{1f43b}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}\u{1f43c}\u{1f43c}")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "5", "\u{1f422}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "1or", "jumps", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlines1orjumpshello\nw14orldhello\nworldhello\nworldhello\nworld")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "How\u{1f98c}", "any", "\u{1f98c}8", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}How\u{1f98c}any\u{1f98c}8\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f422}")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, ["This", "mulntiple", "How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "wood", "How"], "ThismulntipleHowmuchwoodwouldachuckifawoodchuckcouldwoodHow")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, ["1", "2", "3", "4", "", "6", "8", "9", "10", "6"], "1234689106")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, ["\u{1f981}", "\u{1f989}w", "\u{1f989}\u{1f989}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "7\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f98a}\u{1f98a}", "\u{1f422}", "\u{1f989}"], "\u{1f981}\u{1f989}w\u{1f989}\u{1f989}\u{1f98a}\u{1f43c}\u{1f428}7\u{1f42f}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f98a}\u{1f98a}\u{1f422}\u{1f989}")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much", "much"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchmuch")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumps")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, ["1", "2", "3strings", "5", "6", "7", "8", "9", "10", "list", "5"], "123strings5678910list5")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{2605}1", "\u{2605}"], "\u{1f600}\u{1f31e}this\u{1f9d0}spaces\u{2605}1\u{2605}")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, ["1", "2", "3", "4", "5", "Hellsingleo,6", "7", "9", "10", "Helabcdelsingleo,6", "5", "\u{1f31e}\u{1f31e}5", "Hellsingleo,6"], "12345Hellsingleo,67910Helabcdelsingleo,65\u{1f31e}\u{1f31e}5Hellsingleo,6")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, ["1", "2", "3", "4", "5", "6", "7", "555", "", "9", "10", "list", "5", "10", "7"], "1234567555910list5107")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, ["\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f989}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f989}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, ["1", "2", "3", "2\u{1f98c}", "4", "5", "6", "7", "8", "9", "e"], "1232\u{1f98c}456789e")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwoodmuch")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, ["How", "much", "wood", "aa", "woodchuck", "if", "a", "\u{1f98a}Sw", "could", "chuck", "wood"], "Howmuchwoodaawoodchuckifa\u{1f98a}Swcouldchuckwood")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, ["\u{1f981}", "\u{1f43c}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f43c}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld", "hello\nw14orld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "\u{2605}1"], "12345678910\u{2605}1")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, ["abcd"], "abcd")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, ["lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!ines", "this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"], "lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!inesthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "11", "extra", "the", "lazy", "over"], "ThequickwooodbrownHellsingleo, World!foxjumpsfox11extrathelazyover")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "5", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}\u{1f98c}")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, ["1", "2", "3", "4", "", "6", "8", "10", "6"], "123468106")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworld")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, ["Hello123orld!", "f"], "Hello123orld!f")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, ["string", "1", "2", "3", "2\u{1f98c}", "4", "5", "6", "7", "1or", "8", "9", "10", "9"], "string1232\u{1f98c}45671or89109")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, ["\u{1f99c}\u{1f99c}betweenn\u{1f42f}", "\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "", "\u{1f989}", "!!", "118", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18", "\u{1f42f}", ""], "\u{1f99c}\u{1f99c}betweenn\u{1f42f}\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f989}!!118\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18\u{1f42f}")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "", "5", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}\u{1f98c}")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, ["", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "Hw\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}Hw\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f989}\u{1f989}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f989}\u{1f989}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "jumps", "fox", "11", "extra", "the", "lazy", "over"], "ThequickwooodbrownHellsingleo, World!jumpsfox11extrathelazyover")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "over"], "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazyover")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "1or", "\u{1f43b}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}1or\u{1f43b}\u{1f989}")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}\u{1f42f}", "18", "S", "!!"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}18S!!")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, ["\u{1f981}", "\u{1f43c}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "!!", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f43c}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}!!\u{1f989}\u{1f98c}")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, ["\u{1f43b}", "newline", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f422}"], "\u{1f43b}newline\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f422}")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, ["How", "", "much", "wood", "a", "woodchuck", "chuck", "\u{1f9d0}", "a", "could", "chuck", "wood"], "Howmuchwoodawoodchuckchuck\u{1f9d0}acouldchuckwood")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, ["This", "is", "a", "long", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "woHwod", "spaces", "or", "characters", "in", "between", "them", "be"], "ThisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutwoHwodspacesorcharactersinbetweenthembe")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, ["hello\nworld", "jum", "jumps", "jumps"], "hello\nworldjumjumpsjumps")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, ["How", "much", "wood", "a", "wooodchuck", "chuck", "a", "could", "chuck", "wood"], "Howmuchwoodawooodchuckchuckacouldchuckwood")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, ["Hello123orld!", "\u{1f43b}Dywneedst", "Hello, World!", "Hello, World!", "Hello123orld!"], "Hello123orld!\u{1f43b}DywneedstHello, World!Hello, World!Hello123orld!")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ["\u{1f600}", "\u{1f31e}", "this", "spaces", "\u{2605}has", "\u{2605}", "!", "this"], "\u{1f600}\u{1f31e}thisspaces\u{2605}has\u{2605}!this")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, ["hello\norld", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jumps"], "hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld", "hello\nw14orld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, ["a", "ab", "aabc", "abcd", "abcde"], "aabaabcabcdabcde")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, ["1", "this\nstring\nhas\nmultiple\nnewleines", "", "3", "or", "4", "5", "6", "7", "8", "9", "10", "5", "wood"], "1this\nstring\nhas\nmultiple\nnewleines3or456789105wood")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, ["1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6", "2"], "12456789102862")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "ju\u{1f98c}8mps", "jumps", "jumps", "jums"], "jumthis\nstring\nhas\nmultiple\nnewlinesju\u{1f98c}8mpsjumpsjumpsjums")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "ju\u{1f98c}8mps", "jumps", "this\nstring\nhas\nmultiple\nnewlins", "much", "jumps", "jums", "jum"], "jumthis\nstring\nhas\nmultiple\nnewlinesju\u{1f98c}8mpsjumpsthis\nstring\nhas\nmultiple\nnewlinsmuchjumpsjumsjum")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, ["\u{1f981}", "\u{1f43c}", "\u{1f99b}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f43c}\u{1f99b}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, ["123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18", "13"], "123456789101113141516171813")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"], "1234567890")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would"], "HowmuchwouldawoodchuckchuckififwoodchuckcouldchuckwowoquvSickodmuchwoodchuockwould")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, ["\u{1f600}", "\u{1f31e}", "this", "spaces", "chuck", "\u{2605}", "!", "\u{1f600}"], "\u{1f600}\u{1f31e}thisspaceschuck\u{2605}!\u{1f600}")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, ["\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "jumps", "fox", "11", "extra", "the", "or", "lazy", "over"], "ThequickwooodbrownHellsingleo, World!jumpsfox11extratheorlazyover")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, ["\u{1f43b}", "\u{1f98a}", "quick", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "188", "\u{1f98c}", "\u{1f9a2}", "this\nstring\nhas\nmulntiple\nnewlines", "\u{1f989}", "could\u{1f422}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}quick\u{1f43c}\u{1f42f}\u{1f99b}188\u{1f98c}\u{1f9a2}this\nstring\nhas\nmulntiple\nnewlines\u{1f989}could\u{1f422}!!\u{1f422}\u{1f989}")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, ["\u{1f981}", "\u{1f989}Hw", "\u{1f98a}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f989}Hw\u{1f98a}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, ["Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "woood"], "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwoood")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "spaces", "$", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspaces$orcharactersinbetweenthem")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, ["\u{1f43b}", "\u{1f981}", "\u{1f99b}\u{1f99b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f99b}\u{1f99b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, ["\u{1f31e}", "this", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f43c}characters", "!"], "\u{1f31e}thisspaces\u{1f43c}\u{1f43c}\u{1f43c}characters!")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, ["Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "woood", "could"], "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckwooodcould")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, ["1", "2", "3", "4", "5", "6", "7", "8", "9"], "123456789")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, ["The", "quick", "brown", "fox", "jumps", "over", "lazy", "dog", "quick"], "Thequickbrownfoxjumpsoverlazydogquick")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, ["Hello123orld!", "Hello, World!", "Hello, World!", "Hello, World!", "Hello123orld!", "Hello123orld!"], "Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!Hello123orld!")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, ["jum", "ju\u{1f98c}8mps", "jumps", "jumps", "jums", "jumps"], "jumju\u{1f98c}8mpsjumpsjumpsjumsjumps")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, ["um", "jum", "jumps", "jumps", "jums", "um"], "umjumjumpsjumpsjumsum")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, ["1", "2", "3", "4", "This", "6", "99", "\u{2605}", "strings", "8", "555", "", "9", "10", "list", "5", "6"], "1234This699\u{2605}strings8555910list56")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, ["1", "2", "3", "5", "6", "7", "8", "9", "9"], "123567899")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, ["t!!shis\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "t!!his\nstring\nhas\nmultiple\nnewlines", "jumps", "hello\nworld", "t!!his\nstring\nhas\nminultiple\nnewlines"], "t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nminultiple\nnewlines")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "muhch", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f9a2}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}muhch18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f9a2}")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, ["1", "2", "3", "", "4", "5", "6", "7", "8", "9", "10", "list", "5"], "12345678910list5")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "hello\nw14orld", "\u{1f99b}", "\u{1f98c}", "", "5", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}hello\nw14orld\u{1f99b}\u{1f98c}5\u{1f422}\u{1f98c}")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "lthis\nstring\nhas\nmultipule\nnewlines", "7\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}lthis\nstring\nhas\nmultipule\nnewlines7\u{1f42f}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "muhch", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f99c}\u{1f99c}\u{1f422}", "\u{1f989}", "\u{1f9a2}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}muhch18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f99c}\u{1f99c}\u{1f422}\u{1f989}\u{1f9a2}")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps"], "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "7\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f99c}", "\u{1f422}", "$multipule", "\u{1f989}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}7\u{1f42f}\u{1f99b}\u{1f98c}multipule\u{1f99c}\u{1f422}$multipule\u{1f989}")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, ["\u{1f43b}", "\u{1f98a}", "quick", "\u{1f43c}", "\u{1f42f}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "could\u{1f422}", "!!", "\u{1f422}", "\u{1f9a2}"], "\u{1f43b}\u{1f98a}quick\u{1f43c}\u{1f42f}18\u{1f98c}\u{1f9a2}\u{1f989}could\u{1f422}!!\u{1f422}\u{1f9a2}")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, ["How", "much", "would", "woodchuck", "chuck", "if", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would"], "HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwould")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, ["The", "quick", "brown", "fox", "jumps", "over", "a", "dog", "quick"], "Thequickbrownfoxjumpsoveradogquick")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, ["this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f43c}characters", "!", "\u{1f43c}\u{1f43c}"], "this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{1f43c}characters!\u{1f43c}\u{1f43c}")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, ["1", "2", "", "", "5", "6", "7", "8", "9", "10", "5"], "1256789105")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, ["H\u{1f43c}charactersw", "How", "much", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "a", "wood"], "H\u{1f43c}characterswHowmuchwouldawoodchuckchuckifawoodchuckcouldawood")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, ["\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f98a}", "\u{1f43c}characters", "!"], "\u{1f31e}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{1f98a}\u{1f43c}characters!")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, ["How", "much", "wood", "would", "a", "chuck", "a", "aa", "between", "could", "wood"], "Howmuchwoodwouldachuckaaabetweencouldwood")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, ["\u{1f981}", "\u{1f99b}", "", "multipule", "\u{1f989}", "\u{1f99c}", "!!", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f99b}multipule\u{1f989}\u{1f99c}!!\u{1f989}\u{1f98c}")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, ["How", "much", "would", "a", "chuck", "a", "aa", "woodchuck", "could", "wood"], "Howmuchwouldachuckaaawoodchuckcouldwood")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, ["", "Hello, World!", "Hello123orld!"], "Hello, World!Hello123orld!")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f31e}\u{1f31e}", "\u{1f9d0}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$\u{1f31e}\u{1f31e}\u{1f9d0}\u{2605}\u{1f308}!")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "hello", "into", "a", "single", "string", "without", "any", "extra", "spaces", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsthatneedstobehellointoasinglestringwithoutanyextraspacesorcharactersinbetweenthem")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, ["\u{1f428}5", "Hello, World!"], "\u{1f428}5Hello, World!")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, ["t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hel\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines"], "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlines")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "chthis\nstring\nhas\nmultiple\nnewleinesukck", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlineschthis\nstring\nhas\nmultiple\nnewleinesukckthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, ["um", "jumps", "jums", "jum"], "umjumpsjumsjum")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "9", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}", "\u{1f428}", "\u{1f98a}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}9\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}\u{1f428}\u{1f98a}\u{1f43b}")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, ["This", "mucch", "How", "woo\u{1f99b}\u{1f99b}dchuck", "much", "wood0", "would", "a", "chuck", "Howmuhch", "if", "a", "woodchuck", "could", "wood", "How"], "ThismucchHowwoo\u{1f99b}\u{1f99b}dchuckmuchwood0wouldachuckHowmuhchifawoodchuckcouldwoodHow")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, ["1", "2", "3", "4", "", "6", "8", "9", "10", "6", "6", "3"], "123468910663")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, ["this\nstring\nhas\nmultiple\nnewlines\u{1f99c}\u{1f99c}", "\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f989}", "minultiple\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "this\nstring\nhas\nmultiple\nnewlines\u{1f99c}\u{1f99c}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f989}minultiple\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, ["How", "much", "would", "woodchuck", "chuck", "f", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "chuck", "chuck"], "HowmuchwouldwoodchuckchuckfifwookcouldchuckwowoquvSickodmuchwoodchuockwouldchuckchuck")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, ["hello\nworld", "this\ne\nnewlines", "jumps", "dDywneedsto2\u{1f98c}eepuledstg", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldthis\ne\nnewlinesjumpsdDywneedsto2\u{1f98c}eepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, ["hello\nworld", "jumps", "dDywneedsto2\u{1f98c}eepuledstg", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldjumpsdDywneedsto2\u{1f98c}eepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, ["\u{1f43b}\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}", "\u{1f43c}\u{1f43c}", "\u{1f43b}\u{1f43b}"], "\u{1f43b}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}\u{1f43c}\u{1f43c}\u{1f43b}\u{1f43b}")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, ["1", "2", "3", "5", "6", "7", "8", "9", "8", "9"], "1235678989")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, ["\u{1f43b}", "\u{1f981}", "a", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f422}"], "\u{1f43b}\u{1f981}a\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f422}")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, ["12", "jumwowoquvSickod", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12"], "12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f989}789\u{1f99c}\u{1f422}")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "Hellsingleo,", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}Hellsingleo,\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, ["\u{1f600}", "\u{1f31e}", "this", "ths", "spaces", "\u{2605}has", "\u{2605}", "!"], "\u{1f600}\u{1f31e}thisthsspaces\u{2605}has\u{2605}!")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, ["\u{1f600}", "\u{1f31e}", "spaces", "chuck", "\u{2605}", "!", "\u{1f600}"], "\u{1f600}\u{1f31e}spaceschuck\u{2605}!\u{1f600}")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, ["12", "jumwowoquvSickod", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12", "jum"], "12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "coculd", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwoodwouldawoodchuckchuckacoculdwoodchuckcouldchuckwoodmuch")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, ["1", "2", "3", "4", "5woHwod", "6", "7", "8", "9", "10", "\u{2605}1"], "12345woHwod678910\u{2605}1")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, ["hello\nworld", "jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, ["hello\norld", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "jums", "jumps"], "hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumsjumps")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, ["\u{1f600}", "\u{1f31e}", "this", "s", "\u{2605}hass", "\u{2605}", "!", "13", "this"], "\u{1f600}\u{1f31e}thiss\u{2605}hass\u{2605}!13this")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, ["How", "", "much", "Hw", "a", "woodchuck", "chuck", "\u{1f9d0}", "a", "could", "chuck", "wood"], "HowmuchHwawoodchuckchuck\u{1f9d0}acouldchuckwood")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, ["12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12"], "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, ["How", "much", "wood", "couldthis\ne\nnewlines", "would", "a", "woodchuck", "a", "coculd", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckacoculdwoodchuckcouldchuckwoodmuch")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, ["\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f98a}", "\u{1f43c}characters"], "\u{1f31e}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{1f98a}\u{1f43c}characters")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "without", "any", "extra", "spaces", "$", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglewithoutanyextraspaces$orcharactersinbetweenthem")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps", "jumps", "jumps"], "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumpsjumps")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, ["much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wood", "a", "wood"], "muchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, ["The", "quick", "woood", "brown", "Hellsingleo, World!", "fox", "jumps", "fox", "extra", "the", "lazy", "dog", "over", "lazy"], "ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverlazy")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, ["\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f989}", "\u{1f98c}", "\u{1f989}"], "\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f989}\u{1f98c}\u{1f989}")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, ["1", "2", "3", "4", "\u{1f31e}", "5", "6", "7", "8", "555", "", "9", "10", "list", "5", "1", "list", "5"], "1234\u{1f31e}5678555910list51list5")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18", "\u{1f98c}\u{1f98c}"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18\u{1f98c}\u{1f98c}")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, ["1", "3", "Hw\u{2605}4", "", "66", "7", "716", "xoGhI8", "8", "9"], "13Hw\u{2605}4667716xoGhI889")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, ["\u{1f99c}\u{1f99c}betweenn\u{1f42f}", "\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "be", "18", "bEEC", "\u{1f98c}", "", "\u{1f989}", "!!", "118", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "18", "\u{1f42f}", "", "\u{1f42f}"], "\u{1f99c}\u{1f99c}betweenn\u{1f42f}\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}be18bEEC\u{1f98c}\u{1f989}!!118\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}18\u{1f42f}\u{1f42f}")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, ["1", "2", "", "4", "5", "6", "7", "8", "9", "10", "2", "8", "6", "2", "5"], "124567891028625")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, ["hello\nworld", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "aa", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmulntiple\nnewlines"], "hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jumps"], "jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, ["789", "How", "much", "wood", "a", "woodchucmucchk", "if", "aa", "coDywnesedstld", "wood", "a"], "789HowmuchwoodawoodchucmucchkifaacoDywnesedstldwooda")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, ["Hello123orld!", "662\u{1f98c}eeds\u{1f99c}\u{1f99c}t", "\u{1f43b}Dywneedst", "Hello, World!", "Hello, World!", "Hello, World!", "\u{1f43b}Dywneeedst", "Hello123orld!", "Hello, World!"], "Hello123orld!662\u{1f98c}eeds\u{1f99c}\u{1f99c}t\u{1f43b}DywneedstHello, World!Hello, World!Hello, World!\u{1f43b}DywneeedstHello123orld!Hello, World!")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "9", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}", "\u{1f428}", "\u{1f98a}", "\u{1f428}"], "\u{1f43b}\u{1f981}\u{1f98a}9\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}\u{1f428}\u{1f98a}\u{1f428}")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, ["\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!", "\u{1f31e}"], "\u{1f31e}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!\u{1f31e}")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, ["123", "456", "10", "11", "13", "14", "15", "16", "17", "18"], "1234561011131415161718")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\n\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, ["\u{1f43b}", "\u{1f981}", "", "\u{1f98a}", "\u{1f43c}", "9", "\u{1f42f}", "\u{1f99b}", "17", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f43b}", "\u{1f428}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}9\u{1f42f}\u{1f99b}17\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f43b}\u{1f428}")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, ["77"], "77")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "no", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines", "this\nstring\nhas\nmultipule\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlinesnohello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlines")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, ["\u{1f600}", "\u{1f31e}", "this", "\u{1f9d0}", "spaces", "\u{2605}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}this\u{1f9d0}spaces\u{2605}!\u{1f31e}")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, ["\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "", "\u{1f98c}", "\u{1f9a2}\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "5", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}5\u{1f422}\u{1f43b}")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewes", "hello\nworld", "hello\nworlrd", "this\nstring\nhas\nmultiple\nnewleines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nneweshello\nworldhello\nworlrdthis\nstring\nhas\nmultiple\nnewleineshello\nworld")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, ["abcd", "this\nstring\nhas\nmultiple\nnewlines", "lthis\nstring\nhas\nmultipule\nnewlines", "hello\nworld", "this\nstring\nhas\nmulntiple\nnewlines"], "abcdthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, ["\u{1f43b}", "lHello, ld!", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}", "\u{1f98a}"], "\u{1f43b}lHello, ld!\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}\u{1f98a}")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, ["t!!his\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "thist!!his\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines", "hel\nworld", "jumps", "t!!his\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines"], "t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthist!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, ["How", "much", "wowod", "a", "chuck", "if", "a", "woodchuck", "could", "chuck", "How", "much"], "HowmuchwowodachuckifawoodchuckcouldchuckHowmuch")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, ["Dywnt\u{1f9a2}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}Hw", "\u{1f989}"], "Dywnt\u{1f9a2}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}Hw\u{1f989}")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, ["Hello123orld!", "f", "Hello123orld!"], "Hello123orld!fHello123orld!")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, ["How", "much", "wood", "", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "wood"], "Howmuchwoodawoodchuckchuckifawoodchuckwood")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, ["How", "much", "11", "wood", "a", "woodchucmucchk", "if", "a", "could", "wood"], "Howmuch11woodawoodchucmucchkifacouldwood")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, ["\u{1f31e}", "this", "\u{1f9d0}", "spcaces", "\u{1f43c}\u{1f43c}", "\u{1f98a}", "\u{1f43c}characters"], "\u{1f31e}this\u{1f9d0}spcaces\u{1f43c}\u{1f43c}\u{1f98a}\u{1f43c}characters")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, ["\u{1f31e}", "this", "\u{1f9d0}\u{1f9d0}", "spaces", "\u{2605}", "!"], "\u{1f31e}this\u{1f9d0}\u{1f9d0}spaces\u{2605}!")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, ["\u{1f43b}\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}", "\u{1f43c}\u{1f43c}", "\u{1f43b}\u{1f43b}", "\u{1f43b}Dywneedst"], "\u{1f43b}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}\u{1f43c}\u{1f43c}\u{1f43b}\u{1f43b}\u{1f43b}Dywneedst")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, ["woood", "How", "much", "wood", "into", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "coucouldthis\nce\nnewlinesld", "chuck", "wood", "wood", "much", "a"], "wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcoucouldthis\nce\nnewlinesldchuckwoodwoodmucha")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, ["\u{1f981}", "\u{1f989}Hw", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f98c}", "multipule", "newlins", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}", "\u{1f422}"], "\u{1f981}\u{1f989}Hw\u{1f98a}\u{1f43c}\u{1f428}\u{1f98c}multipulenewlins\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}\u{1f422}")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, ["\u{1f31e}", "thi\u{1f43c}s", "", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!", "\u{1f31e}"], "\u{1f31e}thi\u{1f43c}s\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!\u{1f31e}")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, ["\u{1f31e}", "th6is", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!", "!"], "\u{1f31e}th6is\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!!")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, ["12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "th6is", "jusmps", "12"], "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6isjusmps12")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, ["\u{1f98a}", "newlines\u{1f99c}\u{1f99c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f98a}newlines\u{1f99c}\u{1f99c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, ["this\nstring\nhas\nmultiple\nnewlines", "jumps", "jumps", "jums", "jums", "this\nstring\nhas\nmultiple\nnewlines"], "this\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumsthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, ["this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{1f43c}characters", "!", "\u{1f43c}\u{1f43c}", "\u{1f9d0}"], "this\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{1f43c}characters!\u{1f43c}\u{1f43c}\u{1f9d0}")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, ["How", "much", "wood", "couldthis\ne\nnewlines", "would", "a", "woodchuck", "coculd", "woodchuck", "could", "chuck", "wood", "much", "woodchuck"], "Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckcoculdwoodchuckcouldchuckwoodmuchwoodchuck")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, ["123", "456", "789", "10", "11", "13", "14", "15", "16", "17", "18", "789"], "1234567891011131415161718789")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, ["1", "FGgYu2", "3", "", "5", "6", "8Hellsingleo, World!", "7", "8", "9", "10", "list", "5"], "1FGgYu23568Hellsingleo, World!78910list5")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, ["in", "this\nstring\nhas\nmultiple\nnewlines", "jumps"], "inthis\nstring\nhas\nmultiple\nnewlinesjumps")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, ["How", "much", "would", "a", "woodchuck", "chuck", "if", "if", "woodchuck", "\u{1f42f}\u{1f42f}", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "woodchuck"], "Howmuchwouldawoodchuckchuckififwoodchuck\u{1f42f}\u{1f42f}couldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, ["The", "brown", "fox", "over", "a", "dog", "quick"], "Thebrownfoxoveradogquick")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "jumps", "this\nstring\nhas\nmultipule\nnewlines", "hello\nw14orld", "hello\nworld", "hello\nworld", "1or", "hello\nw14orld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworld1orhello\nw14orld")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "aab", "\u{1f989}", "\u{1f42f}\u{1f42f}", "\u{1f428}"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!aab\u{1f989}\u{1f42f}\u{1f42f}\u{1f428}")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, ["\u{1f43b}\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "between", "\u{1f43b}Dywneedst", "\u{1f989}", "789", "\u{1f99c}", "\u{1f422}", "\u{1f43c}\u{1f43c}", "\u{1f43b}\u{1f43b}", "\u{1f43b}Dywneedst", "\u{1f981}"], "\u{1f43b}\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}between\u{1f43b}Dywneedst\u{1f989}789\u{1f99c}\u{1f422}\u{1f43c}\u{1f43c}\u{1f43b}\u{1f43b}\u{1f43b}Dywneedst\u{1f981}")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "\u{1f428}\u{1f428}", "18", "\u{1f9a2}"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}\u{1f428}\u{1f428}18\u{1f9a2}")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, ["\u{1f43b}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}spcaces", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "", "\u{1f989}", "!!", "mulntiple\u{1f98c}", "\u{1f422}", "\u{1f989}", "\u{1f42f}", "\u{1f42f}\u{1f42f}", "\u{1f428}\u{1f428}", "18"], "\u{1f43b}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}spcaces\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!mulntiple\u{1f98c}\u{1f422}\u{1f989}\u{1f42f}\u{1f42f}\u{1f42f}\u{1f428}\u{1f428}18")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, ["\u{1f43b}8Hellsingleo,", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "couldthis\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}", "\u{1f98a}"], "\u{1f43b}8Hellsingleo,\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}couldthis\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}\u{1f98a}")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, ["\u{1f981}", "\u{1f43c}", "\u{1f99b}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "wooo\u{1f43c}charactersd", "\u{1f98c}"], "\u{1f981}\u{1f43c}\u{1f99b}multipule\u{1f989}\u{1f99c}\u{1f422}wooo\u{1f43c}charactersd\u{1f98c}")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, ["1", "2", "aab", "2\u{1f98c}", "4", "5", "6", "7", "1or", "8", "9", "10"], "12aab2\u{1f98c}45671or8910")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, ["\u{1f9d0}"], "\u{1f9d0}")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, ["\u{1f31e}", "\u{1f9d0}", "this", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "coDywnesedstld", "\u{2605}", "!", "\u{1f31e}", "\u{1f31e}", "\u{2605}"], "\u{1f31e}\u{1f9d0}this\u{1f9d0}spaces\u{1f43c}\u{1f43c}coDywnesedstld\u{2605}!\u{1f31e}\u{1f31e}\u{2605}")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, ["\u{1f981}", "\u{1f989}Hw", "How", "\u{1f98a}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}"], "\u{1f981}\u{1f989}HwHow\u{1f98a}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, ["jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "jumps"], "jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumps")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, ["\u{1f43b}", "\u{1f98a}", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "18", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "!!", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f98a}\u{1f43c}\u{1f42f}\u{1f99b}18\u{1f98c}\u{1f9a2}\u{1f989}!!\u{1f422}\u{1f989}")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, ["Hello123orld!", "662\u{1f98c}eeds\u{1f99c}\u{1f99c}t", "\u{1f43b}Dywneedst", "Hello, World!", "Hello, World!", "\u{1f43b}Dywneeedst", "Hello123orld!", "Hello, World!", "Hello123orld!"], "Hello123orld!662\u{1f98c}eeds\u{1f99c}\u{1f99c}t\u{1f43b}DywneedstHello, World!Hello, World!\u{1f43b}DywneeedstHello123orld!Hello, World!Hello123orld!")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, ["Hw", "How", "much", "woHwod", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "wooood"], "HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwooood")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, ["Ho", "much", "wowod", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "How"], "HomuchwowodawoodchuckchuckifawoodchuckcouldchuckHow")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, ["1", "2", "3", "4", "This", "6", "99", "\u{2605}", "strings", "8", "555", "", "9", "10", "li8Hellsingleo,st", "5", "6"], "1234This699\u{2605}strings8555910li8Hellsingleo,st56")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "characters", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "5", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}characters\u{1f428}\u{1f42f}\u{1f99b}5\u{1f422}\u{1f98c}")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, ["12", "jumwowoquvSickod", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "jumps", "th6is", "jumps", "12", "jum"], "12jumwowoquvSickodthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, ["12", "jumwowoquvSickod", "multipule", "jum", "this\nstring\nhas\nmultiple\nnewlines", "wooodjum", "th6is", "12", "multipule"], "12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6is12multipule")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "", "\u{1f9a2}", "\u{1f422}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f42f}\u{1f99b}\u{1f9a2}\u{1f422}\u{1f422}")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, ["\u{1f31e}", "\u{1f9d0}\u{1f9d0}", "spaces", "\u{2605}", "!"], "\u{1f31e}\u{1f9d0}\u{1f9d0}spaces\u{2605}!")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, ["How", "much", "would", "woodchuck", "chuck", "if", "if", "wook", "could", "chuck", "wowoquvSickod", "much", "woodchuock", "would", "woodchuck"], "HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, ["1", "2", "3", "4", "6", "7", "8", "9"], "12346789")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, ["be", "How", "much", "would", "a", "woodchuck", "chuck", "if", "wooodchuck", "a", "woodchuck", "could"], "beHowmuchwouldawoodchuckchuckifwooodchuckawoodchuckcould")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "How\u{1f98c}", "minultiple\u{1f99b}", "any", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}How\u{1f98c}minultiple\u{1f99b}any\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f422}")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, ["\u{1f31e}", "\u{1f9d0}\u{1f9d0}", "8Hellsingle5woHwodo, World!", "\u{2605}", "strings!"], "\u{1f31e}\u{1f9d0}\u{1f9d0}8Hellsingle5woHwodo, World!\u{2605}strings!")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, ["\u{2605}\u{1f9a2}", "\u{1f31e}", "th6is", "\u{1f9d0}", "spaces", "\u{1f43c}\u{1f43c}", "\u{2605}", "!", "\u{1f31e}"], "\u{2605}\u{1f9a2}\u{1f31e}th6is\u{1f9d0}spaces\u{1f43c}\u{1f43c}\u{2605}!\u{1f31e}")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, ["\u{1f600}", "Jy", "$", "\u{1f31e}\u{1f31e}", "\u{1f9d0}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}Jy$\u{1f31e}\u{1f31e}\u{1f9d0}\u{2605}\u{1f308}!")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}t!!shis\nstring\nhas\nmultiple\nnewlines", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f99c}", "\u{1f422}", "\u{1f98a}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}t!!shis\nstring\nhas\nmultiple\nnewlines\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f99c}\u{1f422}\u{1f98a}")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, ["How", "mucuh", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "could"], "Howmucuhwoodwouldawoodchuckchuckifacould")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, ["\u{1f981}", "\u{1f989}Hw", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f99b}", "\u{1f98c}", "multipule", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f98c}", "\u{1f428}"], "\u{1f981}\u{1f989}Hw\u{1f98a}\u{1f43c}\u{1f428}\u{1f99b}\u{1f98c}multipule\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f98c}\u{1f428}")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, ["A", "b", "C"], "AbC")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, ["x", "Y", "z", "W", "k"], "xYzWk")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, ["x", "", "y", "z"], "xyz")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, ["x"], "x")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, [" "], " ")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, ["a", "ab", "abcd", "abcde", "abcdef"], "aababcdabcdeabcdef")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, ["123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18"], "1234567891011121415161718")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11"], "12345678910111213141516171811")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, ["123", "456", "789", "10", "11", "12", "13", "14", "needs", "15", "16", "17", "18", "456"], "1234567891011121314needs15161718456")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, ["The", "quick", "brown", "strings", "fox", "jumps", "over", "the", "lazy", "dog"], "Thequickbrownstringsfoxjumpsoverthelazydog")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, ["How", "much", "wood", "would", "thea", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "chuck"], "Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckchuck")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, ["123", "456", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18"], "12345678910any11121314string15161718")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, ["that", "a", "ab", "abc", "abcd", "abcde", "abcdef", "abc"], "thataababcabcdabcdeabcdefabc")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, ["123", "456", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18", "any"], "12345678910any11121314string15161718any")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, ["How", "much", "wood", "would", "thea", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "cchuck"], "Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckcchuck")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, ["a", "amuchb", "abcd", "abcde", "abcdef"], "aamuchbabcdabcdeabcdef")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, ["a", "ab", "abcde", "abcdef"], "aababcdeabcdef")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, ["a", "amuchb", "abcd"], "aamuchbabcd")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "18", "11"], "12345678910111213141516lazy1811")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuck")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, ["123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123"], "1234567891011121415161718123")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "18", "\u{2605}", "\u{1f308}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}18\u{2605}\u{1f308}!\u{1f31e}")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11"], "12345678910111213141516lazy3131811")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, ["The", "quick", "brown", "fox", "8", "jumps", "over", "the", "lazy", "dog"], "Thequickbrownfox8jumpsoverthelazydog")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, ["The", "qu\u{1f9d0}ck", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], "Thequ\u{1f9d0}ckbrownfoxjumpsoverthelazydog")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, ["123", "456", "8789", "10", "11", "12", "\u{1f99b}", "14", "15", "16", "lazy", "313", "18", "11"], "1234568789101112\u{1f99b}141516lazy3131811")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "a"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchucka")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11"], "12345678910111213141516lazy31131811")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}\u{1f98a}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f98a}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "spaces", "or", "characters", "in", "between", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweenthem")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, ["a", "ab", "abc", "abcd", "\u{1f98c}", "abcde", "abcdef"], "aababcabcd\u{1f98c}abcdeabcdef")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, ["1", "2", "3", "", "5", "66", "8", "9", "10"], "1235668910")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, ["Hello, World!", "Hello, Woworldrld!"], "Hello, World!Hello, Woworldrld!")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, ["123", "\u{2605}", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"], "123\u{2605}45678910111213141516thealazy31131811")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, ["ab", "abc", "abcd", "\u{1f98c}\u{1f98c}", "abcde", "abcdef"], "ababcabcd\u{1f98c}\u{1f98c}abcdeabcdef")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, ["quick", "Hello, World!", "sovertrings"], "quickHello, World!sovertrings")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, ["thhe", "The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], "thheThequickbrownfoxjumpsoverthelazydog")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, ["123", "456", "8789", "10", "11", "12", "1614", "\u{1f99b}", "14", "15", "16", "lazy", "313", "18", "11"], "12345687891011121614\u{1f99b}141516lazy3131811")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "woodchuck", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "no\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}", "\u{1f98c}", "\u{1f981}", "woodchuck", "\u{1f428}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}woodchuck\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}no\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}\u{1f98c}\u{1f981}woodchuck\u{1f428}")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f422}\u{1f989}")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"], "12345678910111213141516thealazy31131811")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, ["123", "789", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18"], "123789101112131415123161718")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, ["313", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"], "313hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11", "16"], "12345678910111213141516lazy3113181116")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, ["ab", "abc", "abcd", "\u{1f98c}", "abcde", "abcdef"], "ababcabcd\u{1f98c}abcdeabcdef")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f43b}")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, ["\u{1f99c}", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "\u{1f99c}muchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, ["a", "amuchb", "abcd", "chb", "abcde", "abcdef"], "aamuchbabcdchbabcdeabcdef")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, ["123", "456", "789", "10", "11", "12", "111", "13", "14", "15", "115", "16", "17", "18"], "123456789101112111131415115161718")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, ["How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwood")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11"], "1234567891078111long13141516lazy3131811")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, ["123", "456", "789", "10", "11", "12", "13", "14", "115", "16", "lazy", "3113", "18", "11", "16"], "123456789101112131411516lazy3113181116")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "10"], "12345678910111213141516lazy313181110")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, ["123", "456", "1amuchb0", "789", "10", "11", "12", "14", "15", "16", "17", "18"], "1234561amuchb07891011121415161718")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "spaces", "or", "characters", "in", "between", "iin", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweeniinthem")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, ["This", "is", "a", "long", "list", "of", "strings", "that", "needs", "to", "be", "concatenated", "into", "a", "single", "string", "without", "any", "or", "characters", "in", "between", "iin", "them"], "Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyorcharactersinbetweeniinthem")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, ["1", "2", "3", "", "66", "8", "11", "9", "10"], "12366811910")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "if", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodifawoodchuckcouldchuckwood")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, ["How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "much"], "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwoodmuch")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"], "12345678910111213141516lazy3131811110")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, ["\u{1f43b}", "chuck", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}chuck\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, ["123", "456", "114", "789", "10", "any", "11", "12", "13", "14", "string", "15", "16", "17", "18"], "12345611478910any11121314string15161718")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, ["123", "456", "10", "11", "12", "13", "14", "15", "1", "17"], "123456101112131415117")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f981}any", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f981}any\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f422}\u{1f989}")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, ["The", "qu\u{1f9d0}ck", "brown", "spaces", "fox", "jumps", "the", "lazy", "dog"], "Thequ\u{1f9d0}ckbrownspacesfoxjumpsthelazydog")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, ["chara1longcters", "hello\nworld", "characters", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"], "chara1longctershello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, ["123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18", "123"], "12345678910111211415161718123")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, ["This", "is", "a", "long", "list", "of", "strings", "needs", "tto", "be", "concatenated", "into", "a", "single", "string", "without", "any", "extra", "or", "characters", "hello\nworld", "in", "between", "them"], "Thisisalonglistofstringsneedsttobeconcatenatedintoasinglestringwithoutanyextraorcharactershello\nworldinbetweenthem")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, ["How", "much", "wood", "would", "\u{1f98c}a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "chuck"], "Howmuchwoodwould\u{1f98c}awoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f981}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f981}")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, ["abc", "abcd", "\u{1f98c}", "abcde", "abcdef", "abc"], "abcabcd\u{1f98c}abcdeabcdefabc")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "11"], "1234567891078111long13141516lazy313181111")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ["qu\u{1f9d0}ck", "brown", "spaces", "fox", "jumps", "the", "lazy", "dog"], "qu\u{1f9d0}ckbrownspacesfoxjumpsthelazydog")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, ["123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "17", "18"], "123456789\u{1f98c}1112131415161718")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "world", "11"], "1234567891078111long13141516lazy31318world11")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f99c}\u{1f422}\u{1f989}\u{1f43b}")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, ["The", "qu\u{1f9d0}ck", "brown", "spaces", "fox", "jumps", "lazy", "dog", "The"], "Thequ\u{1f9d0}ckbrownspacesfoxjumpslazydogThe")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}", "9"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}9")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, ["How", "much", "wood", "cck", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"], "Howmuchwoodcckwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ["hello", "a", "ammuchb", "amuchb", "abcd"], "helloaammuchbamuchbabcd")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, ["quick", "\u{1f99c}", "Hello, World!", "sovertrings"], "quick\u{1f99c}Hello, World!sovertrings")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, ["ab", "abc", "abcd", "betweenab", "\u{1f98c}\u{1f98c}", "abcde", "abcdef"], "ababcabcdbetweenab\u{1f98c}\u{1f98c}abcdeabcdef")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}9\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, ["that", "a", "ab", "abc", "abcd", "abcde", "abcdef", "abc", "a"], "thataababcabcdabcdeabcdefabca")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "wocodchuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"], "Howmuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, ["a", "ab", "abc", "abcd", "\u{1f98c}", "abcde", "abc8789d", "abcdef"], "aababcabcd\u{1f98c}abcdeabc8789dabcdef")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, ["a", "ab", "abc", "abcd", "\u{1f98c}", "abcde", "ab", "\u{1f98c}"], "aababcabcd\u{1f98c}abcdeab\u{1f98c}")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, ["123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "17", "18", "13"], "123456789\u{1f98c}111213141516171813")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, ["123", "456", "789", "10", "11", "12", "111", "13", "14", "15", "115", "16", "18"], "1234567891011121111314151151618")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, ["313", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"], "313this\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "cotheauld", "chuck", "wood", "chuck"], "Howmuchwoodwouldawoodchuckchuckifawoodchuckcotheauldchuckwoodchuck")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, ["chara1longHello, Woworldrld!rs", "hello\nworld", "characters", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"], "chara1longHello, Woworldrld!rshello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, ["111", "123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18", "123"], "11112345678910111211415161718123")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, ["ab", "abc", "abcd", "\u{1f98c}\u{1f98c}", "abcde", "abcdef", "abcde"], "ababcabcd\u{1f98c}\u{1f98c}abcdeabcdefabcde")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, ["1", "2", "3", "", "66", "8", "11", "9", "10", "2"], "123668119102")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, ["123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "14"], "12345610111213141511714")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, ["123", "amuchb", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789"], "123amuchb7891078111long13141516lazy3131811789")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789", "13"], "1234567891078111long13141516lazy313181178913")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, ["woodch8789uck", "How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "wood"], "woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwood")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, ["a", "amuchb", "chb", "313", "abcdef"], "aamuchbchb313abcdef")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, ["123", "456", "that", "10", "11", "12", "fox", "13", "14", "15", "16", "lazy", "18", "be"], "123456that101112fox13141516lazy18be")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, ["1", "2", "3", "", "66", "8", "11", "9", "10", "2", "10"], "12366811910210")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, ["The", "quick", "brown", "xfox", "8", "jumps", "over", "the", "lazy", "dog"], "Thequickbrownxfox8jumpsoverthelazydog")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, ["123", "456", "789", "10", "11", "14", "15", "16", "17", "18"], "12345678910111415161718")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "15", "16", "The", "lazy", "313", "18", "11", "11"], "1234567891078111long13141516Thelazy313181111")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "10"], "1234567891011121314151617181110")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, ["1", "2", "3", "", "66", "8", "11", "9", "10", "9"], "123668119109")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, ["123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"], "1231645678910111213141516lazy3131811110")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, ["amucmhb", "a", "amuchb", "abcd"], "amucmhbaamuchbabcd")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, ["123", "456", "10", "11", "12", "13", "144", "15", "1", "17"], "1234561011121314415117")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, ["thhe", "The", "quick", "brown", "fox", "jupmps", "over", "the", "lazy", "dog"], "thheThequickbrownfoxjupmpsoverthelazydog")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f428}", "\u{1f42f}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f428}\u{1f42f}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, ["123", "no", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11"], "123no78910111213141516thealazy31131811")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, ["\u{1f43b}", "\u{1f981}", "10", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f9a2}", "12", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}10\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f9a2}12\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, ["123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "without", "18", "13", "12"], "123456789\u{1f98c}111213141516without181312")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, ["chtock", "\u{1f43b}", "chuck", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "chtock\u{1f43b}chuck\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, ["\u{1f43b}", "\u{1f981}", "\u{1f98c}\u{1f98c}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}How", "\u{1f98c}"], "\u{1f43b}\u{1f981}\u{1f98c}\u{1f98c}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}How\u{1f98c}")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, ["single", "ab", "abcde", "abcdef"], "singleababcdeabcdef")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, ["123", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18"], "123789101112131415161718")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13"], "1234567891078111long1314115166313181178913")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, ["thhe", "The", "quick", "brown", "fox", "jupmps", "over", "the", "dog"], "thheThequickbrownfoxjupmpsoverthedog")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "10", "123"], "1234567891078111long131411516631318117891310123")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, ["\u{1f43b}", "chuck", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}", "\u{1f43c}"], "\u{1f43b}chuck\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}\u{1f43c}")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f43f}\u{fe0f}", "\u{2605}", "!"], "\u{1f600}\u{1f31e}$\u{1f43f}\u{fe0f}\u{2605}!")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, ["1", "2", "3", "", "5", "8", "9", "10"], "12358910")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, ["123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15"], "1231645678910111213141516lazy313181111015")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, ["123", "456", "789", "10", "11", "12", "13", "15", "16", "17", "18", "11"], "123456789101112131516171811")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, ["a", "ab", "abcd", "\u{1f98c}", "abcde", "achara1longctersbc8789d", "abcdef"], "aababcd\u{1f98c}abcdeachara1longctersbc8789dabcdef")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, ["1", "2", "3", "", "5", "66", "8", "9", "3jupmps", "10"], "123566893jupmps10")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, ["789", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18"], "789101112131415123161718")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, ["no", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18"], "no78910111213141516thealazy311318")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, ["123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"], "123133456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "18"], "12345678910111213141516171818")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, ["woodch8789uck", "How", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "wood", "wood"], "woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwoodwood")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "woodchuck"], "Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwoodchuck")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, ["extra123", "456", "between789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110"], "extra123456between78910111213141516lazy3131811110")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "much", "313", "18", "11", "10", "10"], "12345678910111213141516lazymuch31318111010")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, ["a", "ab", "abcde", "abcdef", "abcde"], "aababcdeabcdefabcde")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, ["qu\u{1f9d0}ck", "brown", "spaces", "fox", "jumps", "the", "this\nstring\nhas\nmultiple\nnewlines", "dog"], "qu\u{1f9d0}ckbrownspacesfoxjumpsthethis\nstring\nhas\nmultiple\nnewlinesdog")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, ["hello\nwrld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nwrldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, ["How", "much", "wood", "would", "\u{1f98c}a", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "chuck"], "Howmuchwoodwould\u{1f98c}awoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, ["cotheauld14", "no", "789", "10", "11", "13", "14", "15", "16", "thea", "lazy", "3113", "18"], "cotheauld14no789101113141516thealazy311318")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, ["The", "qu\u{1f9d0}ck", "brown", "sspaces", "fox", "jumps", "lazy", "dog", "The"], "Thequ\u{1f9d0}ckbrownsspacesfoxjumpslazydogThe")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, ["123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "133", "16", "without", "18", "13", "133", "12", "12"], "123456789\u{1f98c}1112131413316without18131331212")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "78"], "1234567891078111long131411516631318117891378")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f422}")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, ["123", "amuchb", "789", "10", "78", "newlines", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11", "789"], "123amuchb7891078newlines1long13141516lazy3131811789")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, ["much", "wood", "would", "\u{1f43c}", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "a"], "muchwoodwould\u{1f43c}awoodchuckchuckifawoodchuckcouldchuckwoodchucka")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, ["How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood"], "Howmuchwoodwouldifwoodchuckchuckifawoodchuckcoulldchuckwood")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "coulld", "woodchuck", "could", "chuck", "wood", "chuck", "a", "a"], "Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckaa")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, ["6", "123", "456", "789", "10", "11", "12", "13", "14", "115", "16", "lazy", "much", "313", "18", "11", "10", "10"], "6123456789101112131411516lazymuch31318111010")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, ["Ho", "much", "wood", "would", "a", "woodchuck", "chuck", "wocodchuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck"], "Homuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, ["amucmhb", "a", "!amuchb", "abcd"], "amucmhba!amuchbabcd")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, ["123", "56", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11"], "1235678910111213141516lazy3131811")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "18", "\u{2605}", "\u{1f308}", "!", "\u{1f31e}", "18"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}18\u{2605}\u{1f308}!\u{1f31e}18")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, ["How", "much", "wood", "would", "\u{1f98c}a", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck"], "Howmuchwoodwould\u{1f98c}awoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuck")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, ["123", "456", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "17", "18", "114"], "123456\u{1f98c}1112131415161718114")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, ["123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "abc8789d"], "123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, ["no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18"], "no78910111213141516lazy311318")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, ["a", "ab", "abcd", "abcde", "abcdef", "abcd"], "aababcdabcdeabcdefabcd")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, ["hello", "amhb", "a", "ammuchb", "amuchb", "abcd"], "helloamhbaammuchbamuchbabcd")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, ["123", "456", "1a..", "789", "10", "11", "100", "\u{1f981}any", "1", "14", "15", "16", "17", "18", "123"], "1234561a..7891011100\u{1f981}any11415161718123")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "amucmhb", "17", "18", "18"], "12345678910111213141516amucmhb171818")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, ["How", "much", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood", "chuck"], "Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuck")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "18", "456"], "12345678910111213141516171818456")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, ["123", "456", "789", "\u{1f98c}", "111", "12", "13", "14", "15", "16", "17", "18"], "123456789\u{1f98c}11112131415161718")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, ["123", "6", "10", "11", "12", "13", "14", "15", "16", "lazy", "18", "11", "10"], "123610111213141516lazy181110")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11", "3113"], "12345678910111213141516thealazy311318113113")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, ["123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "abc8789d", "11"], "123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d11")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, ["123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"], "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, ["123", "456", "789", "10", "11", "12", "13", "15", "16", "17", "18", "11", "11"], "12345678910111213151617181111")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, ["chtock", "\u{1f43b}", "8789", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "chtock\u{1f43b}8789\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "strings", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f981}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}strings\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f981}")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f99b}", "9"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f99b}9")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, ["123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "144", "15", "1", "17", "15"], "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121441511715")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, ["1", "chara1longcters", "3", "", "66", "8", "the", "9", "10"], "1chara1longcters3668the910")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, ["brownthis\nstring\nhas\nmultiple\nnewlines7789", "1", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "no\nnewline\nthis\nis\na..\nlong\nstring"], "brownthis\nstring\nhas\nmultiple\nnewlines77891hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringno\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, ["a", "\u{1f99b}", "abc", "abcd", "abcdef", "ab"], "a\u{1f99b}abcabcdabcdefab")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuckwood")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, ["How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "coulld", "chuck", "wood", "wood"], "Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwoodwood")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, ["1", "2", "3", "", "456", "66", "8", "11", "9", "10", ""], "12345666811910")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, ["abc", "no\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}", "abcd", "\u{1f98c}", "abcde", "abcdef", "abc", "no\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}"], "abcno\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}abcd\u{1f98c}abcdeabcdefabcno\nnewline\nthis\nis\na..\nlong\nstring\u{1f422}")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, ["123", "456", "1amuchb0", "7abcde89", "10", "118", "11", "12", "14", "15", "16", "17", "18"], "1234561amuchb07abcde891011811121415161718")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "1jupmps0"], "12345678910111213141516lazy31318111jupmps0")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, ["123", "789", "10", "11", "12", "13", "\u{1f98c}\u{1f98c}", "16", "17", "18"], "12378910111213\u{1f98c}\u{1f98c}161718")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, ["123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "1"], "1234561011121314151171")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "77\u{1f422}", "\u{1f989}", "\u{1f43b}", "\u{1f43b}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}77\u{1f422}\u{1f989}\u{1f43b}\u{1f43b}\u{1f43b}")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, ["123", "456", "1amuchb0", "7abcde89", "10", "118", "11", "12", "14", "15", "16", "17", "18", "11"], "1234561amuchb07abcde89101181112141516171811")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, ["How", "much", "wood", "would", "a", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much"], "Howmuchwoodwouldachuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, ["123", "456", "789", "10", "11", "13", "14", "15", "16", "thea", "lazy", "3113", "18", "11", "3113"], "123456789101113141516thealazy311318113113")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, ["123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123"], "123457891011121415161718123")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, ["123", "456", "789", "10", "11", "12", "15", "16", "17", "18"], "12345678910111215161718")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, ["789", "10", "6", "11", "12", "13", "14", "15", "123", "12abc3", "16", "17", "18"], "789106111213141512312abc3161718")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, ["456", "789", "10", "11", "12", "13", "17", "18", "11", "123!amuchb", "11"], "45678910111213171811123!amuchb11")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, ["The", "qu\u{1f9d0}ck", "brown", "spaces", "fox", "the", "lazy", "dog"], "Thequ\u{1f9d0}ckbrownspacesfoxthelazydog")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, ["between", "789", "10", "11", "12", "13", "\u{1f98c}\u{1f98c}", "16", "17", "18"], "between78910111213\u{1f98c}\u{1f98c}161718")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, ["123", "456", "789", "10", "11", "12", "spaces", "13", "14", "15", "16", "17", "18", "15", "10"], "123456789101112spaces1314151617181510")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, ["456", "789", "10", "11", "12", "13", "17", "18", "11", "123!amuchb", "11", "123!amuchb"], "45678910111213171811123!amuchb11123!amuchb")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, ["single", "aab", "abcde", "abcdef"], "singleaababcdeabcdef")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, ["123", "6", "11", "12", "13", "14", "15", "16", "lazy", "18", "11", "10"], "1236111213141516lazy181110")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, ["Hello, World!", "Hello, Waborld!", "Hello, Woworldrld!"], "Hello, World!Hello, Waborld!Hello, Woworldrld!")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, ["123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "3jupmps", "11", "12", "13", "144", "15", "1", "abc8789d"], "123133456456no\nnewline\nthis\nis\na..\nlong\nstring103jupmps111213144151abc8789d")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, ["a", "amuchb", "abcd", "amuchb"], "aamuchbabcdamuchb")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, ["123", "456", "1amuchb0", "789", "10", "11", "12", "14", "16", "117", "18"], "1234561amuchb0789101112141611718")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, ["abcdefHello, Woworldrld!", "a", "ab", "abc", "abcd", "\u{1f98c}", "abcde", "abcdef"], "abcdefHello, Woworldrld!aababcabcd\u{1f98c}abcdeabcdef")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, ["a", "ab", "abcde", "abcdef", "this", "a"], "aababcdeabcdefthisa")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, ["123", "456", "789", "10", "11", "12", "14", "15", "16", "17"], "12345678910111214151617")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, ["How", "much", "would", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "coulld", "chuck", "wood", "chuck", "much"], "Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuckmuch")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "9", "\u{1f989}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}9\u{1f989}\u{1f422}\u{1f989}")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, ["123", "133", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "abc878Dr\u{1f99b}9d", "10", "3jupmps", "11", "12", "13", "144", "15", "1", "abc8789d", "15"], "123133456456no\nnewline\nthis\nis\na..\nlong\nstringabc878Dr\u{1f99b}9d103jupmps111213144151abc8789d15")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "a"], "12345678910111213141516171811a")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f422}")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, ["How", "much", "wood", "\u{1f98c}a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "1amuchb0chuck", "woodchuck", "much", "chuck"], "Howmuchwood\u{1f98c}awoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuck")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, ["a", "amuchb", "abcd", "abcde", "abcdef", "abcdef"], "aamuchbabcdabcdeabcdefabcdef")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, ["hello\nwrld", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nwrldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, ["a", "ab", "abcde", "abcde"], "aababcdeabcde")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, ["12", "456", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10"], "124567891011121314lazyy1516thealazy31131811311310")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, ["123", "6", "10", "11", "12", "13", "14", "15", "lazy", "18", "11", "10"], "1236101112131415lazy181110")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, ["12", "456", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10", "12"], "124567891011121314lazyy1516thealazy3113181131131012")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, ["123", "456", "10", "11", "13", "14", "15", "1", "17", "14"], "123456101113141511714")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, ["123", "456", "8789", "10", "11", "12", "1614", "\u{1f99b}", "14", "15", "16", "3123", "lazy", "313", "18", "11"], "12345687891011121614\u{1f99b}1415163123lazy3131811")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ["The", "quick", "brown", "strings", "fox", "jumps", "over", "the", "lazy", "dog", "the"], "Thequickbrownstringsfoxjumpsoverthelazydogthe")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "\u{1f989}", "\u{1f99b}\u{1f99b}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}\u{1f989}\u{1f99b}\u{1f99b}9\u{1f989}\u{1f99c}\u{1f422}")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, ["How", "much", "wood", "would", "\u{1f98c}a", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck", "woodchuck"], "Howmuchwoodwould\u{1f98c}awoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "14", "could", "chuck", "wood", "chuck", "a"], "Howmuchwoodwouldawoodchuckchuckifawoodchuck14couldchuckwoodchucka")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, ["no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18", "18"], "no78910111213141516lazy31131818")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, ["123", "456", "789", "10", "11", "12", "1", "14", "15", "16", "17", "18characters", "123"], "12345678910111211415161718characters123")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, ["123", "456", "", "7879", "10", "78", "11", "1long", "13", "1", "15", "16", "lazy", "313", "18", "11"], "12345678791078111long1311516lazy3131811")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "18", "\u{2605}", "\u{1f308}", "!", "achara1longctersbc8789d", "\u{1f31e}"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}18\u{2605}\u{1f308}!achara1longctersbc8789d\u{1f31e}")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, ["quick", "\u{1f99c}", "Hello, World!", "sovertrings", "quick"], "quick\u{1f99c}Hello, World!sovertringsquick")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, ["How", "much", "wood", "would", "if", "woodchuck", "chuck", "if", "a", "coulld", "chuck", "woood", "wood"], "Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwooodwood")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, ["a", "ab18characters", "ab", "abcd", "\u{1f98c}", "\u{1f42f}", "abcde", "achara1longctersbc8789d", "abcdef"], "aab18charactersababcd\u{1f98c}\u{1f42f}abcdeachara1longctersbc8789dabcdef")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f422}\u{1f989}")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, ["chtock", "\u{1f43b}", "chuck", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f42f}", "\u{1f99b}", "", "\u{1f98c}", "\u{1f9a2}", "9", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f98c}"], "chtock\u{1f43b}chuck\u{1f981}\u{1f98a}\u{1f43c}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}9\u{1f989}\u{1f99c}\u{1f422}\u{1f98c}")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, ["a", "abc1amuchb0d", "amuchb", "abcd"], "aabc1amuchb0damuchbabcd")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "couldd", "a", "woodchuck", "could", "chuck", "wood", "woodchuck"], "Howmuchwoodwouisldifwoodchuckchuckifcoulddawoodchuckcouldchuckwoodwoodchuck")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, ["456", "789", "10", "11", "12", "13", "17", "78", "11", "123!amuchb", "11", "123!amuchb"], "45678910111213177811123!amuchb11123!amuchb")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "a", "woodchuck", "cotheauld", "chuck", "wood", "chuck"], "Howmuchwoodwouldawoodchuckchuckawoodchuckcotheauldchuckwoodchuck")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, ["The", "qu\u{1f9d0}ck", "brown", "spaces", "fox", "the", "lazy", "fox"], "Thequ\u{1f9d0}ckbrownspacesfoxthelazyfox")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, ["a", "ab", "abcde", "ab13cde"], "aababcdeab13cde")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, ["a", "ab", "abc", "abcd", "\u{1f98c}", "abcde", "abc8789d", "abcdef", "abcd"], "aababcabcd\u{1f98c}abcdeabc8789dabcdefabcd")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, ["123", "789", "10", "11", "12", "13", "\u{1f98c}\u{1f98c}", "16", "1", "18"], "12378910111213\u{1f98c}\u{1f98c}16118")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, ["123", "456", "that", "10", "11", "12", "fox", "13", "wouisld", "14", "characters", "15", "16", "lazy", "18", "be"], "123456that101112fox13wouisld14characters1516lazy18be")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, ["111", "123", "456", "789", "10", "11", "12", "1", "14", "15", "world", "17", "18", "123"], "11112345678910111211415world1718123")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, ["456", "10", "11", "12", "18characters10", "13", "14", "15", "1", "17", "14"], "45610111218characters1013141511714")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, ["123", "456", "10", "11", "12", "13", "14", "15", "1", "17", "12"], "12345610111213141511712")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, ["123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "or", "18", "123"], "1234578910111214151617or18123")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, ["a", "aa..b", "abc", "abcd", "\u{1f98c}", "abcde", "abcdef"], "aaa..babcabcd\u{1f98c}abcdeabcdef")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, ["12", "cckS", "789", "10", "11", "12", "13", "14", "lazyy", "15", "16", "thea", "lazy", "3113", "18", "11", "3113", "10"], "12cckS7891011121314lazyy1516thealazy31131811311310")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, ["123", "456", "789", "10", "11", "12", "13", "14", "1ab18characters5", "16", "17", "18"], "12345678910111213141ab18characters5161718")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, ["hello\nworld", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld"], "hello\nworldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, ["456", "789", "10", "11", "12", "113", "17", "woodch8789uck", "11", "123!amuchb", "11", "123!amuchb"], "45678910111211317woodch8789uck11123!amuchb11123!amuchb")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, ["123", "456", "1a..", "789", "10", "11", "100", "\u{1f981}any", "1", "14", "15", "16", "17", "18", "123", "\u{1f981}any", "16"], "1234561a..7891011100\u{1f981}any11415161718123\u{1f981}any16")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, ["123", "456", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17"], "123456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, ["\u{1f600}", "\u{1f31e}", "$", "!!", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "!"], "\u{1f600}\u{1f31e}$!!\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}!")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, ["123", "456", "789", "10", "111", "11", "12", "13", "14", "15", "16", "lazy", "3113", "18", "11"], "12345678910111111213141516lazy31131811")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, ["123", "amuchb", "789", "10", "78", "newlines", "1long", "13", "14", "15", "16", "lazy", "iif3\u{1f9d0}", "18", "11", "789"], "123amuchb7891078newlines1long13141516lazyiif3\u{1f9d0}1811789")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, ["The", "qu\u{1f9d0}ck", "brown", "fox", "jumps", "the", "lazy", "dog", "dog"], "Thequ\u{1f9d0}ckbrownfoxjumpsthelazydogdog")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, ["123", "45", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123", "11"], "12345789101112141516171812311")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f422}\u{1f422}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f422}", "\u{1f989}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f422}\u{1f422}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f422}\u{1f989}")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, ["The", "quick", "brown", "strings66trsings", "fox", "jumps", "over", "the", "lazy", "dog"], "Thequickbrownstrings66trsingsfoxjumpsoverthelazydog")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, ["123", "789", "10", "11", "12", "13", "14", "16", "17", "18"], "1237891011121314161718")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f9a2}", "9", "1", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f981}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f9a2}91\u{1f989}\u{1f99c}\u{1f422}\u{1f981}")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, ["How", "much", "wood", "would", "\u{1f98c}a", "mucch", "woodchuck", "chuck", "if", "would", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck", "much", "Hw", "chuck", "woodchuck"], "Howmuchwoodwould\u{1f98c}amucchwoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f422}\u{1f422}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "\u{1f422}", "\u{1f989}", "\u{1f422}", "\u{1f989}", "\u{1f43c}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f422}\u{1f422}\u{1f98c}\u{1f989}\u{1f99c}\u{1f422}\u{1f989}\u{1f422}\u{1f989}\u{1f43c}")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, ["much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "wouisld"], "muchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwouisld")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckawoodchuckcouldchuckwood")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, ["much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "woodchuck"], "muchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, ["\u{1f43b}", "\u{1f981}", "10", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f9a2}", "12", "\u{1f99c}", "\u{1f422}", "\u{1f43b}"], "\u{1f43b}\u{1f981}10\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f9a2}12\u{1f99c}\u{1f422}\u{1f43b}")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, ["123", "10", "11", "12", "13", "14", "15", "123", "16", "17", "18", "11"], "12310111213141512316171811")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "if", "a", "wouisold", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckifawouisoldwoodchuckcouldchuckwood")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, ["\u{1f600}", "\u{1f31e}", "$", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "18", "\u{2605}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}$\u{1f9d0}\u{1f43f}\u{fe0f}18\u{2605}!\u{1f31e}")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, ["The", "quick", "brown", "fox", "jumps", "laz\u{1f98c}y", "over", "the", "lazy", "dog"], "Thequickbrownfoxjumpslaz\u{1f98c}yoverthelazydog")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "11", "a", "15", "123"], "12345678910111213141516171811a15123")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "aHw", "woodchuck", "could", "chuck", "wood"], "HowmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifaHwwoodchuckcouldchuckwood")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, ["123", "789", "10", "11", "12", "", "\u{1f42f}", "13", "15", "123", "16", "17", "18"], "123789101112\u{1f42f}1315123161718")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, ["\u{1f43b}", "\u{1f981}", "\u{1f98a}", "\u{1f43c}", "\u{1f428}", "\u{1f42f}", "\u{1f99b}", "\u{1f98c}", "\u{1f989}", "\u{1f99c}", "77\u{1f422}", "abcdefHello, Woworldrld!\u{1f31e}\u{1f43b}", "\u{1f43b}", "\u{1f43b}"], "\u{1f43b}\u{1f981}\u{1f98a}\u{1f43c}\u{1f428}\u{1f42f}\u{1f99b}\u{1f98c}\u{1f989}\u{1f99c}77\u{1f422}abcdefHello, Woworldrld!\u{1f31e}\u{1f43b}\u{1f43b}\u{1f43b}")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, ["123", "456", "789", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "10", "123", "456"], "1234567891078111long131411516631318117891310123456")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "a", "woodchuck", "could", "chuck", "wood"], "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodawoodchuckcouldchuckwood")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, ["123", "456", "789", "10", "1cotheauld14", "12", "14", "15", "this\nstring\nhas\nmultiple\nnewlines", "16", "17", "18"], "123456789101cotheauld14121415this\nstring\nhas\nmultiple\nnewlines161718")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, ["12newlines77893", "456", "10", "11", "12", "13", "144", "15", "1", "17"], "12newlines778934561011121314415117")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, ["How", "much", "wood", "\u{1f98c}a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "1amuchb0chuck", "woodchuck", "much", "chuck", "woodchuck"], "Howmuchwood\u{1f98c}awoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuckwoodchuck")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, ["no", "789", "10", "11", "12", "13", "14", "15", "16", "", "lazy", "3113", "18", "3113"], "no78910111213141516lazy3113183113")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, ["1123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "17", "18"], "1123456789\u{1f98c}1112131415161718")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, ["no", "789", "10", "11", "extra123", "12", "14", "15", "16", "", "3113", "18"], "no7891011extra12312141516311318")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, ["123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17", "1", "123"], "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151171123")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, ["quick", "\u{1f99c}", "144", "Hello, World!", "sovertrings"], "quick\u{1f99c}144Hello, World!sovertrings")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, ["123", "6", "10", "11", "1", "13", "14", "15", "qX", "\u{1f98a}", "11", "10"], "123610111131415qX\u{1f98a}1110")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, ["hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, ["123", "456", "1amuchb0", "789", "10", "11", "12", "14", "16", "117", "8789", "18"], "1234561amuchb07891011121416117878918")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, ["123", "456", "7989", "10", "78", "11", "1long", "13", "14", "115", "16", "6", "313", "18", "11", "789", "13", "78", "18"], "12345679891078111long13141151663131811789137818")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, ["123", "456", "1a..", "789", "10", "11", "100", "\u{1f981}any", "1", "14", "15", "16", "17", "18", "123", "123"], "1234561a..7891011100\u{1f981}any11415161718123123")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, ["123", "no", "789", "10", "11", "12", "13", "14", "15woodch8789uck", "16", "thea", "lazy", "3113", "laaoQsy", "18", "11", "laaoQsy"], "123no789101112131415woodch8789uck16thealazy3113laaoQsy1811laaoQsy")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, ["quick", "Hello, World!", "sovertrings", "sovertrings"], "quickHello, World!sovertringssovertrings")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, ["123", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "without", "18", "13", "12", "13", "13"], "123456789\u{1f98c}111213141516without1813121313")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, ["How", "much", "wood", "would", "\u{1f98c}a", "woodchuck", "chuck", "if", "a", "woodchuck", "could", "chuck", "wood", "chuck", "odchuck", "much", "chuck"], "Howmuchwoodwould\u{1f98c}awoodchuckchuckifawoodchuckcouldchuckwoodchuckodchuckmuchchuck")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, ["hello\nworld", "newlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "this\nstring\nhas\nmultiple\nnewlines", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines"], "hello\nworldnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, ["a", "amumchb", "abcd", "amuchb"], "aamumchbabcdamuchb")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, ["456", "10", "11", "12", "18characters10", "13", "14", "15", "1", "17", "14", "1"], "45610111218characters10131415117141")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, ["\u{1f99c}", "Hello, World!", "sovertrings", "cuvYLYH", "quick"], "\u{1f99c}Hello, World!sovertringscuvYLYHquick")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, ["123", "16", "456", "789", "10", "11", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15", "456"], "1231645678910111213141516lazy313181111015456")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, ["123", "16", "456", "789", "10", "11", "Hello, Woworldrld!", "12", "13", "14", "15", "16", "lazy", "313", "18", "11", "110", "15"], "123164567891011Hello, Woworldrld!1213141516lazy313181111015")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, ["123", "456", "789", "10", "11", "12", "15", "16", "17", "18", "123"], "12345678910111215161718123")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, ["123", "456", "789", "10", "11", "12", "13", "14", "15", "16", "17", "18", "456"], "123456789101112131415161718456")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, ["123", "456", "10", "11", "12", "13", "14", "15", "16", "amucmhb", "17", "18", "18"], "12345610111213141516amucmhb171818")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, ["1", "33", "2", "3", "", "5", "66", "8", "9", "3jupmps", "10", "2"], "13323566893jupmps102")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, ["How", "much", "wood", "would", "a", "woodchuck", "chuck", "if", "a", "coulld", "woodchuck", "could", "chuck", "wood", "chuck", "a", "chubrownthisck", "a"], "Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckachubrownthiscka")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, ["How", "much", "wood", "wouisld", "if", "woodchuck", "chuck", "wouislthis", "wmultipleood", "iif", "a", "woodchuck", "could", "chuck"], "Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuck")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, ["123", "133", "4566", "456no\nnewline\nthis\nis\na..\nlong\nstring", "10", "11", "12", "13", "144", "15", "1", "17", "456no\nnewline\nthis\nis\na..\nlong\nstring"], "1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117456no\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, ["123", "456", "789", "111", "78", "11", "1long", "13", "14", "15", "16", "lazy", "313", "18", "11"], "12345678911178111long13141516lazy3131811")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, ["\u{1f600}", "\u{1f31e}", "$", "!!", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "\u{2605}", "\u{1f308}", "114\u{1f600}", "!"], "\u{1f600}\u{1f31e}$!!\u{1f9d0}\u{1f43f}\u{fe0f}\u{2605}\u{1f308}114\u{1f600}!")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, ["313", "456no", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring"], "313456nothis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, ["123", "454", "789", "10", "11", "13", "14", "1ab18characters5", "16", "17", "18", "14"], "123454789101113141ab18characters516171814")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, ["1123", "9789", "456", "789", "\u{1f98c}", "11", "12", "13", "14", "15", "16", "17", "18", "11"], "11239789456789\u{1f98c}111213141516171811")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, ["123", "456", "789", "10", "11", "12", "14", "15", "16", "17", "18", "123", "11"], "123456789101112141516171812311")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, ["313", "this\nstring\nhas\nmultiple\nnewlines"], "313this\nstring\nhas\nmultiple\nnewlines")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, ["chara1longHello, Woworldrld!rs", "hello\nworld", "no\nnewline\nthis\nis\na..\nlong\nstring", "has", "this\nstring\nhas\nmultiple\nnewlines"], "chara1longHello, Woworldrld!rshello\nworldno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, ["a", "aa..b", "abc", "\u{1f98c}", "abcde", "abcdef"], "aaa..babc\u{1f98c}abcdeabcdef")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, ["Hello, World!", "hello\nworld", "this\nstring\nhas\nmultiple\nnewlines", "no\nnewline\nthis\nis\na..\nlong\nstring", "hello\nworld", "hello\nworld"], "Hello, World!hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringhello\nworldhello\nworld")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, ["2", "3", "", "5", "66", "8", "9", "3jupmps", "10"], "23566893jupmps10")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, ["1", "33", "2", "3", "", "5", "66", "8", "9", "10", "2"], "1332356689102")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, ["789", "10", "11", "extra123", "12", "14", "15", "16", "", "3113", "18"], "7891011extra12312141516311318")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, ["The", "qu\u{1f9d0}ck", "brown", "spaces", "fox", "jumps", "if", "lazy", "dog", "The"], "Thequ\u{1f9d0}ckbrownspacesfoxjumpsiflazydogThe")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, ["amucmhb", "a", "amuchb", "1jupmps0"], "amucmhbaamuchb1jupmps0")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, ["\u{1f600}", "\u{1f31e}", "$", "10", "\u{1f9d0}", "\u{1f43f}\u{fe0f}", "18", "\u{2605}", "!", "\u{1f31e}"], "\u{1f600}\u{1f31e}$10\u{1f9d0}\u{1f43f}\u{fe0f}18\u{2605}!\u{1f31e}")
    puts "ok 862 HEP_OK_TOKEN"
  end
end
