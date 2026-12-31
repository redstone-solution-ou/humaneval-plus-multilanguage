require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, sentence, expected)
      got = words_in_sentence(sentence)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "This is a test", "is")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "lets go for swimming", "go for")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "there is no place available here", "there is no place")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "Hi I am Hussein", "Hi am Hussein")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "go for it", "go for it")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "here", "")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "here is", "is")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "cats and dogs", "and")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "I am a developer", "am")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "elephants are huge", "are")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "the quick brown fox jumps over the lazy dog", "the quick brown fox jumps the dog")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "this code challenge is tricky", "is")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "Python programming is fun", "programming is fun")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "mathematics can be easy", "mathematics can be")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "writing clean code is important", "writing clean is")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "I love eating pizza", "pizza")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "quick sort algorithm is efficient", "quick is")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "I am a dquick sort algorithm is efficienteveloper", "am is efficienteveloper")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "mathematics can be eacsy", "mathematics can be eacsy")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "eleephants are huge", "are")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "Python programmingg is fun", "is fun")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "this code schallenge is tricky", "is")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "this code mathematics can be eacsychalleI love eating pizzangge is tricky", "mathematics can be is")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "I athe quick brown fox jumps over the lazy dogm a developer", "quick brown fox jumps the")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "Io love eaI love eating pizzaquick sort algorithm is efficientting pizza", "Io eaI is efficientting pizza")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "this acode mathematics can be eacsychalleI love eating pizzangge is tricky", "acode mathematics can be is")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "Io love eaI love eating pizort algorithm is efficientting pizza", "Io eaI is efficientting pizza")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "I athe qurown fox jumps over the lazy dogm a developer", "fox jumps the")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "quick sort algoritI love eating pizzahm is efficient", "quick pizzahm is")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "this code challenge is triycky", "is triycky")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "I am a dquick sort algorithm isp efficientevelope r", "am isp")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "eleepnhantselephanpts are huge are huge", "are are")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "I am a deper", "am deper")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "Pyththe quick brown fox jumps over the lazy dogon programming is fun", "Pyththe quick brown fox jumps the dogon programming is fun")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "this code schayllenge is tricky", "schayllenge is")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "thse quick brown fox jumps over the lazy dog", "quick brown fox jumps the dog")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "I am a dquick sort algorithm is efficientthis code challenge is triyqckyeveloper", "am is efficientthis is")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "quick soithm is efficient", "quick is")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "eleepnhantselepmathematics can be easyhanpts are huge are huge", "can be are are")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "quick sort algoritI love eaating pizzahm is efficient", "quick eaating pizzahm is")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "elephants are hugeIo love eaI love eating pizort algorithm is efficientting pizza", "are eaI is efficientting pizza")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "this code schayllI am a dquick sort algorithm is efficienteveloperenge is tricky", "am is is")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "quick sort algorithm iselephants are hugeIo love eaI love eating pizort icient", "quick iselephants are eaI")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "thse q the lazy dog", "the dog")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "I am a deveoper", "am")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "I athe qurown fox jumps over the lazy dogm a developethse q the lazy dog", "fox jumps the the dog")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "this code e is tricky", "is")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "mahthematics can be easy", "can be")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "I athe quick brown fox jumpthis code e is trickys over the lazy dogm a ddeveloper", "quick brown fox is trickys the")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "Io love eaI love eting pizort algorithm is efficientting pizza", "Io eaI eting is efficientting pizza")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "I am a deveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer", "am mathematics can be is")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "I am ad deveoper", "am ad")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "mahthematics can be e asy", "can be asy")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "Pythothis code mathematics can be eacsychalleI love eating pizzangge is trickyprogrammingg is fun", "mathematics can be is is fun")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "quick soithmc ihs efficient", "quick soithmc ihs")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "I Io love eaI love eating pizort aligorithm is effIicientting pizzaeloper", "Io eaI is pizzaeloper")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "I am a dquick sort algorithm is efficienteveloperr", "am is")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "I am a dquick sort algorithm is efficienttehis code challenge is triyqckyeveloper", "am is is")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "quick sort algoritI love eating pizzahm ist", "quick pizzahm ist")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "mahthematics can bI athe qurown fox jumps over the lazy dogm a developethse q the lazy dog asy", "can bI fox jumps the the dog asy")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "Pyththe quick brown fox jumps over the lazy dogon proeleephants are hugegramming is fun", "Pyththe quick brown fox jumps the dogon proeleephants are is fun")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "I am a develthis code schayllI am a dquick sort algorithm is efficienteveloperenge is trickyoper", "am am is is")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "quick sort algoritI love this code schallenge is trickyeating pizzahm is efficient", "quick is pizzahm is")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "writing clean code iis rimportant", "writing clean iis")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "qu ick sort algoritI love eaating pizzahm is efficzient", "qu ick eaating pizzahm is")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "qu ick sort algoritI love eaating pizzvahm is efficzient", "qu ick eaating is")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "thisI am a dquick sort algorithm is efficienteveloperchayllenge is tricky", "thisI am is is")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "quick sort algoritefficient", "quick")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "I Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloper", "Io eaI is pizzaeloper")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "eleepnhantselephanpts are hthis code e is trickyuge are huge", "are hthis is are")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "Pyththe quick brown fox jumps over the lazy dogon programmi ng is fun", "Pyththe quick brown fox jumps the dogon ng is fun")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "my", "my")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "quick soithmc ihs efficientt", "quick soithmc ihs")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "eleeeuge", "")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "Python ogramming is fun", "is fun")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "I am a deveopI Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloperer", "am deveopI Io eaI is pizzaeloperer")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "mahthematics can bI athe qurown fox jumps over the lazy dogm a developeog asy", "can bI fox jumps the asy")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "Io love eaI love eatingr pizort palgorithm is efficientting pizza", "Io eaI eatingr is efficientting pizza")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "PythothisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyng is fun", "am is is is fun")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "Pyththe quick brown fox jumps over the lazy dogonleephants are hugegramming ins fun", "Pyththe quick brown fox jumps the are ins fun")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "this code schayllI am a dqk sort algorithm is efficienteveloperenge is tricky", "am dqk is is")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "quick sort algoritI love eating phm is efficient", "quick phm is")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "Pyththe quick brown fox jumps over the lazy dogonleephants I am a developerare hugegramming ins fun", "Pyththe quick brown fox jumps the am ins fun")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "mahthematics can be easty", "can be easty")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "qu ick sort algoritI love eaating pizzvahm is efficzeient", "qu ick eaating is efficzeient")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "I am a dedveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer", "am dedveopthis mathematics can be is")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "eleepnhantsethis code challenge is triyckyhuge are huge", "is triyckyhuge are")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "mathematI love eating pizzaics can be eacsy", "can be eacsy")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "thse quick brown fox jumps oover the lazy dog", "quick brown fox jumps oover the dog")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "writing tclean code is importamathematI love eating pizzaics can be eacsynt", "writing is can be eacsynt")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "quick soithmc ihs efI am a developerficient", "quick soithmc ihs efI am")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "I am a depethisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyr", "am am is is trickyr")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "quick sI am ad deveopercient", "quick sI am ad deveopercient")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "cquick sort algorithm is efficient", "is")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "quick soitc ihs uefficient", "quick soitc ihs")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "quick sort alsgoritI love this code sct", "quick sct")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "I enge is trickyr", "is trickyr")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "I am ad deveo per", "am ad deveo per")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "quick sort algorithm is efficI am a dquick sort algorithm isp efficientevelope rient", "quick is am isp rient")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "thse quick brown fox jumps oover the ladog", "quick brown fox jumps oover the ladog")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "quick soithmc ihs effkicientt", "quick soithmc ihs effkicientt")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "mat hematics can be eacsy", "mat can be eacsy")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "tPython programming is fun", "tPython programming is fun")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "I Io love eaI love eating pizort taligorithm is efpfIicientting pizzaeloper", "Io eaI taligorithm is pizzaeloper")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "I", "")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "Io love eaI love eatingr pizort palgor ithm is efficientting pizza", "Io eaI eatingr is efficientting pizza")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "tPython programm ing is fun", "tPython ing is fun")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "science some has branches of", "science has of")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "one two three four five six seven eight nine", "one two three six seven eight")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "abcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyz", "abc defghijklmnopqrstuvwxyz")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "aa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "this is a test for prime numbers in words within a sentence", "is for prime numbers in words")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "The quick brown fox jumps over the lazy dog", "The quick brown fox jumps the dog")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "The cat in the hat sat on the mat", "The cat in the hat sat on the mat")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "Peter Piper picked a peck of pickled peppers", "Peter Piper of pickled peppers")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "An apple a day keeps the doctor away", "An apple day keeps the")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "The cat in tofhe ahat sat on the mat", "The cat in tofhe sat on the mat")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "doctor", "")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "test", "")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "picaaaaaad", "")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "eight", "eight")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaa")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "abcdefghijklmnopqrstuvwxyz", "")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "doctaaaaor", "")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "Peter Piper picked a peck of pipers", "Peter Piper of")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "The quicdoctorown fox jumps over the lazy dog", "The quicdoctorown fox jumps the dog")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "abcpipers", "")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "six", "six")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "aabcaaaaa", "")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "zudeUmy", "zudeUmy")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "fox", "fox")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "clwFZYzs", "")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "aaaaaa", "")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "pcicaaaaaad", "pcicaaaaaad")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "Peter Piper psomeicked a peck of pickled peppers", "Peter Piper of pickled peppers")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "The cat in tofhe ahat asat on thte mat", "The cat in tofhe on mat")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "P eter Piper picked a peck of pickled peppers", "Piper of pickled peppers")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "clwZFZYzs", "")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "aabcaaaaaa", "")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "tesst", "tesst")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "ELBDOeWCp", "")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "fodoctorx", "")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "eighpeck", "")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "dooctaaaaor", "dooctaaaaor")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "Peter Piper picked a peck of picklled peppers", "Peter Piper of peppers")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "wFZYzs", "")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "The cat in tofhe aha t asat on thte mat", "The cat in tofhe aha on mat")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "aa aaaa aaaaaa aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "wFZYs", "wFZYs")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "doctaaaaorfoforr", "")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "brown", "brown")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "doctaaaaorfoftorr", "doctaaaaorfoftorr")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "ffox", "")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "nine", "")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "Pk of pickled peppers", "Pk of pickled peppers")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "a", "")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "seven", "seven")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "psomeicked", "")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "aa aaa aaaaaaaa aaaaaaa", "aa aaa aaaaaaa")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "this is a test for prime numbers in words wit hin a sentence", "is for prime numbers in words wit hin")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "doctthreefooftorr", "doctthreefooftorr")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "abcyz", "abcyz")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "browrn", "")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "Peter Piper pipcked a peck of pickled peppers", "Peter Piper pipcked of pickled peppers")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "picked", "")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "tofhe", "tofhe")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "wit", "wit")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "aaa aaa aaaaaaaa aaaaaaa", "aaa aaa aaaaaaa")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "aaaaaaa", "aaaaaaa")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "aabcnsatumbersaaaaa", "aabcnsatumbersaaaaa")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "twnumboneers", "")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "doctthrePeter Piper picked a peck of picklled peppersefooftorr", "doctthrePeter Piper of")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "hat", "hat")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "sciencedoctaaaaor", "sciencedoctaaaaor")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "tbwnumboneers", "tbwnumboneers")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "aa", "aa")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa aaa")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "three", "three")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "lazy", "")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "docctor", "docctor")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "lazynumbers", "lazynumbers")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "jumps", "jumps")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "siis", "")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "The quicdoctorown fox jumps over thed lazy dog", "The quicdoctorown fox jumps dog")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "aha", "aha")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor", "")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "pipcked", "pipcked")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "peppersefoofrtorr", "peppersefoofrtorr")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "aaaaa", "aaaaa")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "The cat in tofhe ahat sat onaabcnsatumbersaaaaa the mat", "The cat in tofhe sat the mat")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "P", "")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "Peter Piper pickepd a peck of picklled peppers", "Peter Piper pickepd of peppers")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "browrnsix", "")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "pickedwit", "")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "science sofhas branches oaf", "science oaf")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "aaaaaaaaaaaaaaaaaaaa", "")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "aahin", "aahin")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "one", "one")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "aaaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "awordsbc", "")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "browrisnsix", "browrisnsix")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "science sofhas branches otwoaf", "science")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor", "aaatbwnumboneersa")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "Peter Piper psomeicked a peck of piP eter Piper picked a peck of pickled peppersckled peppers", "Peter Piper of piP Piper of pickled peppers")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "abcppipeThears", "")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "defghijklmnopqrstuvwxyzbrowrn", "defghijklmnopqrstuvwxyzbrowrn")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "ahat", "")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "fffopipersx", "fffopipersx")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "asatdooctaaaaor", "")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "cat", "cat")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "thed", "")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "abc", "abc")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "si", "si")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "ssi", "ssi")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "piP", "piP")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "doctaaaaoraahin", "")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "has", "has")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "Piper", "Piper")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "psoed", "psoed")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "jmumps", "")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "caaaaaaaaaaaaaasixaaaaaaactor", "caaaaaaaaaaaaaasixaaaaaaactor")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "aaaathteaaaaaaaaa", "aaaathteaaaaaaaaa")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "aa aaa aaaaaaaa aaaaabrowrnaa", "aa aaa aaaaabrowrnaa")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "aa aaaa aaaaaa aaaapiPaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaaapiPaaaa")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "doctaaaaorrfoforor", "")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "s", "")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "fffox", "fffox")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "oaf", "oaf")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactoar", "")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "The quicdoctorown fox jumps over thed layzy dog", "The quicdoctorown fox jumps layzy dog")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "browrnjumps", "browrnjumps")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "eter", "")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "aaaAnaaaaaaaaaaaaaaaaactor", "")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "iss", "iss")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "aaaaaaa")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "bropickledn", "bropickledn")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "PP", "PP")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "oabcpipersttwoaf", "")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "prime", "prime")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "aa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "doctthrek of picklled peppersefooftorr", "of")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "docttThehrek", "")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "over", "")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "ipicked", "ipicked")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "brosiispickledn", "")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "ccat", "")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "quick", "quick")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "Peter Piper psomeicked a epeck of piP eter Piper picked a peck of pickleld peppersckled peppers", "Peter Piper epeck of piP Piper of peppers")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "fodoccto", "")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "abcy", "")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "pThe cat in the hat sat on the matrime", "cat in the hat sat on the matrime")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "aassibcnsatumbersaaaaa", "")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "uicdoctorown fox jumps over the lazy dog", "fox jumps the dog")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaapicklledaaa", "aa aaa")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "pickedquick", "pickedquick")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "aahina", "")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "abcppiapeTheaars", "")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "pickeddquick", "")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "aahinP eter Piper picked a peck of pickled peppersa", "Piper of pickled")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "wiit", "")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "doctthreefoolazynumbersftorr", "")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "ahhat", "ahhat")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "brosiispsickledn", "")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "sentence", "")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "P eter Piperkeepsrs", "")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "pidckedwit", "")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "doctoaaaaorfoforr", "doctoaaaaorfoforr")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "atwohhat", "")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "aahinP etpTheer Piper picked a peck of pickled peppersas", "Piper of pickled")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "haas", "")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "on", "on")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "aaa aaa aaaaaaaa aaaaabrowrnaaaaaaaaaaaaaasixaaaaaaactora", "aaa aaa")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "scxdLYL", "scxdLYL")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "aahinP", "")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "aaaaabrowrnaa", "aaaaabrowrnaa")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "The cat min tofhe aha t asat on thte mat", "The cat min tofhe aha on mat")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "witscience sofhas branchess oawf", "")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "wsFZYzs", "wsFZYzs")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "quuick", "")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "aaaapiPaaaa", "aaaapiPaaaa")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "abcyaabcaaaaaaz", "")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "The quicdoctorown fox jumps over the ldog", "The quicdoctorown fox jumps the")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "aaa aaa aaaaaaasixaaaaaaactora", "aaa aaa")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "aaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaapiPaaaa", "aaa")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "aaaaaaaaaaaaaaaaaaaactoar", "")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "forx", "")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "one two three four five six seven eight peppersnine", "one two three six seven eight peppersnine")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "defghiabcpipersjklmnopqrstuvwxyzbrowrn", "")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "eeter", "eeter")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "aathedaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "aaaaaaaaaaapipersaaaaaaaaactoar", "aaaaaaaaaaapipersaaaaaaaaactoar")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "doaa aaaa aaaaaa aaaaaaaa aaaaar", "")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "one two three four five siThe quicdoctorown fox jumps over thed lazy dogx seven eight peppersnine", "one two three siThe quicdoctorown fox jumps seven eight peppersnine")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "fffokeepsx", "")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaeWCp", "aaa")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "t", "")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "fffopiprersx", "")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "defghijklmnopqrstu", "")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "eiPeter Piper picked a peck of picklled peppersghpeck", "eiPeter Piper of peppersghpeck")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "quicdoctorown", "quicdoctorown")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "acaaaaaaaaaaaaaasixaaaaaaactora", "acaaaaaaaaaaaaaasixaaaaaaactora")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "abcppiapeaTheaars", "abcppiapeaTheaars")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter", "ewitscienaa aaappleaaaaaaaaaa")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "aaaaaaaaaaaaaaabrowrnaaaactor", "aaaaaaaaaaaaaaabrowrnaaaactor")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "Peter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppers", "Peter Piper apple day keeps the awayepd of peppers")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "bropickpleldn", "bropickpleldn")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "pickediwit", "")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "defghijkaaaalmnopqrstu", "")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaatwnumboneersaaaaasixaaaaaaactor", "aaatbwnumboneersa")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "quicka", "")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "aawfoura", "")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "qpThek", "")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "doctthrePeter Piper picked a peck of pickllfed peppersefooftorr", "doctthrePeter Piper of")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "aaaaaaaaaaaaaaaaaaaaaceeter", "")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "pctwoicaaaaaad", "")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "ffaaaaaaox", "")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "spiP", "")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "aaaapiThe cat in tofhe aha t asat on thte matPaaaa", "cat in tofhe aha on")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "dtoctaaaaorrfoforor", "dtoctaaaaorrfoforor")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "aaaaaaaaaaaaaaaaapicklledaaa", "")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "ipipcked", "")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "ly", "ly")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "The quick broELBDOeWCp", "The quick")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "Yzs", "Yzs")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "apple", "apple")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "aahihhna", "")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "aa aaaa aaaaaaaa aaaaaaa", "aa aaaaaaa")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "Tat on tmat", "Tat on")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "aa aaa aaaaaabrowrnsixa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa", "aa aaa aaaaaaaaaaaaa")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceeter", "ewitscienaa aaappleaaaaaaaaaa")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "aaa aaaa aaaaaa aaaaaaaa aaaaahatapiPaaaa", "aaa")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "quicdoctn", "")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "aahinP etpTheer Pipaer picked a peck of picklersas", "of")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "asatdooctor", "asatdooctor")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "fthteffokeepsx", "")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "twnumboeers", "twnumboeers")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "ipickeed", "")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa", "aa")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "aaa aapeppersefooftorra aaaaaaasixaaaaaaactora", "aaa aapeppersefooftorra")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "ahhateight", "")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "brosiispicklledn", "")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "aa aaa aaaaaaaa aaaaa aa", "aa aaa aaaaa aa")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "ss", "ss")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "docotthrek of picklled peppersefooftorr", "of")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "aabcyaabcaaaaaaz", "")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "The quicdoct fox jumps over the lazy dsog", "The fox jumps the")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "ffaaaaahatapiPaaaaaaaaaaox", "")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "quicdoct", "")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "peck", "")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "docotthrek", "")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "aahinP eter Piper picked a peck of pickled peppersaeighpeck", "Piper of pickled")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "one two three four five six seforxven eight nine", "one two three six eight")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "bropickplpidckedwiteldn", "bropickplpidckedwiteldn")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "tbwnumboneoers", "")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "aahinP eter Piper piceppersa", "Piper")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "sss", "sss")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "etetpTheerest", "etetpTheerest")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "aaatbwnumboneersadoctor", "aaatbwnumboneersadoctor")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceePeterter", "ewitscienaa aaappleaaaaaaaaaa")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "quickaaahinP", "")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "aaa aaa aaaaaaaa aixaaaaaaactora", "aaa aaa")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "aworddsbc", "")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "eTtetpTheerest", "")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "wordswsFZYdoctaaaaorrfofororzsaa aaaa aaaaaaaa aaaaaaa", "aaaaaaa")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "matrime", "matrime")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "faa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaathteffokeepsx", "faa")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "abcppipeTheminars", "abcppipeTheminars")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "atwohsomehat", "")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "wordds", "")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "matsix", "")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "lzazy", "lzazy")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "caaaaaaaaaaaaaasixaor", "")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "quuuick", "quuuick")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "abcdefghaahinP eter Piper piceppersawxyz", "Piper")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "hhin", "")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "apbcppieminars", "")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "aa aaa a", "aa aaa")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "ipipckedapbcppieminars", "")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "aaa aaa aaaaaaa a aaaaaaa", "aaa aaa aaaaaaa aaaaaaa")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "broELBDOeWCp", "")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "ququicdoctorownn", "")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "faa", "faa")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "aaaaaaaaaaaaaaaaaaaaaeWCp", "")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "scxdLYtwnumboeers", "scxdLYtwnumboeers")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "fffopipersxeeter", "")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "aThe ciat in tofhe aha t asat on thte mattwohhat", "in tofhe aha on")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "pekck", "pekck")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "doctthrek of picklrled peppersefooftorr", "of")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "Anlazynumbers", "Anlazynumbers")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "aabcyaabcaaaaaazjumps", "")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "doctthrek of picklled peppersefooftorrccat", "of")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "aathis is a test for prime numbers in words within a sentencebcaaaa", "is for prime numbers in words")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaa aaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "aabcaaa", "aabcaaa")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "The ocat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "spiwiit", "spiwiit")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "peppersghpecrk", "")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "oone", "")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "witscience sofhas branchessc oawf", "")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "lazynumbrs", "")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "abcdefghaahinP eter Pir piceppersawxyz", "Pir")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "iPiper", "")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactorhers", "")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaacator", "aaatbwnumboneersa")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "aaatbwnumboneersa", "aaatbwnumboneersa")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "browbn", "")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "hin", "hin")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "abcdefghijklmnopqrstuvwxabcppipeThearsyz", "")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "dooctaaaaorbrowrnjumps", "")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "aaa aaa aaaaaaa aa aaaaaaa", "aaa aaa aaaaaaa aa aaaaaaa")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "aaaAnaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "dooctaaaor", "")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "sefofrxven", "")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "The onaabcnsatumbersaaaaaocat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "The cat in tofhe ahat saat onaabcnsatumbersaaaaa the mat", "The cat in tofhe the mat")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "doctoaapsoedaaorfoforr", "")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "Peter Piper pk of pipers", "Peter Piper pk of")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "quicdoctorownaaa aaa aaaaaaaa aaaaaaa", "aaa aaaaaaa")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "az", "az")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "ELquickaaahinPBDOeWCp", "")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "one two three four five sieven eight peppersnine", "one two three eight peppersnine")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "The quicdoct brosiispsickledn jumps over the lazy dsog", "The jumps the")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "pickeduquick", "")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "bfffopipersxeeterrown", "")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "science sofhas branches oaffodoctorx", "science")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "zudeU", "zudeU")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "ff", "ff")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "picklled", "")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "picdoctaaaaorked", "")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers", "")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "sstofhe", "sstofhe")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "bropipekckckpleldn", "")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaainaaaaaaaaaaaaaaa", "aa")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "sciencedoctaaaeaor", "")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "Peter Piper pickAn apple a day keeps the doctor awayepd a peck of paicklled peppers", "Peter Piper apple day keeps the awayepd of peppers")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "fodoceiPeter Piper picked a peck of picklled peppersghpeckcto", "Piper of")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "aahidooctaaaaorbrowrnjumpsna", "")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "aa aaa", "aa aaa")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "Pk", "Pk")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "peppersghpeck", "peppersghpeck")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "cccat", "cccat")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "iPithe quick brown fox jumps over the lazy dogper", "quick brown fox jumps the")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "Paabcnsatumbersaaaaak", "")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "aaaaaascience sofhas branches otwoaf", "aaaaaascience")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "tthed", "tthed")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "aaaAnaaaaaaaaaaaaaaaaaaactor", "")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "docttaaa aaa aaaaaaa a aaaaaaahrek of picklled peppersefooftorrccat", "aaa aaaaaaa aaaaaaahrek of")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "lazyndooctaaaaorumbers", "")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "aaaaaaaaaaaaa", "aaaaaaaaaaaaa")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "aahidooctetpTheeraaaaorbrowrnjfodoceiPeter Piper picked a peck of picklled peppersghpeckctoumpsna", "Piper of")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "aaaaaaaa", "")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "seveen", "")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "tbwnumrs", "")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "pipP", "")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "ascience some has branches ofaaapiPaaaa", "has")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "docttaaa", "")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "doctthrePetooftorr", "")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "doctaaaaaor", "doctaaaaaor")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "jmjps", "jmjps")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "The cat in tofhe ahat saat onaabcnsatumberaaaaa the mat", "The cat in tofhe the mat")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "science some has branchesone two three four five six seven eight peppersnine of", "science has branchesone two three six seven eight peppersnine of")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "pepperseffoofrtorr", "")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "picaaaad", "")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "docotthrek of picklled peppersefThe quicdoctorown fox jumps over the ldogorr", "of quicdoctorown fox jumps the ldogorr")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "the quick brown forx jumps over the lazy dog", "the quick brown jumps the dog")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "peppersckled", "")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "dooctor", "dooctor")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "peppersas", "")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "aaaaaaaaaaaaaaaaaaaeaaceeter", "")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "peppersckleed", "peppersckleed")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "within", "")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "witscience sofhas branchess owawf", "owawf")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "oaaf", "")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "fffokeepshinx", "fffokeepshinx")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "ahthat", "")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "aaaaaaaaaaaaasixaaaaaaactor", "")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "abcdefghijklmnopqrsqtuvwxyz abc defghijklmnopqrstuvwxyz", "abc defghijklmnopqrstuvwxyz")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "pekkck", "")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "awordsbcawf", "awordsbcawf")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "apickeduquickaaAnaaaaaaaaaaaaaaaaactor", "")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "PkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat", "PkPeter Piper apple day keeps the awayepd of peppersmattwohhat")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "pepperseffoofrtoorr", "pepperseffoofrtoorr")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "aaa aaaa aapaicklleda aaaaaaaa aaaaahatapiPaaaa", "aaa")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "quicdone two three four five six seforxven eight nineoctn", "two three six eight")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "doaa aaaa aaaaaaa aaaaaaaa aaaaabcaaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "aaaaaaa aaaaabcaaaaaaaaaaaa")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "twnusioeers", "twnusioeers")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaAnaaaaaaaator", "aaaaaaa aaaaa")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "The q brown fox jumps over the lazy dog", "The brown fox jumps the dog")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "Peter Piper pipcked a peck of pickled ppeppersghpecrkeppers", "Peter Piper pipcked of pickled")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "ayz", "ayz")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "aaa", "aaa")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "doumbersftorr", "doumbersftorr")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "defghijkaaaalmnabcdefghaahinP eter Piper piceppersawxyzpqrstu", "defghijkaaaalmnabcdefghaahinP Piper")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "fodtoctaaaaorrfofoaa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaarorx", "")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "tofhhe", "")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "abcppiaepeaTheaars", "")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "jmjpps", "")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "laozyndooctaaaaorumbers", "laozyndooctaaaaorumbers")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "aa aaa aaaaaaseforxven aa aaaaaaa", "aa aaa aa aaaaaaa")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "ELOeWCp", "ELOeWCp")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "the quick breown forx jumps over the lazy dog", "the quick jumps the dog")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "aa aaa aaaaaaaa aaaaabrdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaawrnaa", "aa aaa aaaaabrdoaa")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "science seome has branches of", "science seome has of")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaa aaa")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "pickeduquickaaAnaaaaaaaaaator", "pickeduquickaaAnaaaaaaaaaator")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "science sofhas bran ches otwoaf", "science")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "twnipipckedumboneers", "")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "piiP", "")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "aasciencedoctaaaeaoraaaaaaaaaaa", "aasciencedoctaaaeaoraaaaaaaaaaa")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "jmjpp", "jmjpp")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "one two three four five six seven eight nineasatdooctaaaaor", "one two three six seven eight nineasatdooctaaaaor")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "brownn", "")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "quicdoneaaaAnaaaaaaaaaaaawrnaa", "")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "aaaaaaaaaaaaaaaaaaaaaaceeter", "")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "PaaaAnaaaaaaaatoriper", "")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "YYzs", "")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "Pk of pickledaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa peppaers", "Pk of aaa")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "defghiabcpipersjklmnopqrstuwn", "defghiabcpipersjklmnopqrstuwn")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "ipipckpeppersghpeckctoumpsnaminars", "")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "docrek", "")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "ahaewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter", "aaappleaaaaaaaaaa")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "brownnn", "brownnn")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "aawfooura", "")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "otwoaf", "")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "oceiPeter", "")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "doctoaaaaorfdoctthrePetooftorroforr", "")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "woaaaaaaaaaaaaaaaaaaaardds", "")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "Pet", "Pet")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "quicdoctorownaaa aaa aaaaaaaaa aaaaaaa", "aaa aaaaaaa")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "caaaaaaaaaaaaaaaaaaaaaaceeteraaaaaaaaaaaaaasixaaaaaaaactor", "")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "matrimecat", "")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "ssentennce", "")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "mkZrwvKDr", "")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "ayabcy", "")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "Peter Piper psomeicked a ppicklrledeck of pickled peppers", "Peter Piper ppicklrledeck of pickled peppers")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "twnumboaaaaabrdoaaneers", "twnumboaaaaabrdoaaneers")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "one two threne four five sieven eight peppersnine", "one two eight peppersnine")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "Yzzfodoccotos", "Yzzfodoccotos")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabrowrnaa", "aaa aaa")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "aahinP etpTheer Pipaer pickedeighpecka peck of picklersas", "of")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "q", "")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "The ceat in tofhe ahat sat on the mat", "The in tofhe sat on the mat")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "The quicdoct fox jumps over the", "The fox jumps the")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaapeppersckleedaaaaaaaaaaaaaactor", "aaaaaaa")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "aaaapiatwohsomehatThe cadoctaaaaaort in tofhe aha t asat on thte matPaaaa", "in tofhe aha on")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "pieckleld", "")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "defghijklmnopqrstruvwxyz", "")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "aa aaa aaaaaaseforxven aav aaaaaaa", "aa aaa aav aaaaaaa")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "jjmummmps", "")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "fodoctorox", "")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "pThe cat in the hat saYzst on the matrime", "cat in the hat on the matrime")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "clwZFZYz", "")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "ZGmkXBsVH", "")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "defghijkaaaalmnabcdefghaahinP", "defghijkaaaalmnabcdefghaahinP")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "The cat in tofhe ahat sat at", "The cat in tofhe sat at")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaeWCp", "aaa")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "ofaaapiPaaaa", "")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "onn", "onn")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "e", "")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "doctaaaaorlly", "doctaaaaorlly")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "aabc", "")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "aaaaabrdoaa", "aaaaabrdoaa")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "quicdoc aaaaaaaaa aaaaaaa", "quicdoc aaaaaaa")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "aa aahina aaaaaaaa aaaaaaaaaaaa aaaainaaaaaaaaaaaaaaa", "aa")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "ipipckpepperckctoumpsnaminars", "ipipckpepperckctoumpsnaminars")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "fodabcppiaepeaTheaarsoccto", "")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "pepck", "pepck")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "twnusioeeighters", "")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "aav", "aav")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "aaaaaaaaaaaaaaaaaaaatorhers", "")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "piecklpeld", "")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "The quiaaa aaa aaaaaaa a aaaaaaacdoctorown fox jumps over the lazy dog", "The aaa aaaaaaa aaaaaaacdoctorown fox jumps the dog")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "breown", "")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "doaa aaaa aaaaaa aaaahhateightaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor", "")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "aa aaa aThe cat in tofhe ahat sat ataaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa", "aa aaa cat in tofhe sat")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "olazynumbersn", "olazynumbersn")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "doctthr picked a peck of picklled peppersefooftorr", "doctthr of")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "docttaaa aaa aaaaaaa a aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of picklled peppersefooftorrccat", "aaa aaaaaaa aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers", "aaaaaaaaaaaaa")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "this is a test for prime numbers in words wit hhin a sentence", "is for prime numbers in words wit")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "pk", "pk")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "dogper", "")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "quicdoctorownaaa aaa aaaffoxaaaaaa aaaaaaa", "aaa aaaffoxaaaaaa aaaaaaa")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "ofaaaaaaaaaaaaaaaaaaaaaaaaaapiPaaaapiPaaaa", "")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "aaatbwnuoneersa", "")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "aaAnaaaaa", "")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "The q brown fox jumps over trhe lazy dog", "The brown fox jumps dog")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "qpThekk", "qpThekk")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "fodaapaicklledarox", "")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "lyazy", "lyazy")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "pThe cat in the hat sat on the maetrime", "cat in the hat sat on the")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "prbreownime", "prbreownime")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaaaator", "aaaaaaa aaaaa")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "mecat", "mecat")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "science some has branchesone two three four five six seven eightn peppersnine of", "science has branchesone two three six seven peppersnine of")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "Peter Piper picked aa aaa aaaaaaaa aaaaa aaa peck of pickled peppers", "Peter Piper aa aaa aaaaa aaa of pickled peppers")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "defghijkxlmnopqaaaarstruvwxyz", "defghijkxlmnopqaaaarstruvwxyz")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "piawordsbciwit", "")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "doctaaaaoorrfoforor", "doctaaaaoorrfoforor")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "pseppersghpecrkree", "")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "sieven", "")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "aaaAnaaaaaaaaahinaaaaaaaaactor", "")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "aasciencedocteaaaeaoraaaaaaaaaaa", "")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "twnumaaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aars", "")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "tpipP", "tpipP")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "dooctaaaaorbrowrcnjumps", "dooctaaaaorbrowrcnjumps")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "dooctaaaaorbrwornjuwmps", "dooctaaaaorbrwornjuwmps")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "aaaaaascience", "aaaaaascience")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "aa aaaPkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat", "aa Piper apple day keeps the awayepd of peppersmattwohhat")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "witscience sofhas braninchess owawf", "braninchess owawf")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "dehrek", "")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "doctthrePetowitscience sofhas braoftorr", "")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "x y z", "")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "numbers", "numbers")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "quicninek", "")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "the quick brown fox jumps over the lazy twodog", "the quick brown fox jumps the")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "this is a test for prime numbers foxin words within a sentence", "is for prime numbers foxin words")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "quicniinek", "")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "two", "two")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "aone two three fou r five six seven eight nine", "two three fou six seven eight")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "scPeterience some has branches of", "has of")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "this is a test for prime numbers in wodaynce", "is for prime numbers in")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "twPetero", "")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "numbeonrs", "")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "wWFWJpaA", "")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "science some has brsentencehes of", "science has brsentencehes of")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "pceck", "pceck")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "tesnumbeonrs", "")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "some", "")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "aonePiper two three fou r five six seven eight nine", "two three fou six seven eight")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "twPro", "twPro")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "aonepple", "")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "aaaaaaaaaaaa", "")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "The quick brown fox jumps over the lazy dogscPeterience some has branches of", "The quick brown fox jumps the has of")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "twProo", "")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "wWFWJaa", "wWFWJaa")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "f", "")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "quik", "")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "the quick bazy dog", "the quick dog")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "nusmbers", "")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "o", "")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "fThe cat in the hat sat on the mat", "cat in the hat sat on the mat")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "quaoneppleek", "")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "priime", "")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "quicniscience some has inbrsentencehes ofinek", "quicniscience has")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "aaaaaaaaaaaakeepsaaaaaaaapaAf", "aaaaaaaaaaaakeepsaaaaaaaapaAf")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "this", "")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaapaA", "wWFWJaa aaaaaaa aaaaaaapsaaaaaonePiperaaaapaA")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "peppers", "peppers")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "tesAnnumbeonrs", "")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "apbcopqrstuvwxyz", "")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "words", "words")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "science some has brsentenncehes of", "science has of")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "in", "in")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "aaaaaaaaaaaakeepsatwPeteroapaA", "")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "branches", "")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "wordcats", "")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "The q uick brown fox jumps brsentencehesterience some has branches of", "The brown fox jumps has of")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "aaaaaaaaaaaaaa", "")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "afThe cat in the hat sat on the mataa", "afThe cat in the hat sat on the mataa")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "bazy", "")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "r", "")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "n", "")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "ThAn apple a day keeps the doctor awaye cat in the hat sat on the mat", "apple day keeps the awaye cat in the hat sat on the mat")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "Peter", "Peter")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "wordcthe quick brown fox jumps over the lazy twodogats", "quick brown fox jumps the")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "Ther quick brown fox jumps over the lazy dog", "quick brown fox jumps the dog")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "science threesome has brsentencehes of", "science has brsentencehes of")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "this is for prime numbers in wodaynce", "is for prime numbers in")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "science threesome has bcrsentencehes of", "science has of")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "this is a tesninet for prime numbers in words within a sentence", "is for prime numbers in words")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "aa aaaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa", "aa aaaaa")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "science threeshas brsentencehes of", "science brsentencehes of")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "afThe Ther quick brown fox jumps over the lazy dogt on the mataa", "afThe quick brown fox jumps the on the mataa")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "thhree", "")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "this is for prime numbers ian wodaynce", "is for prime numbers ian")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "quicnibazynek", "quicnibazynek")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "mataa", "mataa")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "twPettero", "")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "aonepplee", "")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "eZnNBxOH", "")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "quicniscie some has inbrsentencehes ofinek", "has")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "quicniscwodaynceience some has inbrsentencehes ofinek", "has")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "ofinek", "")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "overpceck", "")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "nusmbscience some has brsentencehes ofers", "has brsentencehes ofers")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "ofers", "ofers")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "this is a test for prime numbers in woodaynce", "is for prime numbers in")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "wtwo", "")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "nusmbscience", "")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "aaaatwodogaa", "")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "science threesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of", "science threesquicniscience has has of")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "aone", "")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "FwWFWJpaA", "")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentence", "thisscience has of is numbers in words")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "this is a atest for prime numbers in woodaynce", "is atest for prime numbers in")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "Ther quick brown fox jumps over the lazy do g", "quick brown fox jumps the do")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "scPeterience some hacs branches of", "of")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "priisiimofineke", "")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "rtwPetero", "")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "Peter Pkled peppers", "Peter Pkled peppers")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "quipriisiimofinekek", "quipriisiimofinekek")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "ni", "ni")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "defghijklmnopqrstuvwxyz", "defghijklmnopqrstuvwxyz")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "the quk brown fox jumps over the lazy dog", "the quk brown fox jumps the dog")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "peppeers", "")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentenceaoe", "thisscience has of is numbers in words sentenceaoe")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "priisiimofinTheke", "priisiimofinTheke")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "twodogats", "")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "threeshas", "")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "eZnNBxOHAn", "")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "threesome", "")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "keeps", "keeps")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "quicniscwodaynceience", "")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "this is for prime numbers ian wodaynce o", "is for prime numbers ian")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "niaonepplee", "niaonepplee")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "The", "The")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "ofinekome", "")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "Peeter", "")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "oveAn apple a day keeps the doctor awayr", "oveAn apple day keeps the awayr")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "ninee", "ninee")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaawtwopaA", "wWFWJaa aaaaaaa")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "lpZlaIbZZ", "")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "pickled", "pickled")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "uick", "")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "eZnNBxOHH", "")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "wordscience some has brseentenncehes ofs", "wordscience has ofs")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce", "is for prime numbers in")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "this is a test for prime numbers in twodogatswords within a sentence", "is for prime numbers in")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "this is a test for prime numbers in inwordsentence", "is for prime numbers in")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "ThAn apple a day kweeps the doctor awaye cat in the hat sat on the mat", "apple day the awaye cat in the hat sat on the mat")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "quicnibaczynek", "")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "ofoveAn apple a day keeps the doctor awayrek", "ofoveAn apple day keeps the awayrek")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "ateest", "")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "tuickesome", "")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "An", "An")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "An apple abcdefghijklmnopqrstuvwxyza day keeps thdoctor away", "An apple day keeps")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "uithis is for prime numbersofers ian wodayncek", "is for prime ian")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "eZnNaonepple", "")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "apbcpoxyz", "")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "rtwPro", "")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "sentenceaoe", "sentenceaoe")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "wodayncek", "")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "peppeatesters", "peppeatesters")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "aaaaaaaaaaaakeepsaaaaaaaaapaAf", "")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "ThAn", "")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "kekeps", "")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "word", "")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "aaaaaaaaaaaakeepsaaaaaaaapaA", "")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "science", "science")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA", "wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "kweeps", "")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "bcrsentencehes", "")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "nTThAn", "")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "niaonepplquicniscwoodaynceienceee", "")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "bcrsentebrseentenncehesnceheafThes", "")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "thhreescience some has branches of", "thhreescience has of")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "ThAn apple a day kweeps the doctor awaye cat in the ehat sat on the mat", "apple day the awaye cat in the sat on the mat")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "scPeterienscience some has branches ofce", "scPeterienscience has")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "owodayabcdefghijklmnopqrstuvwxyz", "")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "quicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinek", "hasthis is for prirs in")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "threesha", "")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "ovrlazy", "ovrlazy")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "quicniscience some has inbrsentencehesek", "quicniscience has inbrsentencehesek")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "branchers", "")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "ovekweeps awayr", "awayr")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "wordrs", "")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "tesnumbeonrrs", "tesnumbeonrrs")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "tukickesome", "tukickesome")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "The quick brown fox jumps over the lazyo dog", "The quick brown fox jumps the lazyo dog")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "inwordsentence", "")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "numbersofers", "")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "nusmbscience some has brsentwProtencehess ofers", "has brsentwProtencehess ofers")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "doctorover", "")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "sat", "sat")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "aaaaapeppeatestersaaaaaaaakeepsatwPeteroapaquipriisiimofinekekA", "")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "quicniscienthe quick brown fox jumps over the lazy dogce some has inbrsentencehesek", "quick brown fox jumps the dogce has inbrsentencehesek")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "the quicik bazy dog", "the dog")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "quicniscienthe quick brown fox jutmps over the lazy doegce some has inbrsentencehesek", "quick brown fox the has inbrsentencehesek")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "abcdefghijklmnopqrstuvwxyza", "")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "ofce", "")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "bnusmbers", "")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "zYwjhBCYS", "")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "dog", "dog")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "oveorpceck", "")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "woodaynce", "")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "bazyover", "")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "pkweeps", "pkweeps")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abdefghijklmnopqrstuvwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "quicniscience", "quicniscience")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "oveAn apple a day keeplpZlaIbZZs the doctor awayr", "oveAn apple day the awayr")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "aaaaaaaaaaaakeepsatwPaeteroapaA", "aaaaaaaaaaaakeepsatwPaeteroapaA")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "ttukickesomeowodog", "")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "Ther quick brown fox jumps over the lazydog", "quick brown fox jumps the lazydog")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "qnuicniscience", "")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "the quick bazdy dog", "the quick bazdy dog")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "aonePiper", "")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "thia tesnappleime numbers in words within a sentenceaoe", "numbers in words sentenceaoe")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "niaonepplquicniscwoodaynceiencawayreee", "")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "oveAn", "oveAn")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "eZnNaonepplThe quick brown fox jumps over the lazy dogscPeterience some has branches ofe", "quick brown fox jumps the has ofe")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "scPeterience", "")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "ofoveAn apple a day keepsrek", "ofoveAn apple day")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "numbeonwithins", "")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "ofcfe", "ofcfe")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "wodayabcdefghijpklmnopqrstuvwxfivec", "")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "this is a atoverest for priquikme numbers in woodaynce", "is for numbers in")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "Th", "Th")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "owodayabcdefghijklmnopqrstuyz", "owodayabcdefghijklmnopqrstuyz")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "threThe quick brown fobranchesx jumps over the lazy doge", "threThe quick brown fobranchesx jumps the")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "doge", "")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "tesAnnumbe", "")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "twPaaaaaaaaaaaakeepsaaaaaaaaapaAfero", "")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "TTh", "TTh")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "awayr", "awayr")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "away", "")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "twodogatswords", "")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "i", "")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "oe", "oe")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "one two ht nine", "one two ht")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "wWFWJaa aaaa aaaaaaaa aA", "wWFWJaa aA")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "quicniscienthe quick brown fox jutmps over the lazy doegcem some has inbrsentencehesek", "quick brown fox the doegcem has inbrsentencehesek")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "twPrroo", "twPrroo")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "this is for primeu numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce", "is for numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "nusmbeaonePiperrs", "nusmbeaonePiperrs")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "aonple", "")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "twPPtettero", "twPPtettero")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "Pkled", "Pkled")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "quicnik", "quicnik")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "thpriquikmee quick brown fox jumps over the lazy twodog", "quick brown fox jumps the")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "wWFpeppeatestersWJpaA", "")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "quicnibathis is a tesninet for prime numbers in words within a sentencezynwordscienceek", "is for prime numbers in words")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "abcdefghijklmnopqrstuvwxyz abc defghquicniinekijklmnopqrstuvyz", "abc defghquicniinekijklmnopqrstuvyz")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "twPPtetteroaaa", "")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "ofe", "ofe")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvzwxyznce", "is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "day", "day")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "wodayatbcdefghijpklmnopqrstuvwxfivec", "")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "pr", "pr")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "brseentenncehesPiper", "")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "lpZltwProaIlbbZZZ", "lpZltwProaIlbbZZZ")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "inwoovekwnusmbscienceeepbrsentencehesteriencerrdseintence", "")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "foxin", "foxin")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "numbbeonrs", "")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "pecck", "pecck")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "thdoctor", "")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "thinuquaoneppleekin wooinbrsentencehesekdaynce", "thinuquaoneppleekin")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "awaye", "awaye")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "this is for prime rnumbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce", "is for prime in")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "The cat in the hat squicniscience some has inbrsentencehes ofinekat on the mat", "The cat in the hat has on the mat")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "nin", "nin")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "oveAn appTher quick brown fox jumps over the lazy dogle a day keeplpZlaIbZZs the tor awayr", "oveAn appTher quick brown fox jumps the dogle day the tor awayr")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "uithis is for prime numbersofers ian wodayncekthdoctor", "is for prime ian wodayncekthdoctor")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "keeThekps", "")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "overThAn apple a dator awaye cat in the ehat sat on the mat", "apple dator awaye cat in the sat on the mat")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "thhtree", "thhtree")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "numbeonbcrsentencehess", "")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "Ther quick brown fox jumps opriimever the lazy do g", "quick brown fox jumps the do")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "eZnNadefghquicniinekijklmnopqrstuvyzple", "")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "tpeppeersuickesome", "")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "tukicokesome", "")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "ovrlazuicky", "ovrlazuicky")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "Peter Piper pickernumbersd a peck of pickled peppers", "Peter Piper of pickled peppers")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf", "aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "twto", "")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "wodaynek", "")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "fobranchesx", "fobranchesx")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "numbeonfoxbcrsentencehess", "")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "wodayne", "wodayne")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "quipriistestiimofinekek", "quipriistestiimofinekek")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "oveeorpceck", "oveeorpceck")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "owhatordsce", "owhatordsce")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "Ther quieightx jumps over the lazydog", "jumps the lazydog")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "oifinek", "oifinek")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "this is aa atest for prime numbers in woodaynce", "is aa atest for prime numbers in")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "quicinbrsentencehesekniinek", "")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "quicniscienthe", "")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "eiginbrsentencehesht", "")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "tneesnumbeonrrs", "")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "ovrlazcuicky", "")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "ovrpceck", "")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "quiicniscwodaynceience", "")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "sciequipriisiimofinekeknce", "")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "brseentenncehesPipwWFWJaa aaaa aaaaaaaa aAer", "")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "ffaaaaaaa", "")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "peecc", "peecc")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA", "wWFWJaa aaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "ofinekat", "")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "quicniscienthee has inbrsentencehesek", "has inbrsentencehesek")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "twwo", "")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "primme", "")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "thia tes nappleime numbers in words within a sentenceaoe", "tes numbers in words sentenceaoe")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "An apple abcdefghijklmnopqrstuvwmxyza day keeps thdoctor away", "An apple day keeps")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "nusmnbscience", "nusmnbscience")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "Peter Pkled nusmbsciencepeppers", "Peter Pkled nusmbsciencepeppers")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "numbeonfoxbcrsseentencehess", "")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "owodayabcdefghijklthe quick bazdy dogz", "quick bazdy")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "ofnineece", "")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "thi test for prime numbers in twodogatswords within a sentence", "thi for prime numbers in")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "awthpriquikqmeeayrek", "")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "thpriquikmee quick brown fox jumhe lazy twodog", "quick brown fox jumhe")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "aoneoverpplee", "aoneoverpplee")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "aaaaapeppeatestersaaaaaaaaPeteroapaquipriisiimofinekekA", "")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "The qence some has branches of", "The qence has of")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "wtowo", "wtowo")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "thhreescience", "thhreescience")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "Ther quick brown fox jumps mover the lazydog", "quick brown fox jumps mover the lazydog")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "qquik", "qquik")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "brseentenncwWFWJaaehesPipwWFWJaa", "")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "wodayncekthdoctor", "wodayncekthdoctor")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "owodayabcdefghiijklmnopqrstuyz", "")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "aaaa", "")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "nummrbbeonrs", "")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "pcpeck", "")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "foxina", "")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "wordthinuquaoneppleekincats", "")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "thpriquikmee", "")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "this is a test for prime numbers in twodogatswocrds within athis senthreesquicnisciencetence", "is for prime numbers in athis")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "owodayabcdefghijklthe", "")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "qone two three four five six seven eight nineuicnibaczynek", "two three six seven eight nineuicnibaczynek")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "odogAn apple a day keeps the doctor away", "apple day keeps the")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "science threeshas brsentencniaonepplquicniscwoodaynceiencawayreeeehes of", "science of")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "quiicniscwoidaynceience", "quiicniscwoidaynceience")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "priimme", "priimme")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "neZnNBxOHH", "")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "wordwodayabcdefghijpklmnopqrstuvwxfivec", "")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "fVLkz", "fVLkz")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "qf", "qf")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "quicnisciencethree some has inbrsentencehes ofinek", "has")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "Thhe", "")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "abcdefghijklmnopqrstuvbrseenteenncwWFWJaaehesPipwWFWJaawxyza", "")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "aaaaquicnissixcience", "")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "ofinekpr", "")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "aoonpple", "")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "science some has branhacses of", "science has of")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "science thrseesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of", "science has has of")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "ThAn apple a day keeps the doctor awaye cat inh the hat sat on the mat", "apple day keeps the awaye cat inh the hat sat on the mat")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "thhreescience sbrsentennceheses of", "thhreescience sbrsentennceheses of")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "bcrsethe quick bazy dogntebrseentenncehesnceheafThees", "quick")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "wordors", "wordors")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaatpeppeersuickesomeaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA", "wWFWJaa aaaaaaa")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "ThAn apple a day kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat", "apple day the awaye cat hasin the hat sat on the")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "ovrlazuy", "")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "kekepsrek", "")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "ht", "ht")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "woodayndce", "")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "ovrlazuthia tesnappleime numbers in words within a sentenceaoofcfeeicky", "ovrlazuthia numbers in words")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "ovrlazuthia", "ovrlazuthia")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "qq", "qq")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "thpriquikmeeg", "thpriquikmeeg")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "oveeAn", "")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "wsords", "")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "science threesome has brsscience some has branhacses ofentencehes of", "science has has of")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "athis", "athis")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "wsds", "")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "this is a atest for prisme numbers in woodaynce", "is atest for numbers in")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "wWFW", "")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "quicniscie some haswodaynek inbrsentencehes ofinbrseentenncehesPipwWFWJaaek", "haswodaynek ofinbrseentenncehesPipwWFWJaaek")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "Peetquiker", "")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "quicniscienthe qui dogce some has inbrsentencehesek", "qui dogce has inbrsentencehesek")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "keepsrek", "")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "ThAn apple a dayovrlazy kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat", "apple the awaye cat hasin the hat sat on the")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "ovrlazuthian", "")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "Pquicniscienthe quick brown fox jumps over the lazy dogce squicninekas inbrsentencehesekeeter", "quick brown fox jumps the dogce")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "ofineat", "ofineat")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "An apple a lazyoday keeps the doctor away", "An apple keeps the")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "oveAn apple a day keeps the dooctor awayr", "oveAn apple day keeps the dooctor awayr")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "gthhtree", "")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "aonePiper two three fou r five six seven eight ngine", "two three fou six seven eight ngine")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "wcordcats", "")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "nusmbscience some has bProtencehess ofers", "has bProtencehess ofers")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "owodayabcdefghiijklmnoptwodogatswordsqrstuyz", "")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "daywodayabcdefghijklmnopqrstuvwxyz", "")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "nusmnbscienquicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinekce", "hasthis is for prirs in")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "tesAnnumbonrs", "tesAnnumbonrs")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "ineZnNaoneppleo", "")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "thia tes nappleime numbers in words within a sentedogenceaoe", "tes numbers in words")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "threeshowodayabcdefghijklmnopqrstuyza", "threeshowodayabcdefghijklmnopqrstuyza")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "afThe Ther quick brown fox jumps over the lazy doe mataa", "afThe quick brown fox jumps the doe mataa")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "jumhewPro", "")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "aone tnwo three fou r five six seven eight nine", "three fou six seven eight")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "priisiiomofinTheke", "")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "fobrancheovrlazuthiansx", "fobrancheovrlazuthiansx")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "wodayatbcdepfghijpklmnopqrstuvwxfivec", "wodayatbcdepfghijpklmnopqrstuvwxfivec")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "cdTOCiFqP", "")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "uithis ittukickesomeowodogs for prime numbersofers ian wodayncek", "for prime ian")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "pe", "pe")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "bcrsentenncehes", "")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "eofcfe", "")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "aa aaaaa aaaaaa aaaaaaaa bcrsentebrseentenncehesnceheafThesaaaaaaaa", "aa aaaaa")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "thinuquaoneppleekin", "thinuquaoneppleekin")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "qnumbbeonrs", "qnumbbeonrs")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "doegcem", "doegcem")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "aopneppnle", "")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "aaaaaaaaaaaakeepsaaaaaaaaptwPaaaaaaaaaaaakeepsaaaaaaaaapaAferoaA", "")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "one two three quicniscie some has inbrsentencehes ofinekfour five six seven eight nine", "one two three has six seven eight")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "mat", "mat")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "thhreescience sbrsentenncethreeheses of", "thhreescience of")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "aaaaapeppeatestersaaaaaaaaPeteroapaqauipriisiimofinekekA", "")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, "aoonlpple", "")
    puts "ok 1006 HEP_OK_TOKEN"
  end
end
