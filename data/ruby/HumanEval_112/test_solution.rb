require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, deleted, expected)
      got = reverse_delete(s, deleted)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "abcde", "ae", ["bcd", false])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "abcdef", "b", ["acdef", false])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "abcdedcba", "ab", ["cdedc", true])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "dwik", "w", ["dik", false])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "a", "a", ["", true])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "abcdedcba", "", ["abcdedcba", true])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "abcdedcba", "v", ["abcdedcba", true])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "vabba", "v", ["abba", true])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "mamma", "mia", ["", true])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "racecar", "ace", ["rr", true])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "level", "ve", ["ll", true])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "noon", "on", ["", true])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "abcba", "bc", ["aa", true])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "kayak", "ka", ["y", true])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "deified", "de", ["ifi", true])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "radar", "ad", ["rr", true])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "tenet", "ne", ["tt", true])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "reviver", "er", ["viv", true])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "refer", "fe", ["rr", true])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "non", "on", ["", true])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "abcba", "ne", ["abcba", true])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "radar", "a", ["rdr", true])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "vee", "ve", ["", true])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "ave", "ve", ["a", true])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "level", "ave", ["ll", true])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "ve", "ve", ["", true])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "er", "ervee", ["", true])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "bc", "ervee", ["bc", false])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "noon", "ve", ["noon", true])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "ve", "v", ["e", true])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "", "ve", ["", true])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "deified", "ne", ["difid", true])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "WqHkuRXIf", "WqHkuRXIf", ["", true])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "ervee", "vrefere", ["", true])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "vnonrefere", "ve", ["nonrfr", false])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "nooon", "noon", ["", true])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "vrevivere", "ve", ["rir", true])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "racecar", "racecar", ["", true])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "ratcetenetcar", "racetenetcar", ["", true])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "deified", "deifiedracecar", ["", true])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "vnonrefere", "v", ["nonrefere", false])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "er", "e", ["r", true])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "noonoa", "noona", ["", true])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "ve", "WqHkuRXIf", ["ve", false])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "racetenetcar", "racetenetcar", ["", true])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "", "e", ["", true])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "tenet", "tenet", ["", true])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "vreviveere", "vrevivere", ["", true])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "tenet", "radar", ["tenet", true])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "racecar", "deace", ["rr", true])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "refer", "er", ["f", true])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "racecar", "vrevivere", ["acca", true])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "dei", "deified", ["", true])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "re", "rer", ["", true])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "vnonvreviveererefere", "v", ["nonreieererefere", false])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "accce", "acce", ["", true])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "vnoone", "v", ["noone", false])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "deifiedve", "deified", ["v", true])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "noner", "ervee", ["non", true])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "refer", "vfe", ["rr", true])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "refer", "vnonvreviveererefere", ["", true])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "deifeied", "deified", ["", true])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "racet", "racetenetcar", ["", true])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "abcba", "abcba", ["", true])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "radar", "", ["radar", true])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "refer", "refer", ["", true])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "", "", ["", true])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "vnoone", "xUJIA", ["vnoone", false])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "onooon", "nooon", ["", true])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "tdetenet", "tenet", ["d", true])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "ve", "WqHXIf", ["ve", false])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "dveeifieacced", "dveeified", ["acc", false])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "tenetvnonvreviveererefere", "tenet", ["vovrvivrrfr", false])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "dedi", "e", ["ddi", false])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "dedi", "dedi", ["", true])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "r", "reviver", ["", true])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "referr", "refer", ["", true])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "kaonyak", "kayak", ["on", false])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "radarr", "radar", ["", true])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "tdetenet", "ve", ["tdtnt", false])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "reviver", "de", ["rvivr", true])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "radarr", "radarr", ["", true])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "non", "non", ["", true])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "raderveenar", "deifiedracecara", ["vn", false])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "dei", "ne", ["di", false])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "racetenvfeetcar", "racetenettcar", ["vf", false])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "ne", "", ["ne", false])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "avreviveerebcba", "bc", ["avreviveerea", false])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "erve", "ervee", ["", true])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "noxUJIAn", "non", ["xUJIA", false])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "racecar", "ne", ["raccar", true])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "vffe", "vfe", ["", true])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "bc", "bc", ["", true])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "e", "ee", ["", true])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "none", "vfe", ["non", true])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "vnonreeferrer", "v", ["nonreeferrer", false])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "onooon", "onooon", ["", true])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "raderveenar", "raderveenar", ["", true])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "ve", "eve", ["", true])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "nonnon", "nonnon", ["", true])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "raderveenar", "ve", ["radrnar", false])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "vee", "vee", ["", true])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "lelvel", "ave", ["lll", true])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "vededie", "vee", ["ddi", false])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "raceetenvfeetcar", "", ["raceetenvfeetcar", false])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "refer", "fee", ["rr", true])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "acreferrcce", "accce", ["rfrr", false])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "racetenvftcar", "noxUJIAn", ["racetevftcar", false])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "dde", "deified", ["", true])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "racecar", "aei", ["rccr", true])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "kayak", "xyz", ["kaak", true])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "madam", "ab", ["mdm", true])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "rotator", "z", ["rotator", true])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "tattarrattat", "bcdfghjklmnpqvwxyz", ["tattarrattat", true])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "abcedeba", "aceb", ["d", true])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "level", "ev", ["ll", true])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "racecar", "a", ["rcecr", true])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "rotator", "t", ["roaor", true])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "asymmetrical", "lme", ["asytrica", false])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "asymmetr", "asymmetrical", ["", true])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "mmadam", "ab", ["mmdm", false])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "lme", "lme", ["", true])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "aceb", "lme", ["acb", false])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "kayak", "lme", ["kayak", true])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "racecaeir", "racecaeir", ["", true])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "abcedeba", "abcedeba", ["", true])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "t", "t", ["", true])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "xyz", "xyz", ["", true])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "racecar", "raccecar", ["", true])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "racecaeir", "t", ["racecaeir", false])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "kkayk", "xyz", ["kkak", false])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "mmadadm", "mmaadam", ["", true])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "kayakaceb", "abcedeba", ["kyk", true])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "mmadadm", "dmmaadam", ["", true])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "racecaeir", "racmadamecaeir", ["", true])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "lme", "a", ["lme", false])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "mmadadm", "bcdfghjklmnpqvwxyz", ["aa", true])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "rotator", "asymmetr", ["oo", true])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "kayak", "ev", ["kayak", true])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "madam", "aab", ["mdm", true])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "racecaeir", "ev", ["raccair", false])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "mmadaaeim", "dmmaadam", ["ei", false])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "aab", "asymmetrical", ["b", true])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "kayak", "racmadamecaeir", ["kyk", true])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "ammadadm", "mmadadm", ["", true])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "asymmetrical", "lmme", ["asytrica", false])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "kayakasymmetr", "kayak", ["smmetr", false])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "t", "xxyz", ["t", true])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "aei", "mmaadam", ["ei", false])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "bcdfghjklmnpqvqwxyz", "mmadadm", ["bcfghjklnpqvqwxyz", false])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "bcdfghraccecarjklmnpqvkkaykwxyz", "bcdfghjklmnpqvwxyz", ["raeara", false])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "adm", "mmaadam", ["", true])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "madbcdfghraccecarjklmnpqvkkaykwxyzam", "madam", ["bcfghrccecrjklnpqvkkykwxyz", false])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "kaadmyak", "xyz", ["kaadmak", false])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "aceb", "aceb", ["", true])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "rotrator", "rotrator", ["", true])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "bcdfghjklmnpqvwxyz", "ev", ["bcdfghjklmnpqwxyz", false])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "ab", "ab", ["", true])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwxyz", ["", true])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "tattarrattat", "xxyz", ["tattarrattat", true])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "racecar", "", ["racecar", true])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "elevelv", "ev", ["ll", true])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "ev", "ev", ["", true])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "racecaeir", "rotator", ["cecei", false])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "mmaadam", "mdam", ["", true])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "asymmetrical", "bcdfghraccecarjklmnpqvkkaykwxyz", ["sti", false])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "kayakaceb", "", ["kayakaceb", false])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "rotrator", "ab", ["rotrtor", true])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "elevzelv", "emadbcdfghraccecarjklmnpqvkkaykwxyzamv", ["", true])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "racecar", "racecear", ["", true])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "mmaddadm", "mmadadm", ["", true])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "tattarrattat", "mdam", ["tttrrttt", true])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "madbcdfghraccecarjklmnpqvkkaykwxyzam", "maraceceardam", ["bfghjklnpqvkkykwxyz", false])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "madam", "acebb", ["mdm", true])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "bcdfghjklmnpqvqwxyz", "eacebbv", ["dfghjklmnpqqwxyz", false])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "lme", "xyz", ["lme", false])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "tattarrattat", "mddmam", ["tttrrttt", true])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "ammadadme", "ev", ["ammadadm", false])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "t", "xadmxzyz", ["t", true])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "rotator", "racecear", ["otto", true])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "kaadmyak", "kaadmyak", ["", true])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "abcedeba", "a", ["bcedeb", false])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "bcdfqvwxyz", "bcdfghjklmnpqvwxyz", ["", true])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "madam", "elevzelv", ["madam", true])
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "abceadmdeba", "abceadmdeba", ["", true])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "mmadadm", "mmadadm", ["", true])
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "kayak", "lmxxyz", ["kaak", true])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "abctattarrattatedeba", "abcedeba", ["tttrrttt", true])
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "racecaeir", "xadmxzyz", ["rceceir", false])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "kayaak", "lmemmadam", ["kyk", true])
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "ammadadm", "madam", ["", true])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "kayakaceb", "mmadadm", ["kykceb", false])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "asymmetrical", "l", ["asymmetrica", false])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "mmadadm", "rotrator", ["mmddm", false])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "bcdfghraccecarjklmmnpqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", ["", true])
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "maraceceardam", "racecear", ["mdm", true])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "asymmetrical", "asymmetrical", ["", true])
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwxz", ["y", true])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "tattarrattaasymmetricalt", "xxyz", ["tattarrattaasmmetricalt", false])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "xadmxzyz", "lmemmadam", ["xxzyz", false])
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "dmmaaeacebbvdam", "mmadaaeim", ["cbbv", false])
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "raceccear", "racecear", ["", true])
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "raccecar", "a", ["rccecr", false])
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "asymmetr", "asymmetr", ["", true])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "aab", "racecarab", ["", true])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "kkayk", "tattarrattat", ["kkyk", false])
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "racecaeir", "racmadameceaeir", ["", true])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "kayak", "lmemmadam", ["kyk", true])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "bcdfghraccecakrjklmnpqvkkaykwxyz", "adm", ["bcfghrcceckrjklnpqvkkykwxyz", false])
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "elevzelv", "xxyz", ["elevelv", false])
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "bcdfghraccecarjklmmnpqvkkaykwxyz", "mdam", ["bcfghrccecrjklnpqvkkykwxyz", false])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "mddmam", "bcdfghjklmnpqasymmetricalvwxyz", ["", true])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "bcdfqvwxyz", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["", true])
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "teacebbvattarrraattat", "tattarraattat", ["ecebbv", false])
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "maraceceardam", "maraceceaarda", ["", true])
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "xylmxxyzz", "lme", ["xyxxyzz", false])
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "asytr", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["s", true])
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "madam", ["bcfghrccecrjklnpqvkkkykwxyz", false])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "bcdfghraccecarjklmanpqvkkaykwxyzxyz", "bcdfghraccecarjklmnpqvkkaykwxyzxyz", ["", true])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "racecaeir", "", ["racecaeir", false])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "asymmetrical", "teacebbvattarrraattat", ["symmil", false])
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "xxyz", "abcedeba", ["xxyz", false])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "ammadadm", "maraceceaarda", ["", true])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "racaecaeir", "racmadameceaeir", ["", true])
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "asytrmmadam", "ab", ["sytrmmdm", false])
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "rotrator", "kayaak", ["rotrtor", true])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "rotrr", "rotraatasymmetrr", ["", true])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "racecear", "bcdfghraccecarjklmnpqvkkaykwxyz", ["", true])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "tattarrakayakasymmetrttat", ["bcdfghcccjlnpqvwxz", false])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "racmadameceaeabcedebair", "racmadameceaeir", ["bb", true])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "tattarrattat", "bcdfghjlmnpqvwxyz", ["tattarrattat", true])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "abcedebaxxyzxadmxzyz", "abcedebaxadmxzyz", ["", true])
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "abcedebaxxyzxadmxzyz", "racmadameceaeir", ["bbxxyzxxzyz", false])
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "eccecar", "madbcdfghraccecarjklmnpqvkkkaykwxyzam", ["", true])
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "asymmetr", "mdam", ["syetr", false])
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "lmxxyz", "bcdfghjklmnpqvqwxz", ["y", true])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "t", "tt", ["", true])
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "tattarrammaddadmttat", "tattarrattat", ["mmdddm", false])
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "asymmetr", "aceb", ["symmtr", false])
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "kayakaceb", "abcedceba", ["kyk", true])
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "kaadmyak", "madbcdfghraccecarjklmnpqvkkkaykwxyzam", ["", true])
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "elevze", "xxyrotator", ["elevze", false])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "xxyz", "ab", ["xxyz", false])
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "ammadadm", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["", true])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "ledmmaadamvel", "level", ["dmmaadam", false])
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "xadmxzyz", "bcdfghraccecarjklmnpqvkkaykwxyzxyz", ["", true])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "rotat", "rotator", ["", true])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "eelevze", "lmemmadam", ["vz", false])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "xadmxzy", "xadmxzyz", ["", true])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "l", "tattarrattat", ["l", true])
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "ab", "lme", ["ab", false])
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "tattarrattammadadmat", "tattarrattat", ["mmddm", false])
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "elevzelv", "elevzelv", ["", true])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "kayakaceb", "mmadmmadadmadm", ["kykceb", false])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "tattarrattat", "abcedeba", ["tttrrttt", true])
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "mdam", "t", ["mdam", false])
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "eteacebbvattarrraattatv", "eteacebbvattarrradmmaadamattatv", ["", true])
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "racmaeteacebbvattarrraattatvdebair", "racmadameceaeabcedebair", ["tvtttttv", false])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "kmmadaaeimk", "xyz", ["kmmadaaeimk", false])
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "mmaddadm", "eteacebbvattarrradmmaadamattatv", ["", true])
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "lmme", "mamadadm", ["le", false])
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "asymttical", "asymttical", ["", true])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "eelevzelv", "eelevzelv", ["", true])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "racmadameceaeir", "lmemmadam", ["rccir", false])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "racecr", "ammadaadm", ["rcecr", true])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racmadameceaeir", ["btttttsytltb", false])
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "kaadmyak", "kaadmak", ["y", true])
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "mmadam", "batattarrammaddadmttatb", ["", true])
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "mdam", "xxyz", ["mdam", false])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "mmaasymmetrdadkmmadaaeimk", "mmmadadm", ["syetrkeik", false])
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "kayamamadadmk", "xyz", ["kaamamadadmk", false])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "asytrmmadam", "adm", ["sytr", false])
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "ammadadm", "tattarrattartbcdfghraccdecarjklmmnpz", ["", true])
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "mmaadamm", "mmaadamm", ["", true])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "xxydmmaaeacebbvdamz", "xxyz", ["dmmaaeacebbvdam", false])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "eteacebbvattarrraattatv", "eteacebbvattarrradmmaadamaelevzettatv", ["", true])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "racecea", "racecear", ["", true])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "kkayk", "xyracecarz", ["kkk", true])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "lmem", "lmemmadam", ["", true])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "asytrmmadam", "tattarrammaddadmttat", ["sy", false])
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "dmmmmaadamam", "dmmaadam", ["", true])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "racrecaeeir", "racrecaeir", ["", true])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "abcedebaxadmxzyz", "mmaadam", ["bceebxxzyz", false])
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "racecarab", "", ["racecarab", false])
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "mdam", "ledmmaadamvel", ["", true])
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "aceracecarabbb", "acebb", ["rr", true])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "acbcdfghjklmnpqvqwxyzeb", "aceb", ["dfghjklmnpqvqwxyz", false])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "raccecar", "raccecar", ["", true])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "mdam", "asymttical", ["d", true])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "mmadadm", "lmemmadam", ["", true])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "eteacebbvattarrradmmaadamattatv", "abcedeba", ["tvttrrrmmmtttv", false])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "ace", "asymmetr", ["c", true])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "tattrotrrarrakayakasymmetrttat", ["bcdfghcccjlnpqvwxz", false])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "abceadmdeba", "ev", ["abcadmdba", false])
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "", "xxyz", ["", true])
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "kaadmak", "raccecar", ["kdmk", false])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "ammadalmxxyz", "abcedceba", ["mmlmxxyz", false])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "mmadadm", "mmaadadm", ["", true])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "acracecare", "asymmetr", ["ccc", true])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "asymmrical", "lme", ["asyrica", false])
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "ammadalmxxyz", "kayakaceb", ["mmdlmxxz", false])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "asymmetrical", "lmee", ["asytrica", false])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "abctattrtrattatedeba", "abcedeba", ["tttrtrttt", true])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "kayamkamadadmk", "xyz", ["kaamkamadadmk", false])
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "abcedebaxxyzxadmxzyz", "tattarraattat", ["bcedebxxyzxdmxzyz", false])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "level", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["", true])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "lmee", "lmee", ["", true])
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "asytrmmadam", "lmxxyz", ["astrada", false])
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "asymmetriabcedebaxxyzxadmxzyzl", "", ["asymmetriabcedebaxxyzxadmxzyzl", false])
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "lmee", "xyz", ["lmee", false])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "asymtr", "mdaxadmxzyzm", ["str", false])
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "eelevlevelzelv", "eelevzzelv", ["", true])
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "rrotrator", "ammmadaadmmdam", ["rrotrtor", false])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "ledmmaadamvel", "ll", ["edmmaadamve", false])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "acebb", "kayakattceb", ["", true])
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "lmee", "eteacebbvattarrradmmaadamattatv", ["l", true])
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "abcedaeba", "tattarrattat", ["bcedeb", false])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "lme", "xxyrotator", ["lme", false])
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "bcdfghjklmnpqvwxyz", "lmeeev", ["bcdfghjknpqwxyz", false])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "lmme", "asymtticaldadm", ["e", true])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "asymdaxadmxzyzmtrmmadam", "asytrmmadam", ["xxzz", false])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "lmme", "abcedeba", ["lmm", false])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "mmadam", "madam", ["", true])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "acracecare", "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv", ["", true])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "racmmaddadmmadameceaeir", "racmadameceaeir", ["", true])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "levevl", "ledmmaadamvel", ["", true])
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "tattrarrattat", "racecea", ["tttttt", true])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "xxx", "xxyz", ["", true])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "tattarrattat", "abcedaeba", ["tttrrttt", true])
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "teacebbvattarrraattat", "xyracecarz", ["tbbvttttt", false])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwabxyz", ["", true])
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "abceadmacebdeba", "abceadmdeba", ["", true])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "kkaadmyak", "madbcdfghraccecarjklmnpqvkaykwxyzam", ["", true])
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "xxyzlmemmadam", "abccedeba", ["xxyzlmmmm", false])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "kayakasymmetr", "a", ["kyksymmetr", false])
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "mddmam", "tattarrattat", ["mddmm", false])
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv", "acracecare", ["mdbdfghjklmnpqvkkykwlmmxyzmv", false])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "eteacebbvattarrraattabatattarrammaddadmttatbtv", "eteacebbvattarrradmmaadamattatv", ["", true])
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "abcezadmdeba", "rotator", ["bcezdmdeb", false])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "lmemmadam", "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", ["", true])
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "t", "lmemmadam", ["t", true])
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "lme", "ledmmaadamvel", ["", true])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam", "acracecare", ["mdbdfghjklmnpqvkkykwlmmxyzmsytmmdm", false])
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racecea", ["mdmbtttttsymmtiltdbi", false])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "ammadaadm", "rotator", ["mmddm", false])
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "mddam", "asymtticaxyzl", ["dd", true])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "lmme", "lme", ["", true])
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "asymtdticaldadm", "asyimtticaldadm", ["", true])
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "asyimtticaldadm", "asyimtticaldadm", ["", true])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "lmee", "ledmmaadamvel", ["", true])
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "mamadadm", "mmaasymmetrdadkmmadaaeimk", ["", true])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "asymmetriabcedebaxxyzxadmxzyzl", "asymmetriabcedebaxxyzxadmxzyzl", ["", true])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "racecarab", "racecarab", ["", true])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "ledmmaadamvel", "leve", ["dmmaadam", false])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "rotator", "rotator", ["", true])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "rrotrator", "lme", ["rrotrator", false])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "asyimtticaldadm", "a", ["syimtticlddm", false])
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "xxyzlmemmadam", "rotator", ["xxyzlmemmdm", false])
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "ma", "madam", ["", true])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "elevze", "xxyraceceartor", ["lvz", false])
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "bcdfghjklmnpqvqwxyz", "emamadadmacebbv", ["fghjklnpqqwxyz", false])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "reteacebbvattarrradmmaadamattatvotrator", "rotrator", ["eecebbvdmmdmv", false])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "abcedaeba", ["mfghrrjklmnpqvkkykwxyzm", false])
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "raceckayakaceb", "abcedceba", ["rkyk", false])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "mmdam", "mdam", ["", true])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "mamadaeacebbv", "mmaasymmetrdadkmmadaaeimk", ["cbbv", false])
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "abcdeba", "abcedeba", ["", true])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "adm", "tattarrammaddadmttat", ["", true])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "lmem", "raceckayakaceb", ["lmm", false])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "xxyraceceartor", ["bdfghjklmmnpqvkkkwz", false])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "madbcdfghracabcdebaadmcecnarjklmnpqvkaykwxyzam", "madbcdfghracabcdebaadmbcdfghjklmnpqvwxyzcecarjklmnpqvkaykwxyzam", ["", true])
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "abcdeba", "racecaeir", ["bdb", true])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "maeccecardmam", "acebb", ["mrdmm", false])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "kaadmyak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", ["", true])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "asymmetr", "lmxxyz", ["asetr", false])
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "ammadalmxxyz", "abcedcracmadameceaeabtattarrattaasymmetricaltcedebaira", ["xxz", false])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam", "mmaadam", ["bcecrceceebtttrrttsyetricltceebir", false])
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "mddmamyz", "xyz", ["mddmam", false])
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "tattrarrattat", "xymxxyzz", ["tattrarrattat", false])
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "ammadalmxxyz", "ammadalmxxyz", ["", true])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "asytrmmadam", "asytrmmadam", ["", true])
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "y", ["madbcdfghraccecarjklmnpqvkkkakwxzam", false])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "elerotratore", "tattarrattammadadmat", ["eleooe", false])
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racmadameceaeabtattarrattaasymmetricaltcedebair", ["", true])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "racecar", "asymmrical", ["e", true])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "lme", "xadmxzyz", ["le", false])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "asymmmetr", "asymmetr", ["", true])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam", "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairasymmetram", ["", true])
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "abctattrtrattatedeba", "tt", ["abcarraaedeba", false])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "bcdfghjklmnpqvqwxyz", "batattarrammaddadmttatb", ["cfghjklnpqvqwxyz", false])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "mddam", "bcdfghjlmnpqvwxyz", ["a", true])
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "racecar", "rtattarrattaasymmetricaltacecear", ["", true])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "tattrarrattat", "racecekayakaceb", ["tttttt", true])
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "adm", "tattarrammaddadmtatat", ["", true])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "xylmxxyzz", "lmme", ["xyxxyzz", false])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "ledmmaadamvel", "racecekayakaceb", ["ldmmdmvl", false])
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "eelevzzelv", "rtattarrattaasymmetricaltacecear", ["vzzv", true])
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "dmmaadam", ["bcfghrccecrjklnpqvkkykwxyzxyz", false])
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "ammadadm", "maraceceaardra", ["", true])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "kaadmak", ["bcfghrccecrjlnpqvywxyzbceeb", false])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "eelevlevelzelv", "racecr", ["lvlvlzlv", false])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "mmadmmadadmadm", "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", ["", true])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "ll", "ev", ["ll", true])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "teacebbvattarrraattat", "elevze", ["tacbbattarrraattat", false])
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "rrotrator", "rrotrator", ["", true])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "ll", "vev", ["ll", true])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "emamadadmacebbv", "elelvze", ["mamadadmacbb", false])
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "kkaadmyak", "xyz", ["kkaadmak", false])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "tattarrattaasymmetricalt", "tattarrattaasymmetricalt", ["", true])
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "lmacebraccecarbe", "lme", ["acbracccarb", false])
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "mmlme", "mlme", ["", true])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "rotrr", "aa", ["rotrr", false])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "kaayakasymmetr", "kayakasymmetr", ["", true])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "xylmxxyzzz", "xylmxxyzz", ["", true])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "kkakyk", "kkayk", ["", true])
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "abcezadmdeba", "adm", ["bcezeb", false])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "ma", "lmxxyz", ["a", true])
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "eteacebbvattarrraattatv", "eteacebbvattarrmaadamattatv", ["", true])
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "bcdfghjklmnpqvqwxz", "bcdfghjklmnpqvqwxyz", ["", true])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "ical", "asymmettrical", ["", true])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "kayakattceb", "acebbb", ["kyktt", false])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "asymtdticaldadm", "rotat", ["symdiclddm", false])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "arelerotratoresymmetr", "asymmetr", ["loo", false])
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "ev", "evlmacebraccecarbe", ["", true])
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "aa", ["tttrrttrtbcdfghrccecrjklmmnpqvkkykwxyz", false])
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "abcedeceba", "abcedceba", ["", true])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "rotatr", "rotar", ["", true])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "mmaddadm", "abcezadmdeba", ["", true])
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "lmee", "raceecarab", ["lm", false])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "kkaykmddmam", "eabcedcebav", ["kkykmmm", false])
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "bcdfghraccecarjklmnpaqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", ["", true])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "t", "", ["t", true])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "asymtdticaldadm", "asymtdtticaldadm", ["", true])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "lmmlmeme", "lme", ["", true])
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "rotraatasymmetrr", "abcedcracmadamece", ["ottsyt", false])
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "tattkaayakasymmetrarrattat", "abcedeba", ["tttkyksymmtrrrttt", false])
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "kayakasymmetr", "kayaammadadmk", ["setr", false])
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "kkaakdmyak", "bcdfghraccecarjklmnpqvkkaykwxyz", ["", true])
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", "abcedebaxxyzxadmxzyz", ["fghrrjklnpqvkkkw", false])
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "teacebbvattarrraattat", "teacebbvattarrraattat", ["", true])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "eteacebbvattarrraattatv", "eteacebbvkaadmyakattarrradmmaadamv", ["", true])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "abdcedeba", "abcedeba", ["", true])
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "lmeacebe", "asymmetrical", ["b", true])
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "asymmetr", "asymmetrtattarrattaasymmetricaltacecearriabcedebaxxyzxadmxzyzl", ["", true])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "kaadmadmyak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", ["", true])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "t", "xxxyz", ["t", true])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "mddmam", "atattarrattat", ["mddmm", false])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "raacecar", "racecar", ["", true])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "abcedceba", "abcedceba", ["", true])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "kaadmadmyak", "asymmetr", ["kddk", true])
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "dmmaaelerotratoreadam", "dmmaaelerotratoreadam", ["", true])
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "abcedeba", "rrotratracecarabor", ["d", true])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "raccecar", "bcdfghraccecarjklmmnpqvkkaykwx", ["", true])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "mrrotratormaadam", "lmxxyz", ["rrotratoraada", false])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "raceckayakaceb", "asymdaxadmxzyzmtrmmadam", ["ceckkceb", false])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", ["", true])
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "elerotratore", "abcedebaxadmxzyz", ["lrotrtor", false])
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "mmaddadm", "xyz", ["mmaddadm", false])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "racecaeir", "ttemadbcdfghraccecarjklmnpqvkkaykwlmmexyzv", ["i", true])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "tattarraattat", "tattarraattat", ["", true])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "aa", "lmmlmeme", ["aa", true])
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "racracecrecaeir", "lmeeev", ["racraccrcair", false])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "kaadkmyak", "rotalmeetxyz", ["kdkk", false])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "raceckayakaceb", "eteacebbvkaadmyakattarrradmmaadamv", ["", true])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "kkaykmddmam", ["bcfghrccecrjlnpqvwxzbceeb", false])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "z", "racmadameceaeir", ["z", true])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "madbcdfghraccecarjm", "kaaadmyak", ["bcfghrccecrj", false])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "mmlmtattaammadadmrrattate", "mmlmtattarrattate", ["dd", true])
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "madbcdfghraccecarjklmasymmetricalnpqvkkaykwxyzam", "madbcdfghraccecarjklmnpqvkkaykwxyzam", ["sti", false])
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "maraceceardam", "mmlme", ["araccarda", false])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "ammdadadm", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["", true])
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "mddraceceaam", "asymtticaxyzl", ["ddree", false])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "dmmaadam", "mmadam", ["", true])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "asymdaxadmxzyzmtrmmadam", "abcezadmdeba", ["syxxytr", false])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "kayaameteacebbvattarrmaadamattatvmadadmk", "kayaammadadmk", ["etecebbvttrrtttv", false])
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "racecear", "racece", ["", true])
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "racmadamecaeir", "bcdfghraccecarjklmmnpqvkkaykwxyz", ["i", true])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "xyz", "yxyz", ["", true])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "tattarratttat", "xymxxyzz", ["tattarratttat", false])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "maceddam", "raacecar", ["mddm", true])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "aacbebbb", "acebbb", ["", true])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "mmlmtattaammadadmrrattate", "lmxxyz", ["tattaaadadrrattate", false])
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "t", "racrecaeeir", ["t", true])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "raacecar", "ammadalmxxyz", ["rcecr", true])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "tattararattammadadmat", "elerotratore", ["mmddm", false])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "tattrotrrarrakayakasymmetrttat", "tattarrammaddadmttat", ["okyksye", false])
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "teacebbvattarrraattat", "taraceckayakacebttarraattat", ["v", true])
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "kayak", "elevelv", ["kayak", true])
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "racmadameceaeir", "mmaadamm", ["rceceeir", false])
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "mdm", "mdm", ["", true])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "racmmaddadmmadameceaeir", "abcedceba", ["rmmmmmir", false])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "asytrmlevelmadam", "adm", ["sytrlevel", false])
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "abcattateba", "abceadmdtattarraattateba", ["", true])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "eelevlevelzzeelv", "eelevlevelzeelv", ["", true])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "emadbcdfdghracczecarjklmnpqvkkaykwlmmexyzamv", "acracecare", ["mdbdfdghzjklmnpqvkkykwlmmxyzmv", false])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "asymmetriabcedebaxxyzxadmxzyzl", "ev", ["asymmtriabcdbaxxyzxadmxzyzl", false])
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "bcdfghjlmnpqvwxyz", "abcdeba", ["fghjlmnpqvwxyz", false])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "asymmetriabcedebaxxyzxadmxzyzl", "acracecareev", ["symmtibdbxxyzxdmxzyzl", false])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "abceadmdebbcdfghjklmnpqvwxyza", "abceadmdeba", ["fghjklnpqvwxyz", false])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam", "bcdfghjklmnpqvwxyz", ["earaearaeaastraa", false])
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "ammadayz", "ammadalmxxyz", ["", true])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "bcdfdqvwxyz", "bcdfqvwxeccecaryz", ["", true])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "atattarrattat", "mmaddadm", ["tttrrttt", true])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "racmadamecaeir", "bcdfghraccecarjklmmnpqvkkaytattarrakayakasymmetrttatkwxyz", ["i", true])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "tt", "racrecaeeir", ["tt", true])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "kayakaaceb", "kayakaaceb", ["", true])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "rrotrator", "ma", ["rrotrtor", false])
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "bcdfghfjklmnpqvqwabxyz", "bcdfghjklmnpqvqwxyz", ["a", true])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "eteacebbvattdmmaadamattatvkaadmyaceak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", ["", true])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "kayaracecarameteacebbvattarrmaadamattatvmadadmk", "kayaammadadmk", ["rcecretecebbvttrrtttv", false])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "lmbcdfghraccecakrjklmnpqvkkaykwxyze", "asymmetrical", ["bdfghkjknpqvkkkwxz", false])
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "y", "aab", ["y", true])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "lmeeev", "lmeeev", ["", true])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "abceadmdebaaba", "ev", ["abcadmdbaaba", false])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "raabcedebaxxyzxadmxzyzcecaeir", "racecaeir", ["bdbxxyzxdmxzyz", false])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "racracecrecaeir", "bcdfgasymtticaldadmhjklmnpqvwxyz", ["rrereer", false])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "asymtticaldadm", "raceccear", ["symttilddm", false])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "mmaadam", "mmaadaam", ["", true])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "bcdfghraccecakrjklmnpqvkkaykwxyz", "admxymxxyzz", ["bcfghrcceckrjklnpqvkkkw", false])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "tattarraattat", "lme", ["tattarraattat", false])
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "abcezadmdeba", "l", ["abcezadmdeba", false])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "mddam", "mddam", ["", true])
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "bcdfghraccecarjklmnpqvkkaykwxrotatoryz", "xxyraceceartor", ["bdfghjklmnpqvkkkwz", false])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "tattarrammaddadmtatat", "dmmaadam", ["tttrrttt", true])
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "maraceceardam", "maracecekayaracecarameteacebbvattarrmaadamattatvmadadmkaarda", ["", true])
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "pqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", ["", true])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "abcedebaxxyzxadmxzyz", "tattarraatatat", ["bcedebxxyzxdmxzyz", false])
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "ba", "mmadadm", ["b", true])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "kaayakasymmetr", "", ["kaayakasymmetr", false])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "asymmettricammadalmxxyzal", "abcedebaxadmxzyz", ["sttrill", false])
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "reaeir", "lmemmadam", ["rir", true])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "asymdaxadmxzyzmtrmmadam", "aab", ["symdxdmxzyzmtrmmdm", false])
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "racceecar", "bcdfghracceckwx", ["", true])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "mdam", "tattarrattat", ["mdm", true])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "eteacebbvattarrradmmaadamattatv", "dabcedeba", ["tvttrrrmmmtttv", false])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "bcdfghjklmnpqvqwxyz", "tattarrakayakasymmetrttat", ["bcdfghjlnpqvqwxz", false])
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "asymemexxydmmaaeacebbvdamzr", "asymmetr", ["xxdcbbvdz", false])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar", "rtattarrattaasymmetricaltar", ["dbdfghjknpqvkkkwxzbdbk", false])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "", "xadmxzyz", ["", true])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "kaadmak", "kaaadmak", ["", true])
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "xabcattatebayz", "xyz", ["abcattateba", false])
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "aracecaraba", "aa", ["rcecrb", false])
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "maraceceaardra", "maraceceaardra", ["", true])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "mmadim", "dmmaaeacebbvdam", ["i", true])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "mmadadm", "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", ["", true])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "mmaadaam", "bcdfghfjklmnpqvqwabxyz", ["", true])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "dmmmaadam", ["bcfghrccecrjklnpqvkkykwxyzxyz", false])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "kayamamadadmk", "kayakaceb", ["mmddm", false])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair", "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair", ["", true])
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "tattrarrattat", "racecmaeccecardmam", ["tttttt", true])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "ledmmaadamvebcdfqvwxeccecaryzl", "xadmxzyz", ["levebcfqvweccecrl", false])
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "abceadmdebbcdfghjklmnpqhvwxyza", "abceadmdeba", ["fghjklnpqhvwxyz", false])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "bcdfghfjklmnpqvqwabxyz", "bcdfghjklmnpqvvqwxyz", ["a", true])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "mmaadaam", "bcdfghklmnpqvqwabxyz", ["", true])
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "reacecaeir", "", ["reacecaeir", false])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "acbcdfghjklmnpqvqwxyzeb", "dmmaadam", ["cbcfghjklnpqvqwxyzeb", false])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "racecara", "racecarab", ["", true])
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "lmeeev", "eelevlevelzeelv", ["m", true])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "lmmemmadam", "lmemmadam", ["", true])
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "mmle", "mmlme", ["", true])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "asymmrical", "asymmrical", ["", true])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "kayaameteeacebbvattarrmaadamattatvmadadmk", "reaeir", ["kymtcbbvttmdmtttvmddmk", false])
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "emamadadmacebbv", "reaeirmmaddadm", ["cbbv", false])
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "asyimtticasymemexxydmmaaeacebbvdamzr", "asyimtticaldadm", ["eexxeebbvzr", false])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "admm", "tattarrammaddadmttat", ["", true])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "tattarrattartbcdfghraccekayakattcebcarjklmmnpqvkkaykwxyz", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", ["", true])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "asymmrical", "rtattarrattaasymmetricaltacemaceddamcear", ["", true])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "kyak", "llme", ["kyak", false])
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "mdam", "ll", ["mdam", false])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "lmemmamadam", "lmemmadam", ["", true])
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "abcedebaxxyzxadmxzyz", "tattarraatata", ["bcedebxxyzxdmxzyz", false])
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "abceadmdtattarraattateba", "asymmrical", ["beddtttttteb", false])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "mrotararaceceardam", "maraceceardam", ["ot", false])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "asytrmmadam", "atattarrattat", ["symmdm", false])
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "racceecar", "racecear", ["", true])
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "ammadamlmxz", "ammadalmxz", ["", true])
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "tattarraattat", "lm", ["tattarraattat", false])
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "asymtdticaldadm", "kmmadaaeimmk", ["syttcl", false])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "asymdaxadmxzyzmtrmmadaeteacebbvattdmmaadamattatvkaadmyaceak", "asymdaxadmxzyzmtrmmadam", ["eecebbvvkcek", false])
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "elevzvelv", "elevzvelv", ["", true])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "racmadamecaeir", "racmadamecaeir", ["", true])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "lmme", "asymttticaldadm", ["e", true])
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "abcedebaxadmlmeacebeyzxadmxzyz", "abcedebaxxyzxadmxzyz", ["l", true])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "el", "elevzelv", ["", true])
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "xxyrotator", "xxyrotator", ["", true])
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "abcedeba", "akaaadmyakceb", ["", true])
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "racmmaddadmmadameceaeirtattarraattat", "teacebbvattarrraattat", ["mmdddmmdmi", false])
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "asymttticaldadm", "racrecaeir", ["symtttlddm", false])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "asymtdtticaldadm", "asymtdtticaldadm", ["", true])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "lme", "abcedcracmadamece", ["l", true])
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", "abcedebaxxyzxbbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", ["", true])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "mdamyz", "abcedeba", ["mmyz", false])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "axymxxyzzsymdaxadmxzyzmtrmmadam", "asymdaxadmxzymzmtrmmadam", ["", true])
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "tearcebbvattarrraattat", "teacebbvattarrraattat", ["", true])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "abcedexbaxxyzxadmxzyz", "tattarasymtticaldadmata", ["beexbxxzxxzz", false])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "asymmrical", "mmlmtattaammadadmrrattate", ["syic", false])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "mdamm", "mdam", ["", true])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "ammdadadm", "tattarrattartbcdqvkkaykwxyz", ["mmm", true])
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "rrokaayakasymmetrtor", "aeai", ["rrokyksymmtrtor", false])
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "abcezadmdeba", "abcezadmdeba", ["", true])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "asymmettrical", "mmaadam", ["syettricl", false])
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "mledmmaadamvebcdfqvwxeccecaryzleardam", "mledmmaadamvebcdfqvwxeccecaryzleardam", ["", true])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "kkaykmddmam", "rotrator", ["kkykmddmm", false])
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "bcdfghjklmnpqvqwxasymmricalyz", "eacebbv", ["dfghjklmnpqqwxsymmrilyz", false])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "racceecar", "bcdfghrakcceckwx", ["", true])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "mledmmaadamvebcdfqvwxeccecaryzleardam", "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar", ["", true])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "kayakackaayakasymmetreb", "abcedceba", ["kykkyksymmtr", false])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "reaeirmmaddadm", "reaeirmmaddadm", ["", true])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "tattarrakayakasymmetrttat", "tattarrakayakasymmetrttat", ["", true])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "elevlv", "elevlv", ["", true])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "tattarraaattat", "acracecareev", ["tttttt", true])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "raceecarab", "raceecarab", ["", true])
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "xadmxzyz", "kaaadmyak", ["xxzz", false])
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "abcdebea", "madbcdfghraccecarjklmnpqvkaykwxyzam", ["", true])
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "racceecar", "asymmetr", ["ccc", true])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "asymttticttaldadm", "asymttticttaldadm", ["", true])
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "abc", "", ["abc", false])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "abc", "abc", ["", true])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "aaaaaaaaaa", "b", ["aaaaaaaaaa", true])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "abcde", "fghij", ["abcde", false])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "abcb", "b", ["ac", false])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "abcdcba", "ac", ["bdb", true])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "aasymmetrical", "asymmetrical", ["", true])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "racecar", "aa", ["rcecr", true])
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "madaam", "ab", ["mdm", true])
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "asymmetrical", "asymmetical", ["r", true])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "bcdfghjklmnpqvwxyz", "bcdfghjklmnpqvwxyz", ["", true])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "asymmetical", "asymmetrical", ["", true])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "racecar", "eaei", ["rccr", true])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "asymmeetrical", "asymmetical", ["r", true])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "aasymmetrical", "lasymmetrical", ["", true])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "asymrical", "asymmetical", ["r", true])
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "abcedeba", "xyz", ["abcedeba", false])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "ba", "xyz", ["ba", false])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "aasymmetacebcal", "lasymmetrical", ["b", true])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "aei", "aei", ["", true])
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "level", "level", ["", true])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "asymriical", "asymrical", ["", true])
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "aasyammetrical", "aasyammetrical", ["", true])
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "tattarrattat", "asymriical", ["tttttt", true])
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "eaei", "aasyamcal", ["eei", false])
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "aei", "aasymmetacebcal", ["i", true])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "a", "bcdfghjklmnpqvwxyz", ["a", true])
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "madaamasymmetical", "ab", ["mdmsymmeticl", false])
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "basymmetrbicala", "ba", ["symmetricl", false])
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "abcedeba", "aceeb", ["d", true])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "tricaasymmeticall", "asymmetrical", ["", true])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "z", "or", ["z", true])
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "tricaatsymmeticall", "asymmetrical", ["", true])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "xyyz", "xyz", ["", true])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "abcedeba", "xy", ["abcedeba", false])
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "mamdam", "abracecar", ["mmdm", false])
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "level", "tattarrattatev", ["ll", true])
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "aceb", "z", ["aceb", false])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "mamadam", "abracecar", ["mmdm", false])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "tricaatsymmeteicall", "tricaatsymmeticall", ["", true])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "aei", "tatxyyzatev", ["i", true])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "asymmeetricalkayak", "xyz", ["asmmeetricalkaak", false])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "bcdfghjklwxyz", "ab", ["cdfghjklwxyz", false])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "mamadaam", "abracecar", ["mmdm", false])
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "mamad", "abracaecar", ["mmd", false])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "aasymmetrical", "mamadam", ["syetricl", false])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "asymmeetrtattarrattaticalkayak", "asymmeetricalkayak", ["", true])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "ba", "level", ["ba", false])
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "tatxyyzatev", "xyz", ["tatatev", false])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "aseaeiymrical", "madaamasymmetical", ["r", true])
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "xlmeyz", "xyz", ["lme", false])
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "abcedebaba", "xy", ["abcedebaba", false])
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "abracaecar", "abracaecmamadaamar", ["", true])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "xyz", "xyxz", ["", true])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "asyormmeetricalkayak", "level", ["asyormmtricakayak", false])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "xbcdfghjklmnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", ["", true])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "ev", "tricaatsymmeteicall", ["v", true])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "asymriical", "level", ["asymriica", false])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "ror", "level", ["ror", true])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "bcdfghjklwxyz", "ba", ["cdfghjklwxyz", false])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "madaamasymmetical", "xlmeyz", ["adaaastica", false])
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "aasymmetrical", "tricaatsymmeticall", ["", true])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "asymmriical", "asymriical", ["", true])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "t", "aa", ["t", true])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "tattarrattat", "tattarrattat", ["", true])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "abrmamadamacecar", "abracecar", ["mmdm", false])
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "abmrmamadamacecar", "abracecar", ["mmmdm", false])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "abcedasymmriicaleba", "asymmeetricalkayak", ["bdb", true])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "basymmetrbicala", "basymmetrbicala", ["", true])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "asymriical", "asymriical", ["", true])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "aeai", "aeei", ["", true])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "aasymmetrical", "aracecar", ["symmtil", false])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "level", "leevel", ["", true])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "mamadaaam", "abracecar", ["mmdm", false])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "xyxz", "asyormmeetricalkayak", ["xxz", false])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "abracecar", "mamadam", ["brcecr", false])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "aasymmetrical", "aasymmetrical", ["", true])
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "abasymriical", "mabmrmamadamacecaradam", ["syiil", false])
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "arxyzacecacr", "arxyzacecar", ["", true])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "aasymmetrical", "madaam", ["syetricl", false])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "asymmeetricalkayark", "asymmeetricalkayak", ["", true])
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "abracaecar", "mamad", ["brcecr", false])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "abmrmamadamacecar", "ab", ["mrmmdmcecr", false])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "kayak", "kayak", ["", true])
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "abracecar", "abracecar", ["", true])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "xyxz", "xyz", ["", true])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "asymtmetrical", "caceeb", ["symtmtril", false])
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "caceeb", "bcdfghjklmnpqvwxyz", ["aee", false])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "aei", "aasymmetacebcaal", ["i", true])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "abracecar", "abrmamadamacecar", ["", true])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "asymmetical", "asytrical", ["mme", false])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "bcdfghjklmnpqvwxyfz", "bcdfghjklmnpqvwxyz", ["", true])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "aeai", "aasymmetrical", ["", true])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "mamadaam", "xlmeyz", ["aadaa", true])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "asyormmeetricalkayak", "aasymmetacebcal", ["orrikk", false])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "asymmeetrical", "mabmrmamadamacecaradam", ["sytil", false])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "aasymmetacebcaal", "abracecar", ["symmtl", false])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "arxyzacecacrxy", "arxyzacecacr", ["", true])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "mabmrmamadamacecaradam", "xyz", ["mabmrmamadamacecaradam", false])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "xy", "xy", ["", true])
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "level", "ltricaasymmeticalleevel", ["", true])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "tattarrattat", "level", ["tattarrattat", true])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "aei", "aasymmaeaietacebcaal", ["", true])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "tatxyyzatev", "aasyamcal", ["ttxztev", false])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "z", "z", ["", true])
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "rmamadamacecar", "abracecar", ["mmdm", false])
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "lme", "HM", ["lme", false])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "caceeb", "t", ["caceeb", false])
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "abcedeba", "xtattarrattat", ["bcedeb", false])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "abcedeba", "acasymriicaleeb", ["d", true])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "madaamasymmetical", "xllmeyz", ["adaaastica", false])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "caceeb", "caceeb", ["", true])
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "arxyzacecacr", "arxyzacecaeaiar", ["", true])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "eaei", "", ["eaei", false])
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "xtyz", "xyxz", ["t", true])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "tricaasymmeticalacasymriicaleebl", "xyz", ["tricaasmmeticalacasmriicaleebl", false])
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "asytrical", "ab", ["sytricl", false])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "aeei", "kayak", ["eei", false])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "ab", "madaamasymmetical", ["b", true])
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "asymyriyical", "asymriyical", ["", true])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "xyabcedebabaz", "xyabcedebabaz", ["", true])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "rotbcdfghjklmnpqvwxyzator", "rotator", ["bcdfghjklmnpqvwxyz", false])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "asymtmetrical", "asymtmetrical", ["", true])
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "rmamadamacecaraeei", "aaei", ["rmmdmccr", false])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "arxyzacecacrxy", "arxyzaccecaacr", ["", true])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "mabmrmamadamacecaraadam", "xyz", ["mabmrmamadamacecaraadam", false])
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "madaamasiymmetical", "ab", ["mdmsiymmeticl", false])
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "aasymmaaasyammeatricaleaietacebcaal", "aasymmaaasyammeatricaleaietacebcaal", ["", true])
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "tricaasymmeticall", "asymmetrotbcdfghjklmnpqvwxyzatorrical", ["", true])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "aasyamcal", "aasyamcal", ["", true])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "aasymmetmrical", "aasymmetrical", ["", true])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "arxyzacecacr", "arxyzacecacr", ["", true])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "aseaeiymrica", "madaamasyaseaeiymricalmmetical", ["", true])
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "aasymmaeaietacebcaal", "aaesymmaeaeietacebcaal", ["", true])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "aasymmetrical", "madmaam", ["syetricl", false])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "bcdfghjklmnpqvwxypz", "bcdfghjklmnpqvwxyz", ["", true])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "z", "abracecar", ["z", true])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "aseaeiymrical", "aseaeiymrical", ["", true])
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "aasymmetacebcal", "xyz", ["aasmmetacebcal", false])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "level", "leel", ["v", true])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "asymriyical", "eaei", ["symrycl", false])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "tricaasymmeticalacasymriicaaleebl", "xyz", ["tricaasmmeticalacasmriicaaleebl", false])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "tattarrattat", "aasymmetrical", ["", true])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "asymmeetrical", "mabmrmamadamacecaram", ["sytil", false])
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "level", "arxyzaccecaacrleevel", ["", true])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "aammetrical", "aracecar", ["mmtil", false])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "madaamasyaseaeiymricalmmetical", "tattarrattat", ["mdmsyseeiymiclmmeicl", false])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "mamad", "xylmmeyz", ["aad", false])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "aammetrical", "aacecar", ["mmtil", false])
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "aa", "z", ["aa", true])
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "xtyz", "xtyz", ["", true])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "madaamasymmetical", "asytrical", ["mdmmme", false])
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "madaam", "madaam", ["", true])
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "bcdfghjklmnpqvwxypz", "asytrical", ["bdfghjkmnpqvwxpz", false])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "marxyzaccecaacmrmadamabmrmamadamacecaram", "mabmrmamadamacecaram", ["xyz", false])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "madaamasyasceaeiymricalmmetical", "madaamasyaseaeiymricalmmetical", ["", true])
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "xyz", "asymmeetrical", ["xz", false])
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "zz", "abracecar", ["zz", true])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "asyaasymmetacebcalmmetrical", "rotato", ["sysymmecebclmmeicl", false])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "xtyz", "xtymadmaamz", ["", true])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "aeiaasymmetacebcaal", "aei", ["symmtcbcl", false])
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "rmamadamacecaraeei", "mabmrmamadamacecaraadam", ["i", true])
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "lelvel", "level", ["", true])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "caceeb", "aasyamcal", ["eeb", false])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "aeiaasymmetacebcaal", "madam", ["eisyetcebcl", false])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "asymmeetricalkayark", "asymmeetricalkayark", ["", true])
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "abceedeba", "abcedeba", ["", true])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "abceedeba", "abcedaeaia", ["", true])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "arxyzcacecacrxy", "arxyzacecacrxy", ["", true])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "iaei", "iaei", ["", true])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "arxyzacecacrxy", "madam", ["rxyzceccrxy", false])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "asymmriical", "ev", ["asymmriical", false])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "bcdfghjklwxyz", "bcdfghjklwxyz", ["", true])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "tricaasymmeticalacasymriicaleebl", "madmaam", ["tricsyeticlcsyriicleebl", false])
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "iaeiasyaasymmetacebcalmmetrical", "asymmetrotbcdfghjklmnpqvwxyzatorrical", ["", true])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "xbcdfghjklmnpqvwxyzzaa", "aa", ["xbcdfghjklmnpqvwxyzz", false])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "asymmeetrical", "amadaamasyaseaeiymricalmmeticalbcedeba", ["", true])
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "asymmetrotbcdfghjklmnpqvwxyzatorrical", "madaam", ["syetrotbcfghjklnpqvwxyztorricl", false])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "aaor", "z", ["aaor", false])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "XtMIzX", "tMIzX", ["", true])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "rotator", "ba", ["rottor", true])
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "asymrical", "abcedebaasymmetical", ["r", true])
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "aasymmetaycbasytricalebcaal", "aasymmetaycasytricalebcaal", ["", true])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "asymmeetrical", "asymmeetrical", ["", true])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "leel", "leel", ["", true])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "mabmrmamadamacm", "xyz", ["mabmrmamadamacm", false])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "tatxyyzatev", "t", ["axyyzaev", false])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "arxyzacecar", "xyz", ["aracecar", false])
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "madaamasyasceaeiymricalmmetical", "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical", ["", true])
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "madaam", "madaamasyaseaeiymricalmmetical", ["", true])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "bcdfcghjklwxaacecatryz", "baba", ["cdfcghjklwxcectryz", false])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "tatxyyzatev", "xyabrmamadamacecarz", ["tttv", false])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "asytricalasytrical", "asytricalasytrical", ["", true])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "aaor", "aaor", ["", true])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "asymmriical", "abracecar", ["symmiil", false])
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "abracaecar", "abracaecmamadaaasymmaeaietaceabcaalamar", ["", true])
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "ambmrmamadamcar", "ab", ["mmrmmdmcr", false])
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "aseaeiymrical", "aseaeriymrical", ["", true])
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "bcdfghjkllwxyz", "ab", ["cdfghjkllwxyz", false])
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "abceedeba", "abceedeba", ["", true])
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "asymmeetricalkayak", "abracecar", ["symmtilkyk", false])
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "aasymmetacebcaal", "aracbecar", ["symmtl", false])
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "mamadaam", "mamadaam", ["", true])
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "mamadaaamabceedeba", "abcedaeaia", ["mmm", true])
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "rotbcdfghjklmnplqvwxyzator", "rotbcdfghjklmnpqvwxyzator", ["", true])
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "tricaaasymmeetricalkayarksymmeticall", "tricaatsymmeteicall", ["kk", true])
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "ba", "bcdfghjklwxyz", ["a", true])
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "asymmetrotbcdfghjklmnpqvwxyzatorrical", "asymmetrotbcdfghjklmnpqvwxyzatorrical", ["", true])
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "ambmrmamadamcarXtMIzX", "XtMIzX", ["ambmrmamadamcar", false])
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "abraccecar", "abracecar", ["", true])
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "bcdpfghjklmnpqvwxypz", "bcdfghjklmnpqvwxypz", ["", true])
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "xylmeyyz", "xylmeyz", ["", true])
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "level", "leasymricalel", ["v", true])
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "asymrical", "asymrical", ["", true])
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "abceedeba", "lelvel", ["abcdba", false])
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "madaamasyaseaeiymricalmmetical", "tatatarrattat", ["mdmsyseeiymiclmmeicl", false])
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "ev", "asymmetrical", ["v", true])
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "rmamadamacecaraeei", "aei", ["rmmdmccr", false])
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "xtyaammetricalz", "asymmetical", ["xrz", false])
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "mamada", "abracecar", ["mmd", false])
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "ba", "basymmetrbicala", ["", true])
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "mabmrmamadamacm", "xy", ["mabmrmamadamacm", false])
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "arxyzacecarxy", "madam", ["rxyzcecrxy", false])
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "z", "zz", ["", true])
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "asymmetical", "yasymmetical", ["", true])
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "xyz", "xabracecartatatarrattatyz", ["", true])
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "taaasymmetmricalrrattat", "level", ["taaasymmtmricarrattat", false])
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "xtyaammetrz", "xtyaammetricalz", ["", true])
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "zz", "or", ["zz", true])
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "ev", "evabraccecar", ["", true])
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "aasyammetrical", "aseaeiymrical", ["t", true])
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "aaeeisymrical", "Jlxtasymmecal", ["iri", true])
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "xbcdfghjklmabmrmamadamacecarnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", ["araaaaear", false])
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "kaayak", "kaayak", ["", true])
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "tricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaall", "xyz", ["tricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaall", false])
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "aei", "arxyzacecacrxy", ["i", true])
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "aasymmetacebcaal", "bcdfghjebaz", ["symmtl", false])
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "maamad", "xylmmeyz", ["aaad", false])
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "rotattor", "rotator", ["", true])
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "madaamasymmetical", "ror", ["madaamasymmetical", false])
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "aasymmaetrical", "lasymmetrical", ["", true])
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "abracaecmamadaamaer", "abracaecmamadaamar", ["", true])
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "asymmetical", "madaamasiymmeticalasymmetical", ["", true])
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "aceb", "xy", ["aceb", false])
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "racecar", "aaa", ["rcecr", true])
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical", "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical", ["", true])
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "maadaammadamasymmetical", "maadaamasymmetical", ["", true])
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "racecaar", "eaei", ["rccr", true])
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "asyormmeetricalkayak", "asyormmeetricalkayak", ["", true])
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "mabmrmamadamacm", "xtricaasymmeticall", ["bd", false])
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "tricaasymmeeticalacasymriicaleebl", "madmaam", ["tricsyeeticlcsyriicleebl", false])
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "aammetirical", "aracecar", ["mmtiil", false])
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "ba", "bcdfghjklwxy", ["a", true])
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "asymmeetrical", "mabmrmamadamacecaradamasymmeetrtattarrattaticalkayak", ["", true])
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "madaammammadaambcdfghjklmnpqvwxyfzasymmetical", "madaammammadaamasymmetical", ["bfghjknpqvwxfz", false])
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "z", "oor", ["z", true])
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "asyaasymmaeeietacebcalmmetrical", "asyaasymmetacebcmalmmetrical", ["", true])
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba", "tricaatsymmeticall", ["dvbdb", false])
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "bcdfghjklwabracaecmamadaaasymmaeaietaceabcaalamarxyz", "bcdfghjklwxyz", ["araaemamaaaasmmaeaietaeaaaamar", false])
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "aatricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaallsymmetacebcal", "xyz", ["aatricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaallsmmetacebcal", false])
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "asasymmeetricalytrical", "asyormmeetricalkayak", ["", true])
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "eaeei", "aasyamcal", ["eeei", false])
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "bcdpfghjklmnpqvwxypz", "madaamasyaseaeiymricalmmetical", ["bpfghjknpqvwxpz", false])
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "aasymmaetrical", "ylasymmetrical", ["", true])
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "asymriyical", "abracaecar", ["symiyil", false])
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "bcdpfghjklmnpqvwxypz", "madaamasyaseaeiymricalammetical", ["bpfghjknpqvwxpz", false])
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "aasymmaetrical", "aasymmaetrical", ["", true])
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "mabmrmamadamacm", "mabmrmamadamacm", ["", true])
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "asykormmeetricalkayak", "madmaam", ["sykoreetriclkyk", false])
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "eaei", "mabmrmamadamacecaJlxtadam", ["i", true])
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "xyxz", "xyxz", ["", true])
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "madam", "aabracaecarb", ["mdm", true])
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "aseaeiymrical", "madaamasymetical", ["r", true])
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "bba", "ba", ["", true])
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "basymmetrbmaadaamasymmeticalicala", "aba", ["symmetrmdmsymmeticlicl", false])
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "tatxyyzatev", "tatxyyzatev", ["", true])
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "bcdfghjklmnpkqvwxypvz", "bcdfghjklmnpqvwxyz", ["", true])
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "aaei", "aaei", ["", true])
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "mamad", "mamad", ["", true])
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "madaamasyasceaeiymricalmmetical", "asymmetrical", ["d", true])
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "yasymmetal", "aracecar", ["ysymmtl", false])
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "bba", "aracecar", ["bb", true])
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "abracaecmamadaaasymmaeaietaceabcaalam", "abracaecmamadaaasymmaeaietaceabcaalamar", ["", true])
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "tatxyyzzatev", "tatxyyzatev", ["", true])
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "rotator", "abracecar", ["otto", true])
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "aseasymmeticalaeasymmriicalmrical", "aseaemrical", ["yty", true])
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "tricasymmeticall", "tricaatsymmeticall", ["", true])
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "aaeeisymrical", "bcdfghjklmnpqvwxyz", ["aaeeisria", false])
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "bcdfghjklmnpqvwxyz", "or", ["bcdfghjklmnpqvwxyz", false])
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "tattarttat", "aasymmetrical", ["", true])
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "yasymmetical", "tricaaasymmeetricalkayarksymmeticall", ["", true])
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical", "kayak", ["smmsmmetrotbcdfghjlmnpqvwxztorricletricl", false])
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "mamdam", "oylasymmetricalasykormmeetricalkayak", ["d", true])
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "aassymmetrical", "aracecar", ["ssymmtil", false])
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "asymmeetrtattarrattaticalkayak", "aei", ["symmtrtttrrtttclkyk", false])
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "aeiasymriical", "asymriical", ["e", true])
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak", "aasymmetacebcal", ["orririkrkirikk", false])
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "asyormmalkayak", "asyormmeetricalkayak", ["", true])
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "lasymmetrical", "lasymmetrical", ["", true])
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "tricaasymmeticalacasymriicaleebl", "tricaasymmeticalacasymriicaleebl", ["", true])
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "level", "ltricaasymmeticel", ["v", true])
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "xtattarrattleasymricalelt", "xtattarrattleasymricalelt", ["", true])
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "xtattarrattat", "z", ["xtattarrattat", false])
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "abracecar", "abrmabcdfghjebazcecar", ["", true])
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "asymmetricalz", "oor", ["asymmeticalz", false])
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "acaeb", "xyy", ["acaeb", false])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "abcedasym", "abcedasymmra", ["", true])
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "xxymlmmeyyzy", "xxylmeyzy", ["", true])
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "lasymmetrical", "aasymmetacebcal", ["ri", false])
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "zz", "asymical", ["zz", true])
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "tatxyyzatev", "aeai", ["ttxyyztv", false])
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "iaeiasyaasymmetacebcalmmetrical", "iaeiasyaasymmetacebcalmmetrical", ["", true])
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "abmrmamadamacecar", "bcdfghjklwxyz", ["amrmamaamaear", false])
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "alsymriyical", "asymriyical", ["", true])
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "xtyz", "xty", ["z", true])
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "or", "or", ["", true])
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "z", "abracecear", ["z", true])
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "asymrical", "tricaasymmeticalacasymriicaleebl", ["", true])
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "aasymmetrical", "aasymmetmrical", ["", true])
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "easymmeetricalkayark", "asymmeetricalkayarkev", ["", true])
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletrical", "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical", ["", true])
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "z", "amadaamasyaseaeiymricalmmeticalbcedeba", ["z", true])
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "z", "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical", ["z", true])
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "rotator", "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak", ["", true])
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "xyxz", "xlmeyz", ["", true])
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "leracecarveracecarl", "leasymricalel", ["v", true])
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "aasymmetacebcaal", "ev", ["aasymmtacbcaal", false])
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "abaxylmyzmeyz", "xylmyzmeyz", ["aba", true])
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "ylasymmetrical", "ylasymmetrical", ["", true])
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "arrxyzacecacr", "arxyzacecaeaiar", ["", true])
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "asymmriical", "xxylmeyzy", ["asriica", false])
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "abcaceeb", "bab", ["ccee", false])
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "caaceeb", "arxyzacecaeaiar", ["b", true])
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "asasymmeetricalytrical", "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba", ["", true])
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "bcdfghjkllwxyz", "xylmeyz", ["bcdfghjkw", false])
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "rotatorxylmmeyz", "z", ["rotatorxylmmey", false])
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "bab", "rmamadamacrotbcdfghjklmnpqvwxyzatorecaraeei", ["", true])
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "racecaar", "cracecaar", ["", true])
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "cecaraadam", "xyz", ["cecaraadam", false])
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "lelel", "madaamasymetical", ["", true])
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "madaamasymmetical", "bcdfghjklmnpqvwxyz", ["aaaasetia", false])
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "ev", "aasymmetacebcaal", ["v", true])
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "asymmetmadaamrxyxzical", "aasymmetaycbasytricalebcaal", ["dxxz", false])
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "lelvel", "abceedeba", ["llvl", false])
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "yasymmetal", "aracecaaaar", ["ysymmtl", false])
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "aseaeiymrica", "aseaeiymrica", ["", true])
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "xyabrmamadamacecarz", "aracecar", ["xybmmdmz", false])
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "aeiasymriical", "asymamadaamatattarrattatevsyaseaeiymricalmmeticalbcedebaiical", ["", true])
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "aaei", "cecaraadam", ["i", true])
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "basymmetrbmaadaamasymmeticalicala", "abba", ["symmetrmdmsymmeticlicl", false])
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "asymmetical", "asymrical", ["et", false])
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "madaamasyaseaeiymrtattarrattatevicalammetical", "aacecar", ["mdmsysiymttttttvilmmtil", false])
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "aei", "ev", ["ai", false])
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "madaamasymmetical", "leevel", ["madaamasymmtica", false])
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "iasymmetical", "asymmetrical", ["", true])
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "abracecear", "madmaam", ["brcecer", false])
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "xtyaammetrz", "xyzaaei", ["tmmtr", false])
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "XtMIzX", "tMaceebIzX", ["", true])
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "xxymlmmeyyzy", "asytricalabcedasym", ["xxz", false])
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "ltricaasymmeticel", "ltricaasymmeticel", ["", true])
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "abcedasym", "abmadaamasyasceaeiymricalmmeticalcedasymmra", ["", true])
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "rmamadamacecar", "abcedasymmriicaleba", ["", true])
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "bcdfghjklmnpqvwxlyz", "abcedasym", ["fghjklnpqvwxlz", false])
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "mamdaam", "madaam", ["", true])
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "asasymmeetriasymmeticalicalytrical", "asyormmeetricalkayak", ["", true])
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "asymmeetrical", "asymmeetricasl", ["", true])
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "xbcdfghjklmrmamadamacecarnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", ["raaaaear", false])
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "madaam", "mbcdfghjebazaam", ["", true])
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "aasymmaetrical", "ylmasymmetrical", ["", true])
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "abcedeba", "xabracecartatatarrattatyz", ["d", true])
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "tricaasymmeeticalacasymriicaleebl", "aaor", ["ticsymmeeticlcsymiicleebl", false])
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "bcdfghjebaz", "bcdfghjebaz", ["", true])
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "arxyzazcecacr", "arxyzacecar", ["", true])
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "level", "eleevel", ["", true])
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "tricaasymmeticalacasymriicaleebl", "tricaasymmeticalacasymriicaebl", ["", true])
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "aaeasyormmeettricaaasymmeetricalkayarksymmeticallricalkayaki", "aaei", ["syormmttrcsymmtrclkyrksymmtcllrclkyk", false])
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "aasymmaetrical", "ylacal", ["smmetri", false])
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "arxyzazcecacr", "ylmasymmettricaasymmeticalacasymriicaleeblrical", ["xzz", false])
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "xyabcedebabaz", "kayak", ["xbcedebbz", false])
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "maam", "xylmmeyz", ["aa", true])
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "abba", "abba", ["", true])
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "amamada", "lmxbcdfghjklmnpqvwxyzzaa", ["", true])
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletricalam", "am", ["sysyetrotbcdfghjklpqvwxyztorricletricl", false])
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "arxyzacecacr", "xllmeyz", ["araccacr", false])
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "mamabmrmamadamacecaradambmrmamadamacm", "mabmrmamadamacm", ["e", true])
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "asasymmeetricalytrical", "yasymmetical", ["rr", true])
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "XtMIzX", "xllmeyz", ["XtMIX", false])
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "madaamasyasearoreiymricalmmetical", "tatatarlasymyriyicaltricaasymmeticeltat", ["do", false])
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "cacebasymmetrbicalaeb", "cacebasymmetrbicalaeb", ["", true])
    puts "ok 1004 HEP_OK_TOKEN"
  end
end
