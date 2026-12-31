require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, txt, expected)
      got = last_char_is_a_letter?(txt)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "apple", false)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "apple pi e", true)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "eeeee", false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "A", true)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "Pumpkin pie ", false)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "Pumpkin pie 1", false)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "", false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "eeeee e ", false)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "apple pie", false)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "apple pi e ", false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "Pumpkin pi e", true)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "Pumpkin pie!", false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "pUMPKIN PIE", false)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "!", false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "aaaaa A", true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "aaaaa 1", false)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "12", false)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "apple pie!", false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "blueberry muffin!", false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "cake?", false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "pUMPKPIE", false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "aaaaaa 1", false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "cake?blueberry muffin!", false)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "pUMPKPIEPumpkin pi e", true)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "?blueberry muffin!", false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "Pumpkin pie!cake?", false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "Pumpkin e!", false)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "applel pUMPKPIEPumpkin pi epie!", false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "caake?", false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "c?blueberry muffin!ke?", false)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "aaaaa aaaaa 1A", false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "aaaaaa A", true)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "aaaaaa aaaaa 1A", false)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "cake?blueberrymuffin!", false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "cake?blueberrymuffinc!", false)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "ceberrymuffinc!", false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "pUMPK", false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "aaaaa aaaaaa 1A", false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "1Pumpkin pie!cake?2", false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "ceberrymu12ffinc!", false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "?blueberruy muffin!", false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "ceberrymuffinc!Pumpkin pie!cake?", false)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "acake?", false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "aaaaa aaa", false)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "1Pumpkin pie!cake?applel pUMPKPIEPumpkin pi epie!2", false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "aaaaa 1cake?", false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "cakel?blueberrymuffinc!", false)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "aaaaaa aaaa 1A", false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "cblueberry muffin!", false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "cake?blueberrymuffina!", false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "caaaaaaaa aaaaa 1Ake?", false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "cake?blueberrymufufinc!", false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "aaaaaaaaaa Aa aaa", false)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "bluebepUMPKIN PIErry muffin!", false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "ceberrymunc!Pumpekin pie!ecake?", false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "ccake?", false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "blueberry muf", false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "cakel?blueberarymuffinc!", false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "bluebepUMEPKIN PIErry muffin!", false)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "i?blueberry muffin!", false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "Pblueberry mufumpkin e!", false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "cakel?blupUMPKPIEPumpkin pi eeberrymuffinc!", false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "aaaaaa aaaaa 1?blueberruy muffin!A", false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "Pumpkin piie!cake?", false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "ccakapple pie!e?", false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "aaaaa pUMPKPIEPumpkin pi eaaaaa 1A", false)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "blueberry ceberrymuffinc!Pumpkin pie!cake?muf", false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "Peumpkine pie!cake?", false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "pUMPcake?blueberrymufufinc!KPIEPulmpkin pi e", true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2", false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "applel pUMPKPIEPumpkin pi epiie!", false)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "aaaaaa aaaaaa 1A", false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "cbluebeerry muffin!", false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "bluebepn!", false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "pUcake?blueberry muffin!IE", false)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "jpBTU", false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "apple p!ie!", false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "OPxQV", false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "ccakceberrymuffinc!Pumpkin pie!cake?apple pcakel?blueberrymuffinc!iie!e?", false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "acceberrymuffinc!Pumpkin pie!cake?ake?", false)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "pPUMPK", false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "blueberry mceberrymuffinc!Pumpkin pie!cake?in!", false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "aaaaaaaaaaaaaa 1cake?a pUcake?blueberry muffin!IEAa aaa", false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "21", false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "cakel?bluebec?blueberry muffin!ke?rarymuffinc!", false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "cake?blueberry mu ffin!", false)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "aaaaapUMPK aaaaaa 1A", false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "aaaaacake?aa aaaaa 1A", false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "Pumie!cake?", false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "OPxQVV", false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "cmbluebeerry muffin!", false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "pUcake?blueberry muffnin!IE", false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "acake?blueberrymuffin!aaaa 1", false)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "blueberry aaaaaa aaaaa 1An pie!cake?muf", false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "apple piaaaaaa aaaa 1Ae!", false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "cebOPxQVerrymuffinc!", false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "bluebepbUMEPKIN PIErccakceberrymuffinc!Pumpkin pie!cake?bapple pcakel?blueberrymuffinc!iie!e?muffin!", false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "bluebepUMEapple piaaaaaa aaaa 1Ae!muffinM!", false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "cebcbluebeerry muffin!errymuffcinc!", false)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "aaa1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2aaa A", true)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "21Peumpkine pie!cake?", false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "cebcbluebeerry muffinPblueberry mufumpkin e!!errymuffcinc!", false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "cake?blueberrymufficebOPxQVerirymuffinc!n!", false)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "cebcbluebeerry muffin!errymuffcinaaaaapUMPK aaaaaa 1Ac!", false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "pUMblueberry ceberrymuffinc!Pumpkin pie!cake?mufPKPIEPumpkin pi e", true)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "applel pUMPKPIEPumpkin pi eppie!", false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "acake?bluebferrymuffin!aaaa 1", false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "cberry muffin!", false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "21Peumpki?", false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "aa1aaceberrymunc!Pumpekin pie!ecake?aa 1", false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "Apple $%^pie", false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "Hello, wor1d!", false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "The quick brown fox jumps over the lazy dogs.", false)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "apple pie... or is it?", false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "My favorite food is fish, even though it swims.", false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "apple pi\ne", false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "the quick brown fox jumps over the lazy dogs", false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "apple pie! ", false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "appple pie 1 ", false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "A$pple $%^pie", false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "Apple $%^$p$%^pieie", false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "$%^$p$%^pieie", false)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "food", false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "My favorite food is fish, even thougeh it swims.", false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.", false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "The", false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "Apple", false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "pi", false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "A$ppleapple pie!", false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "$%^$p$ieie", false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "aapple pie!pple pie!", false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "Hello, wor1d!!", false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "Apple $$%^pie", false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "A$ppl", false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "swims.", false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "p", true)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "brown", false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "brwor1d!!own", false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "KeBambuP", false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "thApple $%^$p$%^pieieps over the lazy dogs", false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "over", false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "a", true)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "apple piee! ", false)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "My favorite food is fish, even though it swims", false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "ffish,", false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "My favorite food is fish, even thougeh it s$%^piewims.", false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "dogs", false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "woquickr1d!", false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "A$ppleapple piapple pie! e!", false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "ap", false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "My favorite food is fish, even tho,ugh it swims", false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "foofd", false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "s$%^piewims.swims.", false)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "$%^$p$%^pieeie", false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "A$ppleappl!e pie!", false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "thApple", false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "aapplfavoritee pie!pple pie!", false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "ApA$pplple", false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "apple pi\neapple piee! ", false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "$%^$p$%^pieeie$%^$p$%^pieeie", false)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "apple pie..A$ppleappl!e pie!. or is it?", false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "applpi\ne", false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "$%^$p$%^pieieps", false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "the quick brA$pplapple pie! eappl!es", false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "My favorite food is fish, even tho,ugh itjumps swims", false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "fooffd", false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "appl pie! ", false)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "fofooffdod", false)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "Apple $%^$p$%^p", false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "My favoriitte food is fiwims.", false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "ovoer", false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "wor!!", false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "broA$ppleappl!e pie!wn", false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "ofoofd", false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "apppl pie! ", false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "apple pie..A$ppleappl!e piei!. or is it?", false)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "Apple $$%^ps$%^piewims.swims.ie", false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "Hello, wor1d!My favorite food is fish, even though it swims.", false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "apple pie..A$ppleappl!e pieipiapplet?", false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "ff", false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "appple pie 1brwor1d!!own", false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "apThe quick brown fox jumps over the lazy dogs.lpple pie 1 ", false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "fox", false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "A$ippleapple pie!", false)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "My favorite food is fisheven tho,ugh it swims", false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "or", false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "A$ppleapplee pie!", false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "apple pie..A$ppleappl!e piei!. or is it?fopie!wnofd", false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "pieipiapplet?", false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "1brwor1d!!own", false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "woquickr1d!ap", false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "wor1appl pie! d!Mry", false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "A$ppleappl!e pie!ApA$pplple", false)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "pie!ApA$pplple", false)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "A$pple", false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "foxx", false)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "Hello, woor1d!", false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "ee", false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "fooapppl pie! d", true)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "Hello,", false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "quick", false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "foA$ippleappleoapppl pie! d", true)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "foA$ippleoapppl pie! id", false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "lazy", false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "Helleo,", false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "ApA$ppl$%^$p$%^pe", false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "foA$ippleoapppl", false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "My favorite fod is fisheven tho,ugoh it swimse", false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "apple ", false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "jl", false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "My favorite food is fish, even though it swimis", false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "A$ppleappl!pie...e pie!ApA$pplple", false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "My favorite food is fish,My even tho,ugh it swims", false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "A$pp$le", false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "appiei!. or is itf?fopie!wnofd", false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "favorite", false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "jumps", false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "brA$pplapple", false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "Tehe", false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "!wor!!", false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "owoquickr1d!ap", false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "id", false)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "wor1d!Mya", false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "fiwims.", false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "sdogs.", false)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "bnnrown", false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "1brwor1wd!!own", false)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "eHello, woor1d!", false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "MMy", false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "$$%^ps$%^piewims.swims.ie", false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "$%^e$p$%^p%ieeie$%^$p$%^pieeie", false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "bbroA$ppleappl!e", false)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "$%^$p$%^pieeie$%^$p$%^pie", false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "My favorite food is fish, eveni tho,ugh it swims", false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "A$ppleappl!e fish,pie!ApA$pplple", false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "AA$ippleapple pie!", false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "appl apie! ", false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "broA$ppleae pie!wn", false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "My favorite food is fish, even though it swimisHello, wor1d!!", false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "it", false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "My favorite food is fems.", false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "pie!.", false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "swims.apppl pie! ", false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "t?", false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "brwor1d!1!own", false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "ppi", false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "1brwor1!d!!own", false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "Hello, 1woor1d!", false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "appe! ", false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "fofx", false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "n", true)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "HelA$ippleapplelo,", false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "applpi", false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "appl", false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "fooffoxxd", false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "pp", false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "eveni", false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "bnnrobwn", false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "$%^$p$%^pieiepsfood", false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "piei!.", false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "ApplAe $aapple pie!pple pie!$%^ps$%^piewims.swims.i", false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "thHello, 1woor1d!Apple $%^$p$%^pieieps over the lazy dogs", false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "A$ppleapple", false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "appfisl", false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "t??", false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.", false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "pieipipie!wnapplet?woquickr1d!", false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "Appl$e $$%^ps$%^piewims.swims.ie", false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "A$ippleapple pi", false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "!!wor!!", false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "appl pie ! ", false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "fooffoA$ip$pleoapppld", false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "A$ppKeBambuP", false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "A$$pple $%^pie", false)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "KeBambuPA$ippleapple pi", false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "hWwY", false)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "!w!r!!", false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swims.A$pplple", false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "1woor1d!Apple", false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "oovoer", false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "the quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!es", false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "foA$ippl1eopapppl", false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "$%^pie", false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "Heo,", false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "A$ppKeBamb", false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "AApsp^My favorite food is fish, even tho,ugh itjumps swimspie", false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "dogsn", false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "Hello, wor1d!!i!.", false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "ppfish,pie!Hello,", false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "pie!pple", false)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "ppfish,p,ie!Hello,", false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "d", true)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "Hello, wor1,d!", false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "AA$ippleapple pThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.ie!", false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "ffof", false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "evewor1appli", false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "A$$pple", false)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "nTehe", false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "$%^^pie", false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "applpieappl!es", false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "My favorite food is fish, even though imt swims.", false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "thApple $%^$p$%^pieieps over the laozy dogs", false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "ffofwor!!", false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "KeBambuPA$ippleapple", false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "pieswimisHello,!pple", false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "Hel wor1d!!", false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "zLkykywysmc", false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "swims", false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "zLkykwysmc", false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "foooffd", false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "appe!", false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "$%^$p$%^pieei$eo,", false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "broA$ppleappl!!wn", false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "thee quick brA$pplapplaA$ippleappleppple pie 1brwor1d!!owne pie! eappl!es", false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "apie!", false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "woaapple!!i!.", false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "The quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.", false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "My favorite food, even thougeh it swims.", false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swfoxims.A$pplple", false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "ppfish,piie!Hello,", false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p", false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "A$$pe", false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "OqmEHnVTg", false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "pie!$%^ps$%^piewims.swims.i", false)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "the quick brA$pplapplappple pie 1Applerwor1d!!owne pie! eappl!es", false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "A$$applpieappl!es", false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "AA$ippleapie!", false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "fooapppl", false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "Hello,1 wor1d!!i!.", false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "d!Mry", false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "brA$pp$lapple", false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "My favoriote food is fish,My even tho,ugh i t swims", false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "KeBambuPA$ippleapplei", false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "MM", false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "thApple $%^$p$%^pieieps over the lazyit?fopie!wnofd dogs", false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "t", true)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.", false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "aapplfavoritee pie!ppapple piee! le pie!", false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplple", false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple", false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "My favorite food is fish, even thougeh it s$%^ewims.", false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "A$A$ppleapplepp$le", false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "thApple $%^$p$%^pieieps over the lapie!nofd dogs", false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "appli apie! ", false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "brwor1d!woquickr1d!ap1!own", false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "Hel", false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "ffff", false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "pieipiappllet?", false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,", false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p", false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "upquicA$pple", false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "s$%^pieappiei!.wims.swims.", false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "szLkykywysmc", false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "thAppl", false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "sdogs.t??", false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "fven", false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "brA$pplapplaA$ippleappleppple", false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "oo", false)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "quickbrwor1d!1!owfoA$ippleoapppl pie! idn", false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "$%^^pipe", false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "A$A$laozypp$le", false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "ii", false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "A$ppleapple piapple pie!e!", false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "aepplpieappl!es", false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "$%$^$p$%^pieie", false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "i", true)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "apThe", false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,over", false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "A$ipHello, wor1d!My favorite food is fish, even though it swims.ple pi", false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "ofwor!!", false)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "ppfish,p,ie!Hello,zLmc", false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "Appl$e $$%^ps$%^pi$%^$p$%^pieiepswims.ie", false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "A$ppleappl!e fish,pie!Hello, wori1d!My favorite food is fish, even though it swfoxims.A$pplple", false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "the quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!es", false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplple", false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "My fa vorite food is fish, even tho,ugh itjumps swims", false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "appple", false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^p", false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "iE", false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "The quick brown foxk jumps over the lazy dogs.", false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "A$eplple", false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "doogsn", false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "applMy favorite food is fish, even thougeh it s$%^ewim s.", false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "$aapple", false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "broA$ppleappl!e", false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "$%%^e$p$%^p%ieeie$%^$p$%^pieeie", false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "My favoriote food is fish,Mtho,ugh i t swims", false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "A$ppApple $%^pie pie!ApA$pplple", false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "apppe!", false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "My favoriote fMood is fish,Mtho,ugh i t swims", false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "orver", false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "is", false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "pie..A$ppleappl!e", false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "My favorite food is fish, eveni tho,ugh it swwor1d!Myhifms", false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "My favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.", false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.oppfish,p,ie!Hello,zLmcgs.^p", false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,overi", false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.Apple $%^pie^p", false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "brpiei!.", false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "foxk", false)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "lA$ppleapple piapple pie!e!", false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "apThe quick brown fox jumps over the fooapppllazy dogs.lpple pie 1 ", false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "Hllo,1", false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "fems.", false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "pie!", false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "zbrown", false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "My favorite ftood is fish, even though imt swims.", false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "apppapple pie!e!", false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "appee!  ", false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "swfolxims.A$pplpple", false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "fffof", false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "My favoriitteood is fiwims.", false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "eappe!", false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "ae", false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "pie!$%^ps$%^piewims.sA$ppleapplee pie!wims.i", false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "fooofd", false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "My favorite food is fish, evenMy favorite food is fewims", false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "pieipipie!wnapplet?woqui1d!", false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "ipiapple", false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "swims.A$pplple", false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "KeleBambuPA$ippleapple pi", false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple", false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "iit", false)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "My favorite fod is fie", false)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "!r!!", false)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "fowor1d!!i!.x", false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "dosgs", false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "bbnnrown", false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "!w!r!!!", false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "aei\ne", false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "swfolxims.A$pplple", false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "Apidple", false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "A$A$Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le", false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "MylA$ppleapple favoriitte food is fiwims.", false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "Heollleo,", false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "!worMy favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.!!", false)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "bnnroA$ppleapplee pie!bwn", false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "lHello, wor1d!!", false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi", false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "Apple $%^$$p$%^p", false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "foofA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplpled", false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "sUwxpM", false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "Hello,o woor1d!", false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "the quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!es", false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "A$A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple$pe", false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "fmJnMBo", false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "fmJfnMBo", false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swims", false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "My ifavorite food, even thougeh it swims.", false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "ifavoriteofwor!!", false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "A$ppleapeplee pie!", false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it MylA$ppleapplexims.A$pplple", false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "A$ppleappl!e fish,pie!ApA$pplpleswims.", false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "quickbrwor1d!1!owfoA$ippleoapppl", false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!Mryple", false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "ewims.", false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "app iei!. or is itf?fopie!wnofd", false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "the quick brA$pplapplappplee pie 1Athe quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!espplerwor1d!!owne pie! eappl!es", false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "ipialpple", false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "$%^$$p$%^p", false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "pi.", false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "ppi.", false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "foolA$ppleapple piapple pie!e!ofd", false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.", false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "ffooffd", false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "lA$ppleapple piapple pieA$ppApple!e!", false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "Hel1brwor1d!!ownelo,", false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "pie!$%^ps$%^p^iewims.sA$pp!wims.i", false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!ofwor!!Mryple", false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "ipialnTeheple", false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "A$ppleapplee", false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "$%^$p$%^pie^eie", false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "pie!$%^piewims.sA$ppleapplee pie!wims.i", false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "woaapple!!i!.MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi", false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "A$ppleappl!e pie!AppipA$ppdogs.^plple", false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "foofA$pplefoxxd", false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "Hello, wor1d!My favorite food mis fish,ugms.", false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "s.", false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "dy!Mry", false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "Appl$e", false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "My ifavorite.", false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiambuPA$ippleapple", false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "appewim\ne", false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "fooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleapplee pie!wims.ild", false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "even", false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "Apple $$%^ppiee!", false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "rovoer", false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "fie", false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "app iei!. or is itf?fo!wnofd", false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "oovHel wor1d!!oApple $$%^ppiee!er", false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "My favoriitteood sis fiwims.over", false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "A$ppleapplee swimsie!", false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "atho,ugoe", false)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "ewims.gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.", false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swiHel1brwor1d!!ownelo,ms", false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "iQVJS", false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "apppl", false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "fewims", false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "Hllo,1oo", false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "ipie!", false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "$$%^^pie", false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "Hello,o", false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "foxkk", false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "Zrm", false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "A$A$Apple", false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "dogs.", false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "pi..", false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "brwthApple $%^$p$%^pieieps over the lazy dogsor1d!!own", false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "aa", false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "a$$%^^piee pie! ", false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "$%p^$p$%^pieie", false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "a,ugoe", false)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "pie!$%^ps$%^piewims.sA$ppleapplee", false)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "My faovorite food is fish, even tho,ugh it swims", false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "The quick bro wn fofirsh,xk jumps over the lazy dogs.", false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!es", false)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "thApple $%^$p$%^pieiepidns over the lazyit?fopie!wnofd dogs", false)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "woMy favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swimsquickr1d!", false)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "applMy", false)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "$%^pie^p", false)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "lA$ppleapple piapple pieA$ppApple!e!zLkykwysmc", false)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps eover the lazy dogs.^p", false)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "e$%^$p$%^pieeie", false)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "1woor1d!Aappplpple", false)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "brA$pplapplaA$ippleapie!thoughle", false)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "Apple $$%^ps$zbrown%^piewims.swims.iie", false)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "brwthApple $%^$p$%^pieieps over the laz$y dogsor1d!!own", false)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "1brwor1d!!owne", false)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "nA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplpleTehe", false)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "My fa vorite food ithe quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!ess fish, even tho,ugh itjumps swims", false)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "My favorite fod is fisheven th o,ugoh it swimse", false)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "$%^$p$%^pfavoriitteoodieeie", false)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "wor1d!!", false)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "My favorite fod is fisheven th o,ugoh pie!.swimse", false)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "ap!", false)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "woraapplfavoritee pie!ppapple piee! le pie!1d!Mya", false)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, ".dogs.", false)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "wofoxkr1appl pie! d!Mry", false)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "pfoA$ippl1eopapppliei!.", false)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "fish,pie!ApA$pplpleswims.", false)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "foofA$ppleappl!e", false)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "fooapppllazy", false)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "foA$ippleappleoaswimsueBapplpiambuPA$ippleapplepppl pie! d", true)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "iQJswimsie!VJS", false)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "thHello, 1wooer1d!Apple $%^$p$%^pieieps over the lazy dogs", false)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "upquiHello, woor1d!cA$pple", false)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "upquiHello,", false)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "idn", false)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "pfoA$ippl1eoppapppliei!.", false)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "udoogsn", false)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "$^%^$$p$%^p", false)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "foooMy favorite food, even thougeh it swims.fd", false)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "rbrownA$$pe", false)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "$%apie!^$p$%^pieei$eo,", false)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "woor1d!cpA$pple", false)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "evewor1aHllo,1ppli", false)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "A$pppleappl!e pie!AA$ppleapplp!e pie!ApA$pplplepA$pplple", false)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiaembuPA$ippleapple", false)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "upquicA$ppule", false)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "apple pie..A$ppleap. or is it?", false)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "eve$%^$p$%^pieiepsfoodn", false)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "brwor1d!!n", false)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "bThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.nnrown", false)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "eveMy favorite food is fish, even tho,ugh it swimsoodn", false)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "foooMy favorite food,swfoxims.A$pplpswimsele even thougeh it swims.fd", false)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "A$A$Apple $%The equick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le", false)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "My favorite food is fish, even tApple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims", false)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "wewims.gxTheor1d!!", false)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "ethApple", false)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, eve n though it swims.A$pplple", false)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "My favoriote food is fish,Mtho,ugh i t shwims", false)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "$$%^thApple $%^$p$%^pieieps over the laozy dogspie", false)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "appiei!.", false)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, ".Hello, wor1d!My favorite food mis fish,ugms.", false)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiampieA$ppApple!e!zLkykwysmcbuPA$imppleapple", false)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "ftood", false)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "wofoxkr1appl pie! d!", false)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "apple pieei! ", false)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "ththe quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!esApple", false)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "pie!$%^ps$%^p^iewims.sA$pp!wiA$ppleappl!ems.i", false)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "$$%^i$p$%^pie^eie", false)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "lHello, wo!!", false)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "swimsueBapplpiambuPA$ippleapple", false)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "brA$pplapplappple", false)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "My favorite food is p$%^pieieho,ugh it swims", false)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "$$%^ps$%^piewims.sweims.ie", false)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "thHellA$ppleappleo, 1wooer1d!Apple $%^$p$%^pieieps o1ver the lazy dogs", false)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "pie!1d!Mya", false)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "thApple $%^$p$%^pieiepidns over ^the lazyit?fopie!wnofd dogs", false)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "favoriitte", false)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "pie!wims.i", false)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "eapple", false)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "1brr1d!!owne", false)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "ffoofffd", false)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "A$ppleapple epiapple pie!e!", false)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "d!!ownelo,", false)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "apThe quick brown fox jumps over thfe fooapppllazy dogs.lpple pie 1 ", false)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "oovHel wor1A$ippleapple pid!!oApple $$%^ppiee!er", false)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "wor1dapplpi\ne!!", false)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "s$%^ewim", false)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "!worMy favorite fththeood is fish, even aapplfavoritee pie!pple pie!though imt swims.!!", false)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "swimisHello,", false)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "dfood,", false)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "wn", false)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "My faveorite food is fish, even tAppple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims", false)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "AfooffofooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleappleexxd", false)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "appppe!", false)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "foofA$pptleappl!e fish,pie!Hello, wor1d!My the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!esfavorite fven though it swfolxims.A$pplpled", false)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "woquickr!1d!ap", false)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "ppA$ppleapple pie!i", false)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "apple pie!foooMy favorite food, even thougeh it swims.fd", false)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "Hello, wor1d!My favorite food is fish, e ven though it swims.", false)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "appple pieei! ", false)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "A$ppleappl!e", false)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "A$pppleapple", false)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "brworwor1dfood,d!!!1!own", false)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "k ", false)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "e1 ", false)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, ".", false)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, " ", false)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "1", false)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "                 ", false)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "Z", true)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "aeiou", false)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "AEIOU", false)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "quickover", false)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "apple pitie!", false)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "the quick brown foox jumps over the lazy dogs", false)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "My", false)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "Hello, d!", false)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "pie", false)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "The quick brown fox jumps over zy dogs.", false)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "foox", false)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "appple pitie!", false)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "appple pie! ", false)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "apple piie!", false)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "app1le pitie!", false)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "qkuicky", false)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "fish,", false)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "The quick brown fox jumps over zy app1le pitie!dogs.", false)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "HHello, d!", false)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "Apple $%appple pitie!^pie", false)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "The quick brown fox jump app1le pitie!dogs.", false)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "applefavorite pifoox\ne", false)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "nGwMUkIwSw", false)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "pifoox", false)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "jThe quick brown fox jumps over zy app1le pitie!dogs.umps", false)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "The quick brown Hello,fox jumps over the lazy dogs.", false)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "fooxit?", false)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "quiover", false)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "The quickapple pitie! brown fox jumps oapple piie!gs.", false)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "The quick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "app1lee piti", false)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "pitie!^piepie", false)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "piie!", false)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "applApple $%appple pitie!^pieefavoritequickapple pifoox\ne", false)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "foxMy", false)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "Myy", false)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "qkuickky", false)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "wor1d!", false)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "The quick brown Hello,fox jumsps over the lazy dogs.", false)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "e", true)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "apple pie... or  is it?", false)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "$%^piwor1d!e", false)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "applefavep pifoox\ne", false)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "eeThe quickapple pitie! brown fox jumps oapple piie!gs.", false)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "Apple $%appple ppitie!^pie", false)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "The quickapple pitie! brown fox jumps oapiple piie!gs.", false)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "appapplApple", false)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "applejump pie... or is it?", false)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "aThe quick brown fox jump app1le 1le pitie!", false)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "applApple $%appppitie!dogs.umps^pieefavoritequickapple pifoox\ne", false)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "app1l", false)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "Apple $%appple ppiptie!^pie", false)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "appplappple pie! e 1 ", false)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "HHello,d d!", false)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "pitie!dogs.umps", false)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "dgs", false)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "pie!zy", false)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "My favorite food is fish,jThe even though it swims.", false)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "My favori$%apppletse food is fish,jThe even though it swims.", false)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "appapplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "app1", false)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "applApple $%appple ppitie!^pieefavoritequickapple pifoox\ne", false)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "The quick brown fox jumps over zy app1le pitie!dogTs.", false)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "$%appple", false)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "browwn", false)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "pitie!dogs!.", false)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "The quickapple pitie! bTrown fox jumps oapple piie!gs.", false)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "$%apppleThe quick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "The qupick brown fox jump app1le pitie!dogs.pitie!dogs!.", false)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "quickk", false)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "$%apppleThe quick brown fox jumps over apple pie!zy app1lgs.", false)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "ppitie!^pie", false)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "The quick brown fy dogs.", false)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "appitie!dogs.umpsap1l", false)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "wd!", false)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "Apple $%appple ppiltie!^pie", false)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "Apple $%e^pie", false)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "The quick brown foxver zy dogs.", false)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "Hllo, wor1d!", false)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "though", false)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "applx\ne", false)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "eeThe", false)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "piie!gs.", false)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "Apple $%appple ppiptthe quick brown fox jumps over the lazy dogsie!^pie", false)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "piti", false)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "HHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!", false)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "br", false)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "applejump pie.. or is it?", false)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "appleApple $%appple ppiltie!^piejump pie.. or is it?", false)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "foxMyplx\ne", false)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "broapple", false)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "YRtcLsP", false)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "iapplejump pie... or is it?", false)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "swims.!", false)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "pitie!^fish,jThepiepi", false)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "quswims.!ickk", false)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "favori$%apppletse", false)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "The qupick brown fox  app1le pitie!dogs.pitie!ddogs!.", false)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "qick", false)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "$%e^pie", false)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "Apple $%a ppple ppiltie!^pie", false)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "applefavorite HHello, d!pifoox\ne", false)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "appplappple piep! e 1 ", false)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "quickoHello, wor1d!ver", false)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "Apple iee", false)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "jThe quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "applx", false)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "appe pitie!", false)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "The quck brown fox jump app1le piptie!dogs.", false)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "pitie!ogs.umps", false)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "appfavoritequickapple pifox\ne", false)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "The qupappe pitie!ick brown fox jump app1le pitie!dogs.pitie!dogs!.", false)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "$%^piw1or1d!e", false)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "$%^piwor", false)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "HHello,", false)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "pitie!", false)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "jumsps", false)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "jumpus", false)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "appplappple piep! dgse 1 ", false)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "favotrite", false)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "Apple $%^pipe", false)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "piifoox$%^piwor1d!e", false)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "applAp^pipeefavoritequickapple pifoox\ne", false)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "bron", false)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "The quick brown fox jump app1le pitie!dogso.", false)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "The quick brown fox jumps over zy app1le pis.", false)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "foodwd!", false)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "pitie!dogs.", false)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "appplapitie!^fish,jThepiepippple piep! dgse 1 ", false)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "quck", false)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "piptie!dogs.", false)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "appapplApple $%appple pitie!^pieefavoriteqckapple pifoox\nele pitie!", false)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "pitie!pdogs.", false)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "My favorite ms.", false)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "jThe quick broiswn fox jumps over zy app1le pitie!dogs.umps", false)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "!wd!", false)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "pis.", false)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "Hello, wor1djump !", false)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "pitie!^quickoHello, wor1d!verfish,jThepiepi", false)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "$%apppleThe quickthough brown fox jumps over apple pie!zy app1lgs.", false)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "aThe", false)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "apple pie...p s it?", false)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumpsp oapple piie!gs.ps", false)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "favoripitie!dogs!.te", false)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "aT", false)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "jumspappfavoritejquickappleHHello,s", false)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "bappthe quick brown foox jumpls over the lazy dogs ", false)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "applefavoritte", false)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "pifoeleox", false)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "apeepleApple $%appple ppquickthoughiltie!^piejump pie.. or is it?", false)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "vXshDwOJiX", false)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThmpsp oape!gs.ps", false)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "favoritee", false)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "ox$%^piwor1d!e", false)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "$%^pi$e", false)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "pitie!dogTs.", false)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "HHelljumplso, d!", false)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "pie...p", false)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "pitie!^pieefavoritequickapple", false)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "The quick brown fox juppiltie!^piejumpmp app1le pitie!dogso.", false)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "pitie!^fish,Hello, d!jThepiepi", false)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.", false)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "aThe quick brown fox juppiltie!^piejumpmp app1ele pitie!dogso.pplx\ne", false)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "The qupdogs!.", false)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "pitie!^pieefavoritapple", false)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "foxver", false)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "Apple $l%^pipe", false)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "appplapitie!^fish,jThepiepippple", false)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "ppiltie!^piejump", false)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "pitie!dogHHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!s.", false)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "appe", false)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "pitipitie!dogs.umThmpsp", false)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "appee pitie!", false)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "The quickapple pitie! birown fox jumps oapple piie!gs.brown", false)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "pitie!dogso.", false)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "The quickapple pitie! birown fThe quickapple pitie! bTrown fox jumps oapple piie!gs.ox jumps oapple piie!gs.brown", false)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "HHello,applAp^pipeefavoritequickapple pifoox\ne d!", false)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "TThe", false)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "feover", false)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "ps", false)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "ipitie!", false)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "ppitie!^pieefavoritequickapple", false)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "favoripitie!dogsbrown!.te", false)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "The quick brown fox evenApplejumps over zy app1le pitie!dogTs.", false)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "ppiptie!^pie", false)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "pietie!dogso.", false)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "qkuickkypifoox", false)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "favoripritie!dogsbrown!.te", false)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe thoufavoripitie!dogsbrown!.tegh it swims.", false)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "appfavoritequickapple", false)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "iee", false)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "My favori$%apppletse food is fish,jThe evepapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "The quick brown fox jHHello,d d!apple pie!zy app1le pitie!dogs.", false)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "Meleyy", false)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "qkuickoHello, wor1d!ver", false)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "hh", false)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "MeapeepleAppleleyy", false)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "d!pifoox", false)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "qupick", false)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "The quck brown fox jump app1lfye piptie!dogs.", false)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "pitie!!dogs!.", false)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "thhough", false)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "eee", false)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "piiee!", false)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "d!!", false)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "$%apppleThe quick brown fox jumps over apple pqupickapp1lgs.", false)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "pitie!s", false)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "nGwwMappple pie! UkIwSw", false)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "The qthe quick brown fox jumps over the lazy dogsuick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "appplapp ple piep! e 1 ", false)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "piep!", false)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "faveoritee", false)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "pitie!dogso.pplx", false)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peick", false)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "pitdogsuickie!dogTs.", false)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "quickthough", false)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "pitile!^quickoHello, wor1d!verfish,jThepiepi", false)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "d!jThepiepi", false)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "eitie!^peick", false)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "pitie!^pieefav$%^piwor1d!eoritapple", false)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "foood", false)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "pitie!dogHHello,d", false)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "appapplApple $%appple pitie!^pieefavoritequicMyykapple pifoox\nele pitie!", false)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "My favorite food is fish,jThe evHHello,applAp^pipeefavoritequickappleen though it swims.", false)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "pietie!dogjumpso.", false)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "pitiepitie!^fish,Hello,!dogs.umpsor", false)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "The app1leqjuck brown fox jump app1lfye piptie!dogs.", false)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitie!dogs!.", false)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "The quickapple pitie!qupick brown fox jumps oapple piie!gs.", false)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "Apple $%e^piswims.!s.e", false)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "qkuickoHello,", false)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "piapp1leqjucktise!ogs.umps", false)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "applAp^pipeefavoritequickaplple pifoox\ne", false)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "quickapple", false)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "appappapplApplepplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "piapp1leqjucktise!dogsuickofavoritegs.umps", false)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "ovepitie!^fish,jThepiepiapplxr", false)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "11", false)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "bTrown", false)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!", false)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "foxMypiptie!dogs.", false)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "ppitifavoriteee!^pie", false)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "pitie!ogs.dogs.ps", false)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "qkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!foox", false)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!", false)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "qpitdogsuickie!dogTs.uck", false)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "appplapp", false)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "applAp^pipeefavoritequickaplaple pifoox\ne", false)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "$%apppleThe quick brown fox jumps over af$%apppleTheoxpple pie!zy app1lgs.", false)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "The qupickapple pitie!qupick brown fox jumps oapple piie!gs", false)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "fd", false)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "evHHello,applAp^pipeefavoritequickappleen", false)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "pitie!doigTs.", false)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "pitie!^pieefavoriteqckapple", false)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "appappapplApplepplAppl$%^piwor1d!eepie", false)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "My fadogs.vorite food is fish, even though it swims.", false)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus", false)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "pifoThe quick brown fox evenApplejumps over zy app1le pitie!dogTs.ox", false)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "appplejump pie... or is it?", false)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "Hellod, d!", false)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "appappapplApplepplAppl$%^piwor1d!ee", false)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "jumppitie!^pies", false)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "Apple pie", false)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "pitie!dog.pplx", false)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "ppitie!^pieeHello, wor1djump !favoritequickapple", false)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "apd!applepe pitie!", false)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "The quick brown fox jump app1 le pitie!dogso.", false)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "even!wd!", false)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "YIjGPAGiyb", false)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "appllAp^pipeefavoritequickapple pifoox\ne", false)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "Hello, wor1djuomp !", false)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "aaT", false)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "rbro", false)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "My favori$%apppletse food isle ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus", false)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "awor1djuomp! ", false)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "the quick brownpie.. foox jumps over the lazy dogspitie!dogs.", false)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "applApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\ne", false)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "$%apppleThe quick brown fox jumps over appple pie!zy app1lgs.", false)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "pitiee!^pieefavoritapple", false)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "piie!gs", false)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "Apppiltie!^piejumpe pitie!^pie", false)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "aaTeThe qupappe pitie!ick bropwn fox jump! app1le ppitie!sitie!dogs.pitie!dogs!.", false)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "swims.!s.", false)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "appplappple pie! e HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 ", false)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "apple pie... or .is it?", false)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "appplepitie!qupick pie! ", false)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "The quick brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.", false)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "jumspappfavoritejquickapplpitie!dogs.pitie!dogs!.eHHello,s", false)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "1le", false)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "pie.pitie!s..", false)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "applAp^pipeefavoox\ne", false)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "pitie!dogs.pitie!dogs!.", false)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "d!d1", false)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "eApple $%^pie", false)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "ppapplApple", false)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "eitie!^p^eick", false)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "ewd!favoriteqfavoripritie!dogsbrown!.teuickapple!", false)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "aqkuickyThe", false)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "TMy fadogs.vorite food is fish, even though it swims.", false)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "MyjThe", false)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "jThe quick brown fox jump,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "ppquickthoughiltie!^piejump", false)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "doguick", false)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "pitie!dogs.umThmpsp", false)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "pitie!dogs.ppitie!^pieefavoritequickapple", false)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "lapplx\ne", false)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "favoriprqkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!fooxitie!dogsbrown!.te", false)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "Applie pie", false)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "The quickpiifoox$%^piwor1d!e brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.", false)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "$%apppleThTThee quick brown fox jumps over af$%apppleTheoxpple pie!zy iapp1lgs.", false)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "RcRJCoSsej", false)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "appplappple pie! e HHello,applAp^pbTrownipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 ", false)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "pietijjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpuse!dogso.", false)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "qupickapple", false)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "Applet  $%appdgsppitie!dogs.pitie!ddogs!.le ppitie!^pie", false)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "favoripitie!dpie...pogs!.te", false)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "pitie!dogs.ppkitie!^pieefavoritequic$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.ple", false)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "ox$%^piwor1d!eapplx\ne", false)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s", false)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "ppip^tie!^pie", false)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "the quick brownpie.. foox jumps over the lazy dogspitie!dogs.piie!gs.brown", false)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "$%apppleTheck brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "rbo", false)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "pitile!^quTMyickoHello, wor1d!verfish,jThepiepi", false)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "$%apppleThecak", false)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "pit$^%^piwor1d!eie!^piieefavoritapple", false)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "the quick brownpie.. qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peickfoox jumps over the lazy dogspitie!dogs.", false)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "Apple $%appple ppii$%ae!^pie", false)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "pitie!dogs.fppitie!^pieefavoritequickapple", false)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "Apple pieappplepitie!qupiick pie! ", false)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "pitie!^piepefavoritapple", false)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "MeapeepleAppleleyey", false)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "brownpie..", false)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "apeepleApple $%appple ppquiappple pie!  it?", false)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "hquickthough", false)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "dapplApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\neick", false)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "appplejump", false)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "REVTbqcIZ", false)
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "ipit!ie!", false)
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "jTh e quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "the", false)
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "aThe quick brown fox juppiltie!^piejumpmp app1equswims.!ickkle pitie!dogso.pplx\ne", false)
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "pitie!dogHHello,d dMy favori$%apppletse f$%apppleThTTheeood is fish,jThe even though it swims.!s.", false)
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "apple pie... pitie!dogTs.oxr .is it?", false)
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "qupicekapple", false)
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "pitie!^pieefav$%^poiwor1d!ieoritapple", false)
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitieppiltie!^pie!dogs!.", false)
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "piitie!dogs.ple", false)
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "ox$MeapeepleAppleleyy%dgse^piwor1d!e", false)
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "piieewor1d!!", false)
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "appljThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s pitie!", false)
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "ApEuple $%a ppple ppiltie!^pie", false)
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "swims.!.", false)
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "pitie!dogHHello,d dMy favori$%apppletse food i$%apppleThecaks fish,jThe even though it swims.!s.", false)
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "Hello,  d!", false)
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "pitie!dogs.ppitie!^pieeifavoritequickapple", false)
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "The quick brown fox jumps over apppp1le pitie!dogs.", false)
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "qucqqk", false)
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "pitie!^pieefavoritequicMyykapple", false)
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "Apple $%e^pieThe quick brown fox jumps over zy app1le pis.", false)
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "applApple $le pitiepppie...ple pifoox\ne", false)
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "appppple1le pitie!", false)
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "pitie!dogs.pepitie!^pieefavoritequickapple", false)
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "hhox$%^piwor1d!eapplx", false)
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "le", false)
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "Hello, wor1!djuomp !", false)
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "pitiegs.umThe", false)
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "appleApplepie... $%appple ppiltie!^piejump pie.. or is it?", false)
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "Apple $%appple ppipitie!^pie", false)
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "jusmps", false)
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "ppitie!sitie!dogs.pitie!dogs!.", false)
    puts "ok 998 HEP_OK_TOKEN"
  end
end
