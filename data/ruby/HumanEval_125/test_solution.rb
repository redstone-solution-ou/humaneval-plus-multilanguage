require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, txt, expected)
    got = split_words(txt)
    assert(got == expected, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, "Hello world!", ["Hello", "world!"])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "Hello,world!", ["Hello", "world!"])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "Hello world,!", ["Hello", "world,!"])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "Hello,Hello,world !", ["Hello,Hello,world", "!"])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "abcdef", 3)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "aaabb", 2)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "aaaBb", 1)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "", 0)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "Hello?", 2)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "abc deg", ["abc", "deg"])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "aaa,bbb", ["aaa", "bbb"])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "Hello World!", ["Hello", "World!"])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "123,456", ["123", "456"])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "abc123", 1)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "Hello , world !", ["Hello", ",", "world", "!"])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "apple, banana, orange, grapefruit", ["apple,", "banana,", "orange,", "grapefruit"])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "1234", 0)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "HELLO WORLD", ["HELLO", "WORLD"])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "aabc123", 1)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "Hellabc123o , world !", ["Hellabc123o", ",", "world", "!"])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "HELLOHELLO WORLD WOORLD", ["HELLOHELLO", "WORLD", "WOORLD"])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "g", 0)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "aaabc123", 1)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "Hello ,Hello? world !", ["Hello", ",Hello?", "world", "!"])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "Hello dWorlld!", ["Hello", "dWorlld!"])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "Hello WdWorlld!", ["Hello", "WdWorlld!"])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "abc de", ["abc", "de"])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "aabc123Hello World!", ["aabc123Hello", "World!"])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "abcd de", ["abcd", "de"])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "2aaabc123", 1)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "abcHELLOHELLO WOORLD WOORLD de", ["abcHELLOHELLO", "WOORLD", "WOORLD", "de"])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "abcHello World! deg", ["abcHello", "World!", "deg"])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "NDcwhK", 1)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "abca123", 1)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "abcHELLOHELLO WRLD de", ["abcHELLOHELLO", "WRLD", "de"])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "Helalabc123o , world !", ["Helalabc123o", ",", "world", "!"])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "dabcd de", ["dabcd", "de"])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "ab cd deg", ["ab", "cd", "deg"])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "abcHELLOHELLO WRabcHELLOHELLO WOORLD WOORLD deLD de", ["abcHELLOHELLO", "WRabcHELLOHELLO", "WOORLD", "WOORLD", "deLD", "de"])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "NDcwK", 0)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "Hello ,Hello? rld !", ["Hello", ",Hello?", "rld", "!"])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "Hello , world Hello , world !!", ["Hello", ",", "world", "Hello", ",", "world", "!!"])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "Helalabc123o , bworld !", ["Helalabc123o", ",", "bworld", "!"])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "HELLOHello , world !HELLO WORLD WOOLRLD", ["HELLOHello", ",", "world", "!HELLO", "WORLD", "WOOLRLD"])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "abcabc a123", ["abcabc", "a123"])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "abcHello , deworabcd dded a123", ["abcHello", ",", "deworabcd", "dded", "a123"])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "Hello ,Helaabc123lo? rld  !", ["Hello", ",Helaabc123lo?", "rld", "!"])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "ababc123", 2)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "12344", 0)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "H!ello WdWorlld!", ["H!ello", "WdWorlld!"])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "Heab cd deglled 1234", ["Heab", "cd", "deglled", "1234"])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "aaabc123aabc123Hello World!", ["aaabc123aabc123Hello", "World!"])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "dabcd aaabc123aabc123Hello World!e", ["dabcd", "aaabc123aabc123Hello", "World!e"])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "oHelldHelled !", ["oHelldHelled", "!"])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "abc g", ["abc", "g"])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "Hello ,Hello? rlaabc123c d !", ["Hello", ",Hello?", "rlaabc123c", "d", "!"])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "abcHELLOHELLO WRLLD dee", ["abcHELLOHELLO", "WRLLD", "dee"])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "abce deg", ["abce", "deg"])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "Hello , worHelled ld !", ["Hello", ",", "worHelled", "ld", "!"])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "aaa3bc123", 1)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "Helalabc123o , bworldNDcwhK!", ["Helalabc123o", ",", "bworldNDcwhK!"])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "aabc12abc1233", 2)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "ab cd degab cd deg", ["ab", "cd", "degab", "cd", "deg"])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "Hello , world HellHello , eworabcd deHello2aaabc123 , world !d o , world !!", ["Hello", ",", "world", "HellHello", ",", "eworabcd", "deHello2aaabc123", ",", "world", "!d", "o", ",", "world", "!!"])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "ab cdg deg", ["ab", "cdg", "deg"])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "aObcLHELLOHELLO WRLD de", ["aObcLHELLOHELLO", "WRLD", "de"])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "aObcLHELLOHELLOHELLO WORLD WOORLDHELLO WRLD de", ["aObcLHELLOHELLOHELLO", "WORLD", "WOORLDHELLO", "WRLD", "de"])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "HelloHello ,Helaabc123lo? rld  ! ,Hello? world Hello ,Hello? rlaabc123c d !!", ["HelloHello", ",Helaabc123lo?", "rld", "!", ",Hello?", "world", "Hello", ",Hello?", "rlaabc123c", "d", "!!"])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "Heab cabcHello World! degd deglled 1234", ["Heab", "cabcHello", "World!", "degd", "deglled", "1234"])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "14", 0)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "zAMobwxrx", 5)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "HHelblo ,Helaabc123lo? rl", ["HHelblo", ",Helaabc123lo?", "rl"])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "HELLOD", 0)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "ab cd cdeg", ["ab", "cd", "cdeg"])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "abcHello Worlld! deg", ["abcHello", "Worlld!", "deg"])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "abcHello , deworabcd dHello , worHelled ld !ded a123", ["abcHello", ",", "deworabcd", "dHello", ",", "worHelled", "ld", "!ded", "a123"])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "ab cdg deg12344", ["ab", "cdg", "deg12344"])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "gg", 0)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "aaa,bb", ["aaa", "bb"])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "Hello , woapple, banana, orange, grapefruitrld Hello , world !!", ["Hello", ",", "woapple,", "banana,", "orange,", "grapefruitrld", "Hello", ",", "world", "!!"])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "zAMorx", 3)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "Hello , world HellHello ,d !d o , world !!", ["Hello", ",", "world", "HellHello", ",d", "!d", "o", ",", "world", "!!"])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "HOHello , world !HELLO WORLD WOOLRLD", ["HOHello", ",", "world", "!HELLO", "WORLD", "WOOLRLD"])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "NHello , world Hello , world !!DcwhK", ["NHello", ",", "world", "Hello", ",", "world", "!!DcwhK"])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "Hello ,Hello? waaa,bborld !", ["Hello", ",Hello?", "waaa,bborld", "!"])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "HHelblo ,Helaabc123lo? rlabcHello Worlld! deg", ["HHelblo", ",Helaabc123lo?", "rlabcHello", "Worlld!", "deg"])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "Hello , w orld Hello , world !!", ["Hello", ",", "w", "orld", "Hello", ",", "world", "!!"])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "aObcLOHELLO HELLOHELLO WORLD WOORLDHELLO WRLaabc123D de", ["aObcLOHELLO", "HELLOHELLO", "WORLD", "WOORLDHELLO", "WRLaabc123D", "de"])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "oHeHlldHelled !", ["oHeHlldHelled", "!"])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "dabcd aaabc123aabab cdg deg12344c123Hello World!e", ["dabcd", "aaabc123aabab", "cdg", "deg12344c123Hello", "World!e"])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "aaab cdg deg12344a,bbb", ["aaab", "cdg", "deg12344a,bbb"])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "NDcwhwK", 1)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "ab ecd degab cd deg", ["ab", "ecd", "degab", "cd", "deg"])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "Testing with spaces, commas and odd-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spaces,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "Testing error handling when None is passed as the input parameter", ["Testing", "error", "handling", "when", "None", "is", "passed", "as", "the", "input", "parameter"])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidocious"])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "This text contains no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "This also has no whitespaces, but only has commas like, this, and, that, so we should split on commas", ["This", "also", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "A normal sentence with whitespaces and no commas", ["A", "normal", "sentence", "with", "whitespaces", "and", "no", "commas"])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "ABCDEFG", 0)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "k", 0)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "A normal sentence with whitespaces and noommas", ["A", "normal", "sentence", "with", "whitespaces", "and", "noommas"])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "should", 3)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "eZWOsSCmTx", 1)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "so", 0)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "Testing erros the input parameter", ["Testing", "erros", "the", "input", "parameter"])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "supercalifragilisticexpialidocious64", 11)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "kk", 0)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "wOWbbX", 2)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "normal", 3)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "v!mll!d", 4)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "handling", 5)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "only", 2)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "supercalifragilisticexpiali12345,67890cious", ["supercalifragilisticexpiali12345", "67890cious"])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "like", 1)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "errsos", 2)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "A mix of spaces and commas like this,should split as,words,and numbersthhis, like 12345,678900", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbersthhis,", "like", "12345,678900"])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "A mix of antidisestatheblishmentarianism,0", ["A", "mix", "of", "antidisestatheblishmentarianism,0"])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "A mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "A mix of spaces and commas like thids,should split as,word s,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "thids,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "commas,a", ["commas", "a"])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "as,words,,a", ["as", "words", "a"])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "trrf.vph", 7)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "this,should", ["this", "should"])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "sentence", 3)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "such", 1)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "None", 1)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "jp", 2)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious", ["A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccificateion,", "supercalifragilisticexpialidolcious"])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "jpnormal", 5)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "A mix of spacesk and commas like this,should split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spacesk", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "of", 1)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "A normal sentence with whitespacpes and noommas", ["A", "normal", "sentence", "with", "whitespacpes", "and", "noommas"])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "onlyed!vhllxblxyqv", 12)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,k", ["dz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "k"])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "Testing", 2)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "text", 3)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "supercalifragilisticexpiali12345,67890ciousA normal sentence with whitespaces and noommas", ["supercalifragilisticexpiali12345,67890ciousA", "normal", "sentence", "with", "whitespaces", "and", "noommas"])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "A mix of spacesk and cohould split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "o", 0)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "seisntence", 3)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "commas", 0)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "A", 0)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "aUTtCDfe", 2)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "Tesrameter", 3)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "onlyedjp!vhllxblxyqv", 14)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "jwzfxwpfxyqkiaUTtCDfe", 9)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "normabitl", 5)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "pniceasssantidisestatheblishmentarianism,0ed", ["pniceasssantidisestatheblishmentarianism", "0ed"])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "A normal sentences with whitespaces and noommas", ["A", "normal", "sentences", "with", "whitespaces", "and", "noommas"])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "Sep", 1)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "supercalifragilisticexpiali1esd;2345,67890cious", ["supercalifragilisticexpiali1esd;2345", "67890cious"])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "aUTtCaeDfe", 2)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "aalalsoso", 2)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "whitespacpes", 4)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "with", 2)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "ek!m,rkk", ["ek!m", "rkk"])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "onlyed!lowercasevhllxblxyqv", 14)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "A mix of spacesk and cohould split as,words,and numbers,67890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,67890"])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "lipneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidocious"])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "spaces", 1)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "on", 1)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "llike", 2)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "supercalifragilistiicexpiali1esd;2345,67890cious", ["supercalifragilistiicexpiali1esd;2345", "67890cious"])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "passed", 2)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "sentences", 3)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "A normal sentence w3.9.7ith whitespaces and noommas", ["A", "normal", "sentence", "w3.9.7ith", "whitespaces", "and", "noommas"])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasing", ["hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "bA", 1)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "A niA normal sentence with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "niA", "normal", "sentence", "with", "whitespaces", "and", "noommasce", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "noommas", 1)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "luiist", 2)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "hjklpzryebaproyqtmq.", 10)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "sh(defaultas,words,and,oulsupercalifragilisticexpiali1esd;2345,67890ciousd", ["sh(defaultas", "words", "and", "oulsupercalifragilisticexpiali1esd;2345", "67890ciousd"])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "hsUoS", 1)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "input", 3)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "A normal hsUoSsentence with whitespacpes and noommas", ["A", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommas"])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "noommasce", 1)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "A mix of spacesk and cohould split as,words,and numbers,67890th", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,67890th"])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "sspaces", 1)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "Testing error handling when None is prassed as the input parameter", ["Testing", "error", "handling", "when", "None", "is", "prassed", "as", "the", "input", "parameter"])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "also", 1)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbersthhis,"])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "A normal sentence with whtitespaces and no commas", ["A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas"])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "mix", 1)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "A mix of spacesk and cohould split as,words,and numbers,u67890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,u67890"])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "iunput", 3)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "A mix of spacesk and cohould split as,hjklpwords,and numbers,67890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890"])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "oweA", 0)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890text", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890text"])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.191v6", "64", "bit", "(AMD64)]"])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "mplizuvx;pz", 7)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "supercalifragilisticexpialidolcious", 12)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "GSG", 0)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "es", 0)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestabclishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "A mix of spacesk and cohould split as,hjklpwords,and numbers,6A normal sentence with whtitespaces and no commas7890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas7890"])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "supercalifragilisticexpialidocus64", 11)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "Nonee!m,r", ["Nonee!m", "r"])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "supercalifragilisticexpiali1esd;2345,67890cioubits", ["supercalifragilisticexpiali1esd;2345", "67890cioubits"])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "antThis", 3)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "no", 1)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "A mix of spaces and commas like this,shoulld split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "(AMD64)supercalifragilisticexpiali1esd;2345,67890cioubits]", ["(AMD64)supercalifragilisticexpiali1esd;2345", "67890cioubits]"])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "sentencne", 4)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "aalso", 1)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "d", 1)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "onlyedjp!vspacesxblxyqv", 12)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "26", 0)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "As mix of antidisestatheblishmentarianism,0", ["As", "mix", "of", "antidisestatheblishmentarianism,0"])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "floccinaucinihilipilificateion,p", ["floccinaucinihilipilificateion", "p"])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,phanhdlAidocious"])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "wen", 1)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-orspacesc,der", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "antidisestatheblishmentarianism,0", ["antidisestatheblishmentarianism", "0"])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "lowercasek", 2)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "luist", 2)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidthxdkazwhvui,ocious"])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "spacesc,supercalifragilisticexpialidocious", ["spacesc", "supercalifragilisticexpialidocious"])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "floccinaucinihiilion,p", ["floccinaucinihiilion", "p"])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "A mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890"])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateion,phanhdlAidocious"])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "A mix of spaces and commas like this,should split as,words,and n,umbersthhis, like 12345,678900", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "n,umbersthhis,", "like", "12345,678900"])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "noommamms", 1)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "eA", 0)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "niA", 1)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "jwzfxwpfxyqkiaUTtCkDfe", 9)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "A mix of spacesk and cohould split as,ds,and numbers,6A normal sentence with whtitespaces and no commas7890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas7890"])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "08:14:53)", 0)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "jgKFmqluVX", 2)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "anti", 2)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "jnormal", 4)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "ants", 2)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "comA normal hsUoSsentence with whitespacpes and noommasmas,a", ["comA", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommasmas,a"])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "As", 0)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "onlyed!vhllxblxycomA normal hsUoSsentence with whitespacpes and noommasmas,aqvv", ["onlyed!vhllxblxycomA", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommasmas,aqvv"])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "sentencnne", 5)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "Testing error handling when None is prasseed as the input parasentencnnemeter", ["Testing", "error", "handling", "when", "None", "is", "prasseed", "as", "the", "input", "parasentencnnemeter"])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasing", ["hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "A nice list of words laucinihilipilificateion, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilisticexpialidocious"])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "hanhdlA normilal sentence with whitespaces and no floccinaucinihilipilificateion,commasing", ["hanhdlA", "normilal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "we", 0)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "aUTtCDe", 1)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "fFQFb", 2)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "supercalifragilisticexpi ali12345,67890ciousA normal sentence with whitespaces and noommas", ["supercalifragilisticexpi", "ali12345,67890ciousA", "normal", "sentence", "with", "whitespaces", "and", "noommas"])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "commasA mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890,a", ["commasA", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890,a"])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "tetxt", 4)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "wiiwth", 2)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "aajwzfxwpfxyqkiaUTtCDfelso", 10)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "andTesting with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp", ["andTesting", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "luiiust", 2)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "nlbormal", 5)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "parameter", 4)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "noommamsms", 1)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "antidianism,0", ["antidianism", "0"])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "words", 2)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "antidim,0", ["antidim", "0"])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "o3.9.7nTesrameterly", 5)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "[MSC", 0)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "08:1:53)", 0)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "this,ishouldno", ["this", "ishouldno"])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "normaaal", 3)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf", ["hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingf"])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "v!mll!md", 4)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "whtitespaces", 4)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "A nice list of words like antidisestablishmentarianism, pneumonoultr amicroscopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultr", "amicroscopicsilicovolcanoconsiosis,", "floificateion,phanhdlAidocious"])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing", ["hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosing"])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "A nice list of words laucinihilipilificateion, supercalifragilisiticexpialidocious", ["A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilisiticexpialidocious"])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "sentencesas,words,and", ["sentencesas", "words", "and"])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "(AMD64)supercalifragilisticexpiali1esd;2345,67x890cioubits]", ["(AMD64)supercalifragilisticexpiali1esd;2345", "67x890cioubits]"])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "supercalifragilisticexpiali12345,67890ciousA", ["supercalifragilisticexpiali12345", "67890ciousA"])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "ttetxt", 5)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "floccinaucinihilnipilificateion,commasing", ["floccinaucinihilnipilificateion", "commasing"])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "aUTtCaeDf12345,6antThis7890texte", ["aUTtCaeDf12345", "6antThis7890texte"])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "whtitespasaces", 4)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "nbormal", 4)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "cohould", 3)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "this,shoulld", ["this", "shoulld"])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "like,None", ["like", "None"])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "flo2021,ccinaucinihilipilificateion,p", ["flo2021", "ccinaucinihilipilificateion", "p"])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "uflo2021,ccinaucinihilipilificateion,p", ["uflo2021", "ccinaucinihilipilificateion", "p"])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas", ["A", "normal", "sentencPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbersthhis,", "e", "with", "whtitespaces", "and", "no", "commas"])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "A normal hsUoSsentence with whitespacpletterses aantindisestablishmentarianoism,nd", ["A", "normal", "hsUoSsentence", "with", "whitespacpletterses", "aantindisestablishmentarianoism,nd"])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "jgKaantindisestablishmentarieanoism,ndFmqluVX", ["jgKaantindisestablishmentarieanoism", "ndFmqluVX"])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "llikbA normal sentence with whitespacpes and noommasdf,e", ["llikbA", "normal", "sentence", "with", "whitespacpes", "and", "noommasdf,e"])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "parameeter", 4)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "pneumonoultr", 6)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentence with whtitespaces and no cosmmas7890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "cosmmas7890"])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinauA", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890cinihilipilification,", "supercalifragilisticexpialidocious"])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "floccinaucinihilipilificateion,commasingf", ["floccinaucinihilipilificateion", "commasingf"])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "hanhdlA", 5)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "supercalifragias,ds,andlisticexpialidolcious", ["supercalifragias", "ds", "andlisticexpialidolcious"])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "Testing with spaceanA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces and no commas7890d,s, commas and odd-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spaceanA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "with", "whtitespaces", "and", "no", "commas7890d,s,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "noommaswOWbbXmas,a", ["noommaswOWbbXmas", "a"])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "cmomamas", 0)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosinges", ["hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosinges"])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbgqersthhis, \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbgqersthhis,"])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "whitespaces", 3)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "64", 0)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "Python", 3)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "A mix of spaceswithds,a90th", ["A", "mix", "of", "spaceswithds,a90th"])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "prasseed", 3)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "normabishouldtl", 8)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "Python 3.9.7 (defaultA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n", ["Python", "3.9.7", "(defaultA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.191v6", "64", "bit", "(AMD64)]"])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestabclishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidocious"])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "tluitst", 4)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "hjyklpzryebaproyqtmq.", 10)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousersthhis,"])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "texxt", 4)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAdocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateion,phanhdlAdocious"])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd", ["s,A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textnd"])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "and,only", ["and", "only"])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "A mix of spaceshanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing and commas like this,sho uld split as,words,and n,umbersthhis, like 12345,678900", ["A", "mix", "of", "spaceshanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosing", "and", "commas", "like", "this,sho", "uld", "split", "as,words,and", "n,umbersthhis,", "like", "12345,678900"])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "0s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd8:1:53)", ["0s,A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textnd8:1:53)"])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "jwzfxwpfxysupercalifragilistiicexpiali1esd;2345,67890ciousqkiaUTtCDfe", ["jwzfxwpfxysupercalifragilistiicexpiali1esd;2345", "67890ciousqkiaUTtCDfe"])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious"])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "numbers", 3)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis,e", ["sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis", "e"])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "spaceswithds,a90th", ["spaceswithds", "a90th"])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "uld", 2)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "mnumbers", 3)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasingos", ["hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingos"])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "v.191v6", 2)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "sh(defaultas,words,and,oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345,67890ciousd", ["sh(defaultas", "words", "and", "oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345", "67890ciousd"])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "owenweA", 1)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "aUUTtCDDfe", 2)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "supercalifragilistiicexpiali1esd;2345,67aUTtCDfeus", ["supercalifragilistiicexpiali1esd;2345", "67aUTtCDfeus"])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "cohoul", 2)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "hanmhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf", ["hanmhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingf"])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "Pythnlbormalon", 8)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "cmomams", 0)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "s,and", ["s", "and"])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "eZWOhasSCSmTx", 2)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "noommasmas,aqvv", ["noommasmas", "aqvv"])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "whitejwzfxwpfxyqkiaUTtCkDfespaces", 12)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "A normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommas", ["A", "normal", "sentence", "with", "whitespacpes", "andamicroscopicsilicovolcanoconsiosis,", "noommas"])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "supercalifragilisticexpi", 9)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "erros", 2)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpialidolcious", ["A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "flocciantThisficateion,", "supercalifragilisticexpialidolcious"])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "odd-order", 5)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "08:14:53s,A)", ["08:14:53s", "A)"])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "supercalifragilisticexpiali1esd;2345,67890A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidociouscioubits", ["supercalifragilisticexpiali1esd;2345,67890A", "nice", "list", "of", "words", "lipneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidociouscioubits"])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingfNone", ["hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingfNone"])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "A nice list of words like antidisestaxpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestaxpialidocious"])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "hanhdlA normial sentence with whitespaAces and no floccinaucinihilipilificateion,commasing", ["hanhdlA", "normial", "sentence", "with", "whitespaAces", "and", "no", "floccinaucinihilipilificateion,commasing"])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialideocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialideocious"])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "aUTtTCDfe", 2)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "ihandlingnput", 8)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "A mix of swepacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", ["A", "mix", "of", "swepacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "onlyed!vhlllxbdlxyqv", 14)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "floccinaucinihilipilificateion,phanhdlAdocious", ["floccinaucinihilipilificateion", "phanhdlAdocious"])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "A nospaceswithds,a90thrmal seentence with whitespacpes and noommas", ["A", "nospaceswithds,a90thrmal", "seentence", "with", "whitespacpes", "and", "noommas"])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "Tesrametercohould", 6)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "antidhanhdlAhmentarianism,0", ["antidhanhdlAhmentarianism", "0"])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidoci", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidoci"])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "spaceshanhdslA", 6)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "A niA normal sentennce with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "niA", "normal", "sentennce", "with", "whitespaces", "and", "noommasce", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "08:14:53s,A1)", ["08:14:53s", "A1)"])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "2onlyed!lowercasevhllxblxyqv6", 14)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "s,A", ["s", "A"])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "bdhsUoS", 3)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "A niA normal sentence with whitespaces and nfhhj,eion,p supercalifragilisticexpialidocious", ["A", "niA", "normal", "sentence", "with", "whitespaces", "and", "nfhhj,eion,p", "supercalifragilisticexpialidocious"])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilifiA mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890cateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilifiA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890cateion,phanhdlAidocious"])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-porder lowercase letters like a, bdf, hjklp", ["Testing", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-porder", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "hjkllp", 5)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "This text contains no whitespaces but has commas,a persupercalifragias,ds,andlisticexpialidolcious,iod, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "persupercalifragias,ds,andlisticexpialidolcious,iod,", "and", "odd-orspacesc,der", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "e", 0)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "antidisestaxpialidocious", 8)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "odd-ordkkrer", 6)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "A mix of spacesk a nd cohould split as,words,and numbers,67890", ["A", "mix", "of", "spacesk", "a", "nd", "cohould", "split", "as,words,and", "numbers,67890"])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "whitespaAces", 3)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", ["A", "mix", "of", "swepacesk", "a", "nd", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "64hjkllp", 5)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "floccinaucinihilipspaces,ilificateion,p", ["floccinaucinihilipspaces", "ilificateion", "p"])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "A mix of spacesk and coentence with whtitespaces and no commas7890", ["A", "mix", "of", "spacesk", "and", "coentence", "with", "whtitespaces", "and", "no", "commas7890"])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "anantidisesttheblishmentarianism,tThis", ["anantidisesttheblishmentarianism", "tThis"])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "A nice luist of words like antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious", ["A", "nice", "luist", "of", "words", "like", "antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccificateion,", "supercalifragilisticexpialidolcious"])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "commasA", 0)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "like,antidisestablishmentaroianism,None", ["like", "antidisestablishmentaroianism", "None"])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "spaceswithdalidociousilicovolcanoconiosis,s,a90th", ["spaceswithdalidociousilicovolcanoconiosis", "s", "a90th"])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "08:14:53)rma", 1)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "TesThis text contaA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousins no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxzting error handling when None is prasseed as the input parasentencnnemeter", ["TesThis", "text", "contaA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousins", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxzting", "error", "handling", "when", "None", "is", "prasseed", "as", "the", "input", "parasentencnnemeter"])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "oweneweA", 1)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "odd-orspacesc,der", ["odd-orspacesc", "der"])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "Pythdon 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["Pythdon", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "fFbQ", 2)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "eYCWxHSAHY", 1)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "error", 3)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "ek!manA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence witdh whtitespaces and no commas7890d,,rkk", ["ek!manA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "witdh", "whtitespaces", "and", "no", "commas7890d,,rkk"])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "anA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces atluitstnd no commas7890d,teaxxt", ["anA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "with", "whtitespaces", "atluitstnd", "no", "commas7890d,teaxxt"])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinauA", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890cinihilipilification,", "supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious"])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "A A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious", ["A", "A", "mix", "of", "antidisestatheblishmentarianism,0nice", "list", "of", "words", "like", "antidisestabcolishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidocious"])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "that,jgKFmqluVX", ["that", "jgKFmqluVX"])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "266", 0)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "eYCWxlaucinihilipilitficateion,SAHY", ["eYCWxlaucinihilipilitficateion", "SAHY"])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccoinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccoinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "(defaultAanti", 6)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "parameterPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["parameterPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "bu", 1)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "supercaagilisticexpi", 6)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "A nice list of words like anetidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "anetidisestablishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "A nice list of words like antidisestablistrrf.vphhmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablistrrf.vphhmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,phanhdlAidocious"])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "aUTtCDnumbers,6Afe", ["aUTtCDnumbers", "6Afe"])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "wwitdhhitespaAces", 6)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "anantidisesttheblishmentarianism,tThimplizuvx;zs", ["anantidisesttheblishmentarianism", "tThimplizuvx;zs"])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "(defanti", 4)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "onalyedjp!vspacesxblxyqv", 12)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "as,words,a", ["as", "words", "a"])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "A normal sentence with white spacpes and noommas", ["A", "normal", "sentence", "with", "white", "spacpes", "and", "noommas"])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "jpnormalA nospaceswithds,a90thrmal seentence with whitespacpes and noommas", ["jpnormalA", "nospaceswithds,a90thrmal", "seentence", "with", "whitespacpes", "and", "noommas"])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "sentencpneumonoultramicroscopiccsilicovolcanoconsiosis,e", ["sentencpneumonoultramicroscopiccsilicovolcanoconsiosis", "e"])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "spacesk", 1)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "odd-rorder", 6)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "aUTtCDefe", 2)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "ce with whitespacpes and noommasmas,a", ["ce", "with", "whitespacpes", "and", "noommasmas,a"])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "suchsupercalifragilistiicexpiali1esd;2345,67aUTtCsDfeus", ["suchsupercalifragilistiicexpiali1esd;2345", "67aUTtCsDfeus"])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "cohomplizuvx;pzuld", 10)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas", ["A", "normal", "sentencPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidthxdkazwhvui,ocious", "bit", "(AMD64)]numbersthhis,", "e", "with", "whtitespaces", "and", "no", "commas"])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "08andTesting:14:53)rma", 5)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious5,67890anoism,eweA", ["antidisestablishmentariA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "1234A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious5,67890anoism,eweA"])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "noommammsupercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidociouss", ["noommammsupercalifrspacesupercalifragilisticexpialidocious64", "agilisticexpialidociouss"])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,pi supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,pi", "supercalifragilisticexpialidocious"])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "eJhmlrros", 4)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "xdkJhml", 4)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "eYCWxHSAHHY", 1)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "spaceanA", 2)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "split", 3)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "sswepacesk", 1)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "Python 3.9.7 (default, Sep 26 202Nonee!m,r1, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "202Nonee!m,r1,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis, floccinaucinihilipilificateion,p fragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis,", "floccinaucinihilipilificateion,p", "fragilisticexpialidocious"])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "SAHY", 0)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "atluitstnd", 6)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "this,shjgKaantindisestablishmentarieanoism,ndFmqluVXoulld", ["this", "shjgKaantindisestablishmentarieanoism", "ndFmqluVXoulld"])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "12345,67890text", ["12345", "67890text"])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "2lipneumonoultramicroscopicsilicovolcanthperiod,his,6", ["2lipneumonoultramicroscopicsilicovolcanthperiod", "his", "6"])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "spaceA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociouss", ["spaceA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociouss"])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "A mix of spacesk apnd cohould split as,words,and numbers,67890th", ["A", "mix", "of", "spacesk", "apnd", "cohould", "split", "as,words,and", "numbers,67890th"])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "A nice list of words like antidisest,ablishmentarianism, pneumonoultr amicrosclopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious", ["A", "nice", "list", "of", "words", "like", "antidisest,ablishmentarianism,", "pneumonoultr", "amicrosclopicsilicovolcanoconsiosis,", "floificateion,phanhdlAidocious"])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "pneumonouoltr", 6)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "xdkazwhvui", 5)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "e!m,r", ["e!m", "r"])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencsepacese with whtitespaces and no cosmmas7890", ["A", "mix", "of", "swepacesk", "a", "nd", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencsepacese", "with", "whtitespaces", "and", "no", "cosmmas7890"])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "thisl,shoulld", ["thisl", "shoulld"])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "supercal3ifragilistiicexpiali1esd;2345,67aUTtCDfeus", ["supercal3ifragilistiicexpiali1esd;2345", "67aUTtCDfeus"])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "noormal", 3)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "xdkazwvui", 4)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "floccinaucinihilipilificateion,commasingos", ["floccinaucinihilipilificateion", "commasingos"])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsileicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsileicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousersthhis,"])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "sent12345,67890encnne", ["sent12345", "67890encnne"])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "contaA", 2)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "Pytholipneumonoiultramicroscopicsilicovolcanoconiosis,n", ["Pytholipneumonoiultramicroscopicsilicovolcanoconiosis", "n"])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "as,ds,and", ["as", "ds", "and"])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "A nice list of words laucinihilipilificateion, supercalifragilistaicexpialidocious", ["A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilistaicexpialidocious"])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "aspaceanAntidisestaxpialinospaceswithds,a90thrmaldocious", ["aspaceanAntidisestaxpialinospaceswithds", "a90thrmaldocious"])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "supercalifragilisticexpiali12345,6sA", ["supercalifragilisticexpiali12345", "6sA"])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "aUUTtCA A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidociousDfe", ["aUUTtCA", "A", "mix", "of", "antidisestatheblishmentarianism,0nice", "list", "of", "words", "like", "antidisestabcolishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidociousDfe"])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "xdkazwhvanAui", 6)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "nsoommamms", 1)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "lsupercalifragias,ds,andlisticexpialidolcious", ["lsupercalifragias", "ds", "andlisticexpialidolcious"])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "nd", 2)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "supercalifragilistiiPythdoncexpiali1esd;2345,67aUTtCDfeus", ["supercalifragilistiiPythdoncexpiali1esd;2345", "67aUTtCDfeus"])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "A mix of spacesk and cohould split as,words,sand numbers,67890", ["A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,sand", "numbers,67890"])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpiialidolcious", ["A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "flocciantThisficateion,", "supercalifragilisticexpiialidolcious"])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "white", 2)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "hhjklpzryoebaproyqtmq.", 11)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateexpialidocious5,67890anoism,eweA", ["antidisestablishmentariA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "1234A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateexpialidocious5,67890anoism,eweA"])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p  supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der loA mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textwercase lett ers such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-orspacesc,der", "loA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textwercase", "lett", "ers", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "A nice list of words like antidisestablishmentarianism, pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "A mix olipneumonoultramicroscopics,iliscovolcanoconiosis,f spaces and commas like this,shoulld split as,words,ers like 12345,67890", ["A", "mix", "olipneumonoultramicroscopics,iliscovolcanoconiosis,f", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890"])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "dodd-order", 6)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "nfhnhj,eion,p", ["nfhnhj", "eion", "p"])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "TA normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommashis", ["TA", "normal", "sentence", "with", "whitespacpes", "andamicroscopicsilicovolcanoconsiosis,", "noommashis"])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "A maix of spaces and commascommasidisestatheblishmentarianism, like thids,should split as,word s,and numbers like 12345,67890", ["A", "maix", "of", "spaces", "and", "commascommasidisestatheblishmentarianism,", "like", "thids,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "ABCDEF", 0)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "aaaBbccDd", 2)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "$%^&*()_+", 0)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "ABC", 0)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "Testing error handling when None is passedp as the input parameter", ["Testing", "error", "handling", "when", "None", "is", "passedp", "as", "the", "input", "parameter"])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "llik", 2)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "A mix of spaces and commas a,like this,should split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "Testing Jhmlerror handling when None is passed as the input parametter", ["Testing", "Jhmlerror", "handling", "when", "None", "is", "passed", "as", "the", "input", "parametter"])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "A normal sentand,s", ["A", "normal", "sentand,s"])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "lowercase", 2)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "Testing Jhmlerror handling when Nod as the input parametter", ["Testing", "Jhmlerror", "handling", "when", "Nod", "as", "the", "input", "parametter"])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "ABCDEFJhmlerrorG", 5)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "A norma,l se(default,ntand,s", ["A", "norma,l", "se(default,ntand,s"])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "This alwso has no whitespaces, but only has commas like, this, and, that, so we should split on commas", ["This", "alwso", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "A nice list of words like anblxyqvlipilification, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "anblxyqvlipilification,", "supercalifragilisticexpialidocious"])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "A mix of spaces and commas a,like this,should split as,wo(default,rds,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,and", "numbers", "like", "12345,67890"])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "spaccommases", 1)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "Testing with spaces, commas and d-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spaces,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "norma,l", ["norma", "l"])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "A norma,l ase(default,ntand,s", ["A", "norma,l", "ase(default,ntand,s"])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "spacmases", 1)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocious"])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "This also has n26o whitespaces, but only has commas like, this, and, that, so we should split on commas", ["This", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "normsplita,l", ["normsplita", "l"])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf, hjklp", ["Testing", "with", "spaces,", "commas", "and", "odd-oerrorrder", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "A mix of spaces and commas a,like this,should sspa45,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890"])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "sspa45,67890", ["sspa45", "67890"])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "3.9.7", 0)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "has", 1)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "Testing Jhmlerror handling when None is psed as the input parametter", ["Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "the", "input", "parametter"])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "Nodtext", 4)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "contains", 3)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "Nodte2021,xt", ["Nodte2021", "xt"])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "nprtvxz", 7)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "xdkkazwhui", 4)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "Nodte22021,xt", ["Nodte22021", "xt"])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "n26o", 1)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "Testing with spaces, commas and odid-order lowercase letters like a, bdf, hjklp", ["Testing", "with", "spaces,", "commas", "and", "odid-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "odid-order", 5)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD64)] \n", ["Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "(AMD64)]"])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "Testinaserror handling when None is passed as the input parametter", ["Testinaserror", "handling", "when", "None", "is", "passed", "as", "the", "input", "parametter"])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "Nodteand021,xt", ["Nodteand021", "xt"])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "odd-oerrorrder", 8)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "Testing with spsos, commas and d-order lowercase letters like a, bdfsupercalifragilisticexpialidocious, hjklp", ["Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdfsupercalifragilisticexpialidocious,", "hjklp"])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \n", ["Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparamete", "bit", "(AMD64)]"])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "A mix of spaces and commas a,like this,should sspa45,67spsos,890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67spsos,890"])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "rerror", 4)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "vparamete", 4)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "3.99.7", 0)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "A mix of spaces and commas a,like this,should sspaA45,67spsos,890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspaA45,67spsos,890"])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "Testing swith spaces, commas and d-orderbsdf, hjklp", ["Testing", "swith", "spaces,", "commas", "and", "d-orderbsdf,", "hjklp"])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "A mix of spaces and commas a,likme this,should sspaA45,67spsos,890", ["A", "mix", "of", "spaces", "and", "commas", "a,likme", "this,should", "sspaA45,67spsos,890"])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "sentand,s", ["sentand", "s"])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "Python 3.9.7 (default, Sep 26 2:14:53) [MSC v.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "ase(defwhitespaces,ault,ntand,s", ["ase(defwhitespaces", "ault", "ntand", "s"])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "xvparameter.1916dkazwhvui", 10)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "2021", 0)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890"])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "This text contains no whitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "vparae", 3)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "A mix Sepof spaces and commas,words,andas a,like tos,890", ["A", "mix", "Sepof", "spaces", "and", "commas,words,andas", "a,like", "tos,890"])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "oNodte22021,xt", ["oNodte22021", "xt"])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "6n26o", 1)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "Testing swith spaces,A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", ["Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "rerrr", 4)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "sspsa45,67890", ["sspsa45", "67890"])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMbdf,D64)] \n", ["Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMbdf,D64)]"])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "ovpNoneeten", 5)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "lTestinaserrorlik", 7)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "A norma,l se(defaultjwzfxwpfxyqpki,ntand,s", ["A", "norma,l", "se(defaultjwzfxwpfxyqpki,ntand,s"])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklp", ["Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64jwzfxwpfxyqpki", "bit", "(AMD64)]", "hjklp"])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "NodTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpteand021,xt", ["NodTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpteand021,xt"])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "Testing withers like a, bdf, hjklp", ["Testing", "withers", "like", "a,", "bdf,", "hjklp"])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "psed", 2)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "vparpae", 4)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "soo", 0)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters esuch as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[onMSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "spaccocmmases", 1)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "[onMSC", 1)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "supertcalifragilisticexpialidocious", 12)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "v!m!d", 2)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "A normal sentence with wvparpaehitaespaces and no commas", ["A", "normal", "sentence", "with", "wvparpaehitaespaces", "and", "no", "commas"])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "nannd", 4)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "ase(default,ntand,s", ["ase(default", "ntand", "s"])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "ase(defwhitespacexvparameter.1916dkazwhvuis,ault,ntand,s", ["ase(defwhitespacexvparameter.1916dkazwhvuis", "ault", "ntand", "s"])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "jwzfxwpfxyqki", 7)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "a,Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n", ["a,Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[onMSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "supertcalifragilisticexpialidociousxpialidocious", 16)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "hjklp", 4)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "FGWpneumonowJFeiKU", 3)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "3.99.", 0)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "A mix of spaces and commas a,like this,shouldm sspa45,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shouldm", "sspa45,67890"])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "This also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", ["This", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "Jhml", 2)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "spaspsos,ces,Testinaserror", ["spaspsos", "ces", "Testinaserror"])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "Python 3.niA4)] \n", ["Python", "3.niA4)]"])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "textt", 4)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "pse(default,d", ["pse(default", "d"])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "hjklpteand021,xt", ["hjklpteand021", "xt"])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "A mix of spacces and commas like this,should split as,words,and numbers like 12345,67890", ["A", "mix", "of", "spacces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "commas,words,andas", ["commas", "words", "andas"])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "Nod", 1)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "trhasrfh.vph", 9)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", ["lowrcaJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se"])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "it", 1)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "pse(default,jwzfxwpfxyqkid", ["pse(default", "jwzfxwpfxyqkid"])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "containsjwzfxwpfxyqpki", 11)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "Testing Jhmlerror handling when None is psed as tspaspsos,ces,Testinaserrorhe input parametter", ["Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parametter"])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "oNodte2split2021,xt", ["oNodte2split2021", "xt"])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "spaces,A", ["spaces", "A"])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "wxdkazwhvui", 5)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "P ython 3.niA4)] \n", ["P", "ython", "3.niA4)]"])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "A nice list of words like antildisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "nice3.niA4)]", 2)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "os2:14:53)h3ould", 3)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "nanndd", 5)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "supertcalifragilisticealsoxpialidocious", 13)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "Nood", 1)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "Nodtexxt", 5)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "JhPython 3.9.7 (defabd,u 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \nml", ["JhPython", "3.9.7", "(defabd,u", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]", "ml"])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "thisd,should", ["thisd", "should"])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf , hjklp", ["Testing", "with", "spaces,", "commas", "and", "odd-oerrorrder", "lowercase", "letters", "like", "a,", "bdf", ",", "hjklp"])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "thisd,s,hould", ["thisd", "s", "hould"])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "vpaalsorametebThis also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", ["vpaalsorametebThis", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "Pysspsa45,67890thon 3.niA4)] \n", ["Pysspsa45,67890thon", "3.niA4)]"])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parametter", ["Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parametter"])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "Sepof", 2)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "sesd;", 1)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "This text contains no whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "ccommas,a", "period,", "anPython", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]", "d", "odd-order", "lowercasel", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "A nice list of words like antildisestablishmentarianism, pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "This text contains no whuitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whuitespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "A mix of spaces and commas a,likA mix of spacces and commas like this,should split as,words,and numbers like 12345,67890e this,should sspa45,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,likA", "mix", "of", "spacces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890e", "this,should", "sspa45,67890"])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "A normal sentence with winputvparpaehJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb, no commas", ["A", "normal", "sentence", "with", "winputvparpaehJhml", "ed!vhllxblxyqv", "sesd;", "b", "o", "jwzfxwpfxyqki", "gq", "trrfh.vph", "xdkaTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpzrwhvui", "k", "v!mll!d", "eh!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,", "no", "commas"])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "rerrism,r", ["rerrism", "r"])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "jwzfxwjpfxyqki", 8)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "sspsa45,467890", ["sspsa45", "467890"])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "A(AMbdf,D64)] nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious", ["A(AMbdf,D64)]", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "a,Python", ["a", "Python"])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "odid-ordv!mslld!der", 10)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "seand,s", ["seand", "s"])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "(defau", 2)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "jwzfxwpfxos2:14:53x)h3ouldyqki", 11)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "llTesteinaserrorlik", 8)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "(deefau", 2)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "Testinaserror handlia,likAng when None is passed as theTesting withers like a, bdf, hjklp input parametter", ["Testinaserror", "handlia,likAng", "when", "None", "is", "passed", "as", "theTesting", "withers", "like", "a,", "bdf,", "hjklp", "input", "parametter"])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "supertcalifragilisticeA", 8)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "supertcalifragilisticeawhensoxpialidocious", 14)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "trrfh.vph", 8)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious"])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "Python 3.9.7 (defau 2021,m 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(defau", "2021,m", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "b", 1)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "ofA mix of spaces and commas a,like this,should sspaA45,67spsos,890", ["ofA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspaA45,67spsos,890"])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "This text contains nto whitespaces but has commas,a period, and  odd-order lowercase letters sucth as bd, fhhj, and nprtvxz", ["This", "text", "contains", "nto", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "sucth", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "lowercasel", 3)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "ssov!m!d", 2)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "aiC", 0)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "A mix of spaces and commas like this,should splite as,words,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "splite", "as,words,and", "numbers", "like", "12345,67890"])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "Testing swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", ["Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "sentan,ssentand,s", ["sentan", "ssentand", "s"])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "Python 3.9.7 (defau 2021,m 08:14:563) [MSC vparameter.1916 64 bit (AMD64)] \n", ["Python", "3.9.7", "(defau", "2021,m", "08:14:563)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "reTesting with spaces, commas and odd-order lowercase letters like bdf, hjklprrr", ["reTesting", "with", "spaces,", "commas", "and", "odd-order", "lowercase", "letters", "like", "bdf,", "hjklprrr"])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "a,Pythhandlingon", ["a", "Pythhandlingon"])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "odiid-order", 5)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussed", ["pA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocioussed"])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "spaspseos,ces,Testinaserror", ["spaspseos", "ces", "Testinaserror"])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragiseand,sisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragiseand,sisticexpialidocious"])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "llilk", 3)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "A normal sentence with wvand no commas", ["A", "normal", "sentence", "with", "wvand", "no", "commas"])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "No", 0)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "NonJhml", 3)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "i", 0)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "3Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", ["3Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "ase(defwhitespaces,eault,ntand,s", ["ase(defwhitespaces", "eault", "ntand", "s"])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter", ["Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parameter"])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "sspsa45,4667890", ["sspsa45", "4667890"])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk", ["lTesting", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklplilk"])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "A normal sentence wtith wvand no commas", ["A", "normal", "sentence", "wtith", "wvand", "no", "commas"])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", ["dz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "se"])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter", ["Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameter"])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "pseed", 2)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "ase(default,ntadnd,s", ["ase(default", "ntadnd", "s"])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "sspsa45,,467890", ["sspsa45", "467890"])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "Asentan,sJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG", ["Asentan,sJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG"])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "Testing error handling whellikn None is passed as the input parameter", ["Testing", "error", "handling", "whellikn", "None", "is", "passed", "as", "the", "input", "parameter"])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "[onMCSC", 1)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "Testing Jh  when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter", ["Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameter"])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "Python 3.9.7 (dshoiuldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshoiuldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "A mix of spaces and commas a,likA mix of spacces and commas like1 thlettersis,should split as,words,and numbers like 12345,67890e this,should sspa45,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,likA", "mix", "of", "spacces", "and", "commas", "like1", "thlettersis,should", "split", "as,words,and", "numbers", "like", "12345,67890e", "this,should", "sspa45,67890"])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "2021,pneumono", ["2021", "pneumono"])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "Testing error haas,wo(default,rds,a1ndndling when None is passed as the input parameter", ["Testing", "error", "haas,wo(default,rds,a1ndndling", "when", "None", "is", "passed", "as", "the", "input", "parameter"])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "xdkkaism,zwhui", ["xdkkaism", "zwhui"])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "A normal sentence wtiwithth wvand no commas", ["A", "normal", "sentence", "wtiwithth", "wvand", "no", "commas"])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "This alwso has no whitespaces, but only has commas like, this, and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb, that, so we should split on commas", ["This", "alwso", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] 9\n", ["Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]", "9"])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "Testinaserror", 5)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "but", 2)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "This text contains no whitespaces but has  comcmas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx", ["This", "text", "contains", "no", "whitespaces", "but", "has", "comcmas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvx"])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "ttPython 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \nexxt", ["ttPython", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparamete", "bit", "(AMD64)]", "exxt"])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "Noonee", 1)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "A mix of spaces and commas a,lik0e this,should split as,wo(default,rds,and numbers like 12345,67890", ["A", "mix", "of", "spaces", "and", "commas", "a,lik0e", "this,should", "split", "as,wo(default,rds,and", "numbers", "like", "12345,67890"])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "A nice list of words like antidisestablishmentarianirerrorsm, pneumono supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianirerrorsm,", "pneumono", "supertcalifragilisticexpialidocious"])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "ws", 0)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "eA normal sentence wtith wvand no commas", ["eA", "normal", "sentence", "wtith", "wvand", "no", "commas"])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "Testing error handn None is passed as the input parameter", ["Testing", "error", "handn", "None", "is", "passed", "as", "the", "input", "parameter"])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "sucth", 2)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious", ["antidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious"])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "A normaal sentantexttd,s", ["A", "normaal", "sentantexttd,s"])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "Nodteaand021,xt", ["Nodteaand021", "xt"])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "whidz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFGtespaces", ["whidz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "sentancommasd", "sBCDEFGtespaces"])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "xdkkaism,zsupercalifragilisticexpialidociouswhui", ["xdkkaism", "zsupercalifragilisticexpialidociouswhui"])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumas,words,andono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucisnihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "a,likA", ["a", "likA"])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "sspathis,shounormalld45,67890", ["sspathis", "shounormalld45", "67890"])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "hjkklpteand021,xt", ["hjkklpteand021", "xt"])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "A nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r", ["pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis", "m", "r"])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "A nice list of wordlxyqvlipilification, supercalifragilisticexpialidocious", ["A", "nice", "list", "of", "wordlxyqvlipilification,", "supercalifragilisticexpialidocious"])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "[onMCSvparameter.1916C", 6)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "oNodtesplit2021,xt", ["oNodtesplit2021", "xt"])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "sspsa45,467s890", ["sspsa45", "467s890"])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "vpaalsorlso has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", ["vpaalsorlso", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "This text contains no whitespaces but has  comcmas, a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx", ["This", "text", "contains", "no", "whitespaces", "but", "has", "comcmas,", "a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvx"])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "xdkkazodid-ordv!mslld!derwhui", 14)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "odid-orderABCDEFG", 5)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and id-orderbsdf, hjklplilk", ["lTesting", "switlTesatinaserrorlikh", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "id-orderbsdf,", "hjklplilk"])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "vlike1!mll!d", 5)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "sspathis,shttPythonounormalld45,67890", ["sspathis", "shttPythonounormalld45", "67890"])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "noarma,l", ["noarma", "l"])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "vpaalsorlso has n26o wohitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so wei should split on commas", ["vpaalsorlso", "has", "n26o", "wohitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "wei", "should", "split", "on", "commas"])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "supertcalifreagilisticexpialidociousxpialidocious", 16)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "jwzfx14miis,m,x:53x)h3ouldyqki", ["jwzfx14miis", "m", "x:53x)h3ouldyqki"])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "ABCDEFJhmlFerrorG", 5)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "ase(efault,ntadnd,s", ["ase(efault", "ntadnd", "s"])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "switlTesatinaserrorlikh", 9)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "Testing error haas,wo(default,rds,a1ndndling when None is passed as the inoNodte22021,xtput parameter", ["Testing", "error", "haas,wo(default,rds,a1ndndling", "when", "None", "is", "passed", "as", "the", "inoNodte22021,xtput", "parameter"])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "Testing error handlipng whellikn None is passed as the input parameter", ["Testing", "error", "handlipng", "whellikn", "None", "is", "passed", "as", "the", "input", "parameter"])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "vparameter.1916", 5)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "This text contains no whitespaces but has  commas,a period, and  odd-order lowccommas,aercase letters esuch as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowccommas,aercase", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "thlettersis,should", ["thlettersis", "should"])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "hjklpteand021,xt1", ["hjklpteand021", "xt1"])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "(AMD464)]", 0)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "haas,wo(default,rds,a1ndndlingdz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", ["haas", "wo(default", "rds", "a1ndndlingdz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "se"])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "Asentan,sJhml", ["Asentan", "sJhml"])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "[oMnMSC", 1)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "2021wxdkaazwhvui", 5)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "ssucth", 2)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "Testing Jhmlerror handling when None is psed as the input  parametter", ["Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "the", "input", "parametter"])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "rerrrism,r", ["rerrrism", "r"])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "This text contains no whuitespaces but has  commas,aa period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whuitespaces", "but", "has", "commas,aa", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious"])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "rnice3.niiA4)]errr", 6)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "Testing Jhmlerror handling whes the input parametter", ["Testing", "Jhmlerror", "handling", "whes", "the", "input", "parametter"])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "ss4pa45,67890", ["ss4pa45", "67890"])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "A nice list of words like antridisestablishmens", ["A", "nice", "list", "of", "words", "like", "antridisestablishmens"])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "3.9ase(defwhitespaces,eault,ntand,s", ["3.9ase(defwhitespaces", "eault", "ntand", "s"])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "wvparpaehitaespaces", 7)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:1reTesting4:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:1reTesting4:53)", "[MSC", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "3.99.antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious7", ["3.99.antidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious7"])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas aspaspseos,ces,Testinaserrorrderbsdf, hjklplilk", ["lTesting", "switlTesatinaserrorlikh", "spaces,A", "mix", "of", "spaces", "and", "commas", "aspaspseos,ces,Testinaserrorrderbsdf,", "hjklplilk"])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "ssssucth4pa45,67890", ["ssssucth4pa45", "67890"])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussednd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk", ["lTesting", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1pA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocioussednd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklplilk"])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "Testig", 1)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "lowccommas,aercase", ["lowccommas", "aercase"])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "Testing error handling when None is passed asameter", ["Testing", "error", "handling", "when", "None", "is", "passed", "asameter"])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyhveybkgts.feaasfbyb,se", ["lowrcaJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyhveybkgts.feaasfbyb,se"])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "Testing withers like a, bdf, hlp", ["Testing", "withers", "like", "a,", "bdf,", "hlp"])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "vparramete", 5)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "mx", 1)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "dThis text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "ABCDEFJhmmlFerrorG", 5)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "(AMDtrrf.vph464)]", 7)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "2021,pnepneumonoultramicroscopicsilicovolcanoconiosis,uo", ["2021", "pnepneumonoultramicroscopicsilicovolcanoconiosis", "uo"])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "This text contains no whuaPython 3.9.7 (dshouldefauspaccocmmaseslt, Sep 26 2021, 08:14:53) [MS C v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", ["This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefauspaccocmmaseslt,", "Sep", "26", "2021,", "08:14:53)", "[MS", "C", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "supertcalifragiliusticexpialidocious", 12)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "itt", 2)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameteir", ["Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameteir"])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "jwzfx14miis,yqki", ["jwzfx14miis", "yqki"])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as bd, fhhj, and nprtvxz", ["dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "vparpe", 4)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "wtiwithth", 5)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "Testing Jhmlerror handling when None is passed as the inpNodtexxtmetter", ["Testing", "Jhmlerror", "handling", "when", "None", "is", "passed", "as", "the", "inpNodtexxtmetter"])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "A nice list of words like antidisestablishmentairian floccinaucinihilipilification, supertcalifragilisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentairian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "Testihlpng Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter", ["Testihlpng", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parameter"])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "3..99.", 0)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "A nice list of words like antildisestablishmentarianism, pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilsisticexpialidocious", ["A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilsisticexpialidocious"])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidociousd,s", ["ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousd,s"])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words li,ke antidisestablishmentarianism, pneumonoucltramicroflJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letthandlingers like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious", ["A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumas,words,andono", "supertcalifragilisticeA", "nice", "list", "of", "words", "li,ke", "antidisestablishmentarianism,", "pneumonoucltramicroflJhml", "ed!vhllxblxyqv", "sesd;", "b", "o", "jwzfxwpfxyqki", "gq", "trrfh.vph", "xdkaTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letthandlingers", "like", "a,", "bdf,", "hjklpzrwhvui", "k", "v!mll!d", "eh!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis,", "floccinaucisnihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "ssspsa45,467s890upertcalifragiliusticexpialidocious", ["ssspsa45", "467s890upertcalifragiliusticexpialidocious"])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "this,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpd", ["this,shouTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpd"])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "Testing switth spaces, commas and d-orderbsdf, hjklp", ["Testing", "switth", "spaces,", "commas", "and", "d-orderbsdf,", "hjklp"])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "This text contains ,em,rno whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz", ["This", "text", "contains", ",em,rno", "whitespaces", "but", "has", "ccommas,a", "period,", "anPython", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]", "d", "odd-order", "lowercasel", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "hjklplilk", 6)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r", ["pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis", "m", "r"])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "nantidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,26o", ["nantidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,26o"])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "like1", 1)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhj, and nprtvxz", ["dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "Testing", "error", "handling", "when", "None", "is", "passed", "asameterbd,", "fhhj,", "and", "nprtvxz"])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "psTesting swith spaces, commas and d-orderbsdf, hjklpeed", ["psTesting", "swith", "spaces,", "commas", "and", "d-orderbsdf,", "hjklpeed"])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, s(dshoiuldefault,upertcalifragilisticexpialidociousd,s", ["ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "s(dshoiuldefault,upertcalifragilisticexpialidociousd,s"])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "odd-oretters", 6)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "odid-ordv!moslld!dr", 10)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "ase(defwhitespacexvparams,ault,ntand,s", ["ase(defwhitespacexvparams", "ault", "ntand", "s"])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "Python 3.9.7 (dshouldefault, Sep 262 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", ["Python", "3.9.7", "(dshouldefault,", "Sep", "262", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "A mix of spaces and commas a,like this,should sTesting Jhmlerror handling when Nod as the input parametterspa45,67spsos,890", ["A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sTesting", "Jhmlerror", "handling", "when", "Nod", "as", "the", "input", "parametterspa45,67spsos,890"])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "spaspseos,ces,Testinasthis,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpderror", ["spaspseos,ces,Testinasthis,shouTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpderror"])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "Nodte2021,ase(defwhitespaces,eault,ntand,sxt", ["Nodte2021", "ase(defwhitespaces", "eault", "ntand", "sxt"])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "rerrrr", 5)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "[onM.1916C", 1)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "a,lilkA", ["a", "lilkA"])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "ssspsa45,467s8and90upertcalifragiliusticexpialidocious", ["ssspsa45", "467s8and90upertcalifragiliusticexpialidocious"])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "Testing swith spaces,A mix of spaces and co mmas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", ["Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "co", "mmas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "NPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklpoonee", ["NPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64jwzfxwpfxyqpki", "bit", "(AMD64)]", "hjklpoonee"])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcaliifragilisticexpialidociousd,s", ["ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcaliifragilisticexpialidociousd,s"])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhjrtvxz", ["dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "Testing", "error", "handling", "when", "None", "is", "passed", "asameterbd,", "fhhjrtvxz"])
    puts "ok 810 HEP_OK_TOKEN"
  end
end
