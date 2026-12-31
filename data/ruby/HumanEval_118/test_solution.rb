require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, word, expected)
    got = get_closest_vowel(word)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "yogurt", "u")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "full", "u")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "easy", "")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "eAsy", "")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "ali", "")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "bad", "a")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "most", "o")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "ab", "")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "ba", "")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "quick", "")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "anime", "i")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "Asia", "")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "Above", "o")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "hello", "e")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "cup", "u")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "kill", "i")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "bike", "i")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "album", "u")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "mute", "u")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "nylon", "o")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "jelly", "e")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "hi", "")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "try", "")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "himute", "u")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "jejellylly", "e")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "hill", "i")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "hilljejellylly", "e")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "", "")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "alb", "")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "hilljhejellylly", "e")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "ttrty", "")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "helo", "e")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "lalb", "a")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "aabuum", "")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "ehehilo", "i")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "tttrjejellyllyt", "e")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "kilbike", "i")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "bkike", "i")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "ccup", "u")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "ehehi", "e")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "kiill", "")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "trjejellyllyt", "e")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "himuhilljejellyllyte", "e")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "hhimute", "u")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "ehehilohi", "o")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "knylonill", "i")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "bik", "i")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "hhhimutehimute", "u")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "hhimutehilljhejellyllbiky", "i")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "hhhimutehimuute", "i")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "halbilljhejellylly", "e")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "knyloknill", "i")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "knyonnill", "i")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "al", "")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "hhimue", "i")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "ty", "")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "knylonbikill", "i")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "ehello", "e")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "knyloknnill", "i")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "ehehhhimutehimutehilohi", "o")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "hillhhhimutehimuute", "i")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "ttrtybike", "i")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "hhhimutehimuuehehilote", "o")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "kilil", "i")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "hii", "")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "hiylljejellly", "e")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "hialllhi", "")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "knylonbik", "i")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "ehhimutehilljhejellyllbiky", "i")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "kiliiil", "i")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "ljelly", "e")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "halbilljhejellyy", "e")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "thilljejellylly", "e")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "knyloll", "o")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "nyhialllhilon", "o")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "kiliil", "i")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "hillll", "i")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "muthiie", "u")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "heolo", "")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "lnyhialllhilon", "o")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "hialllihhi", "i")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "knkilbikieylonbikehehi", "e")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "eheho", "e")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "hiill", "")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "lal", "a")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "mte", "")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "hhiue", "")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "hialllhhimutehi", "e")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "hiilhalbilljhejellyllyl", "e")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "h", "")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "hlialllihhehehoi", "e")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "khhimueilbhiilhalbilljhejellyllylike", "i")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "ehehjellyo", "e")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "lehhello", "e")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "ljellly", "e")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "jlemuthiielly", "u")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "kiihlialllihhehehoill", "e")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "lly", "")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "jelely", "e")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "jejhhimute", "u")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "hikillll", "i")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "trthialllihhiy", "i")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "knyonnillhhimue", "i")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "ehehhhimutehimutehilkilbikeohi", "i")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "jlemutly", "u")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "knylonbikilll", "i")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "hlikilhialllhhimutehilll", "i")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "lalbkike", "i")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "hhimutehilljhejellyllbikytmute", "u")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "hhimutbkikee", "i")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "hillhhhimhimuute", "i")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "ehlo", "")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "hhhimutehimuuehehilalbkikelote", "o")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "zzzqaiozzz", "")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "abcdeffeedcba", "e")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "zbcdafghijklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "tttxuxzzzrttt", "u")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "kooxnne", "")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "bbkrtfdoiyyiuy", "")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "UVWXYZuvwxya", "u")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "xyzabcDEFghi", "E")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "QWERTYqwerty", "e")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "zbcdafghijklmnoprszouzzza", "o")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "tttxuxzzzrtt", "u")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "qwerty", "e")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzza", "u")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "zbcdabbkrtfdoiyyiuyfghijklmnoprszouzzza", "o")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "tttxuxzzzrttQWERTYqwerty", "e")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "bbkrtiyyiuy", "i")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "bbkyrtfdoiyyiuy", "")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "bbkrtiyyiuykooxnne", "i")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "kooxnzbcdabbkrtfdoiyyiuyfghijklmnoprszouzzzane", "a")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "zbcdafghijklmnoprszuouzzza", "o")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "qwertty", "e")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "qwertyxyzabcDEFghi", "E")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "xyzabcDEDFghi", "E")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "abdcdeffeedcba", "e")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "zzzqaiozzzbcdafghijklmnoprszuouzzzaz", "a")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "abcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcba", "e")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "zbcdafghijklmnoprstuvwvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "zbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwerty", "e")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "zbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzza", "o")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "Mss", "")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "abcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcba", "e")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "sMss", "")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "zbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerty", "e")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "sMbbkrtiyyiuyss", "i")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "zzzqaiozzzbcdafghijklmnoprszuouzzzzaz", "a")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghoqwerttyjxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "zzzzqaiozzxyzabcDEFghizbcdafghikooxnnejklmnoprszuouzzzazbcdafghijklmnoprszouzzza", "o")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazeffeedcba", "e")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "zbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuouzzza", "o")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "zbcdafghijkllmnoprszuouzzza", "o")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "zzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghioprszuouzzzaz", "a")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "tttxuxzzrttt", "u")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "Msss", "")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "zbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "zbcdafghijklmnoprstuvQWERTYqwertywxeyzzouzzza", "e")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "zbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "xyzabcDEDFghDi", "E")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "abdcdefabcdzzzqaiozzczbcdafghijklmnoprszuouzzzazeffeedcbafeedcba", "a")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "zbcdafghijklmnoprstuvwxUVWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "zbcdafghijkllmnoaprszluouzzza", "i")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "iqwertyxyzabcDEFghi", "E")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "zbcdabbkrtfdoiyyiuyfghijklmnoprszouzozza", "o")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "tttxuxzzzrttQWERTYqw", "E")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "zjklmnoprstuvEQWERTYqwertywxeyzzouzzza", "e")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "tttxuxzzzrttQWERTYTqw", "E")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "abccdeffeedcba", "e")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "s", "")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "abdcdeffeeba", "e")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "xyhzabcDEDFghDi", "E")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "zbcdafghijkzlmnoprszuouzzza", "o")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcba", "e")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "xyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "zbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerty", "e")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "tttrtt", "")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "tttxuxzrty", "u")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "zxyzabcDEDFghi", "E")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "abcdzzzqaiozzzbcdafghijklmnobprszuouzzzazeffeedcba", "e")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "tttxuxzzrtttt", "u")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "abdcdeffeeMssdcbatttxuxzrty", "u")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovesmrqajx", "a")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "tttuxzrty", "u")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "zbcdafghijkzlmnoprszuonuzzza", "u")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxuxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "tttxuxzrtysMss", "u")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "bbkyyrtfdoiyyiuyy", "")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "QWERTYqwerEty", "E")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "qwertyxyzabDcDEFghi", "E")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "zbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwertyty", "e")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "tttxuxzztrtttt", "u")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "txyzabcDEDFghittuxzrty", "u")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "zzzszuouzzzaz", "a")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "zbcdafghijklmnoprstuvQWERTYqwertywxeyzzouzzzza", "e")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "zbcdafghijklmnoprstuvQWERTYqwertzzzszuouzzzazywxeyzzouzzzza", "e")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "xyzabcDhEiFghi", "a")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwerty", "e")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "xyzabczbcdafghi", "a")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "xyzabczbsMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "kooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzae", "o")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "abcdzrzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcba", "e")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "tttxuxzztrttttxyzabczbsMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "zbcdafghijklmnoprstuvQWERTYqwlertywxeyzzouzzza", "e")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafgghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcba", "e")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "xyzabczbcdafghijklmnoprtuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "abdcdeffeeMxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghissdcbatttxuxzrty", "u")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "tzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyttxuxzrty", "u")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abdcdefabcdzzzqaiozzczzbcdafghijklmnoprszuouzzzazeffeedcbafeedcba", "a")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "zbcdafghizbcdabbkrtfdoiyyizbcdafghijklqwerty", "e")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "zbcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzza", "e")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "qwertyxyzabDcrDEFghi", "E")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "zbcdafghijaklmnoprszouzzza", "o")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "zbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuouza", "o")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "zxyzabcDEDFghxyzabcDhEiFghi", "a")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "tttxuxzxrty", "u")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "tttExuxzzzrttQzbcdabbkrtfdoiyyiuyfghijklmnoprszouzozzarqajxWERTYqw", "E")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "zbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerrty", "e")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "zbcdafghizbcdabibkrtfdoiyyizbcdafghijklqwerty", "e")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "abcdzrzzqaiozzzbcdafghijklmnoprszuouzfxyzabcDEFghizzazbbkrtiyyiuykooxnneefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaba", "a")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "QWERTYqwzzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghioprszuouzzzazerEty", "E")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "zbcdafghijklmnoprstuvQWERTYqWwlertywxeyzzouzzza", "e")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "ttttxuxzzrttt", "u")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "tttxuxzzrtttabcdeffeezbcdabbkrtfdoiyyiuyfghijklmnoprszouzzza", "o")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "zbcdafghijkzlmnopsrszutttxuxzrtiyouzzza", "i")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "sMs", "")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "zbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "zbcydafabcdeffeedcbaerty", "e")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "xyzabczbzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "xyzabczbzbcdhafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "kooxnzbcdabbkrtfdoiyyzbcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzane", "a")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "xyzahbcDEFghi", "E")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "xyzabczbzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyizzzqaiozzzuysscdafghijklminoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "zbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouza", "o")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "zbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzza", "e")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "zbcydafabcdefftttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqweedcbaerty", "E")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "sMbbkrtiyyzbcdafghijklmnoprstuvwwabcdzrzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyiuyss", "e")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "zjklmnoprstuvEQWERTYqwertywxpeyzzouzzza", "e")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "MszxyzabcDEDFghis", "i")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "zbbkrtfdoiyyiuybcdafghijklmnoprszouzzza", "o")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "bbkbrtiyyiuy", "i")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "zfghijkzlmnoprszuonuzzza", "u")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnotttxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "tttExuxzzzrttQzbcdabbkyrtfdoiyyiuyfghijklmnoprszohuzozzarqajxWERTYqw", "E")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFghirzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "zfbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouza", "o")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "zjklmnoprstuvEQWERTYqwertywxezza", "e")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttxyzabczbcdafghirrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "sMabcdzzQWERTYqwertyzqaiozzzbcdafghijklmzuouzfzzazeffeedcbas", "a")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "zbzbcdafghijklmnoprszouzzzacdmafghijklumnoprszuouza", "o")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "zbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzaty", "a")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "tttxuxzMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsrtysMss", "a")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "Qnohs", "o")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "tttxuxziqwertyxyzabcDEFghirtysMss", "i")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "abfcdeffeedcba", "e")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "abdcdeffeeMssdecbatttxuxzrty", "u")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "zbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzza", "u")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "qwert", "e")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvzbcdafghizbcdabibkrtfdoiyyizbcdafghijklqwertyydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "zabzbcdafghijklmnoprszouzzzacdmafghaijklmnoprszuouza", "o")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "tttExuxzouzozzarqajxWERTYqw", "E")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "tttxuxzrxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttxyzabczbcdafghirrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghiy", "i")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "tttuxzrtty", "u")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "zbcdafghizbcdabbkrtfdoiyyizbcdzbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzzaqwerty", "e")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "tttxuxzztrttttxyzabczbsMbbkrtiyyiuysscdafghijklmnoouzzzaDEDFghi", "E")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "tttuxzrttuy", "u")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjqwerttyxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "zbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijtttxuxzrtysMssklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "qweertty", "")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "zbcdafaeyzzouzzzaqwerrty", "e")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "xyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffeeMssdecbatttxuxzrtyghi", "u")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyzzzszuouzzzazfeedcba", "a")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "zbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzza", "a")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "zbcdafghijkzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzza", "o")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "zbcdafghijklmnoprstusMsvwxUVWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "QWERTYqwerEtyy", "E")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghiqjklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghoqwerttyjxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "QWEabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazeffeedcbaRTYqwerty", "e")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "qweerty", "")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "stttxuxzztrttttxyzabczbsMbbkrtiyyiuysscdafghijklmnoouzzzaDEDFghi", "E")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbgzxyzabcDEDFghihojxxwnovsmrqajx", "a")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "zbcydafabcdeffeedcbaghijklmnoypvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzaty", "a")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "abccdeffeedczbcdafghijklmnoprstuvQWERTYqwertywxeyzzouzzzzaba", "a")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "tttuxzzbcdafghijkzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuy", "u")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzzzqaiozzzbcdafghijklmnoprszuouzzzaz", "a")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "tttuuxzrtty", "")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "txyzahbcDEDFghittuxzrty", "u")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "xyzabczbzbcdafghijklmsMbbkrtiyyzbcdafghijklmnoprstuvwwabcdzrzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyiuyssnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvtttxuxzrxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttxyzabczbcdafghirrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghiynpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "zbcdaabbkrtfdoiyyiuyfghijklmnoprszouzzza", "o")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "zbcdafghijklmnoprstuvwxUVWXYZuvwza", "u")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "zbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnotttxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "tttxuxzzrtttabcdeffeezblmnoprszouzzza", "o")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "zbcdafghijklmnoprstuvwxUVttctuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuoubbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnezzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiitttxuxzzrttttiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "zbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghiQWERTYqwerEtyyghijklmnoprszuouzzzzazklmnotabdcdeffeedcbattxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "qwzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzay", "a")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "abcdzzzqaiozzzbcdafghtttxuxzzzrtttijklmnoprszuouzzzazeffeedcba", "e")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwerty", "e")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "zbcdafghijklmnoprstuvwxUVWXYZukvzbcdafghijklmnoprstuvwxeyzouzzza", "e")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafgghijklmnoprstuvwwxyaeyzzouzzzakqwertyfeedcba", "e")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "sMsss", "")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulopglbghojxxwnovsmrqajxWXYZurty", "u")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfwghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoprstuvwwxyaeyzzouzzzaqkooxnzbcdabbkrtfdoiyyzbcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzanea", "a")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "abzddcdefabcdzzzqaiozzczbcdafghijklmnoprszuouzzzazeffeedcbafeedcba", "a")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "zzzqaiozzzbcdafghijklmnoprszuouzzzzauz", "o")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "zzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzaz", "a")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "r", "")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "xyzabczbzbcdhafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyiuysscdafghijklmnoprxyhzabcDEDFghDizoukzzzaDEDFghi", "E")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "zbcdafghilmnoprstuvwxUVWXYZukvzbcdafzghijklmnoprstuvwxeyzouzzza", "e")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "qqwert", "e")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoprstuvwwxyaeyzzouzzzaqkozbcdafghijklmnoprstuvwxUVWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoxnzbcdabbkrtfdoiyyzbcdafghizbcdafghijklmnoprstuvQWERTYqwertywxeyzzouzzzzajklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzanea", "a")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknxsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkemjxbopglbghojxxwnovsmrqajxsjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "zzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvsajxzabcDEFghioprszuouzzzaz", "a")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "zbcdafghijklmnoprstuvQWERzzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvsajxzabcDEFghioprszuouzzzazTYqwlertywxeyzzouzzza", "e")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafgzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcba", "e")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwertytyebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovesmrqajxiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretzbcdafghijklmnoprstuvQWERTYqwertzzzszuouzzzazywxeyzzouzzzzaepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiuqqwertrovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnopurstuvwwxyaeyzzouzzzaqwertyfeedcbabdcdeffeeMxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghissdcbatttxuxzrtya", "u")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "zbcydafabcdeffeedcbaghijklmnoyprstttxuxzzzrtttuvwwxyaeyzzouzzzaqwerzbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwertyty", "e")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "abfcdeffeedcb", "e")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhawpqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvidzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfwghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaakooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaeaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "bbkbrtttxuxzrtyy", "u")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "zzzqzaiozzz", "")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "zbcdafghihjklmnoprszuouzzza", "o")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhtttuuxzrttyvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "zbcydafabcdeffeedcbaxyhzabcDEDFghDighijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzaty", "a")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "txyzabcDEDFghittxuxzrty", "u")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmreqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfwghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaq", "a")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiibbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "abcdzzzqaiozzzbcdafghijklmnobprsabcdzrzzqaiozzzbcdafghijklmnoprszuouzfxyzabcDEFghizzazbbkrtiyyiuykooxnneefzbcdafghijklmnoprstuvwwxyaeyzzouzzzabazuouzzzazeffeedcba", "e")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "qtweertty", "")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "qwzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouay", "o")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "o", "")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "tttuzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzaxzzbcdafghijkzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuy", "u")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwaerty", "a")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "zbcdafghijklmnoprstuvwxUVWXYZuvzbcbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "QWEabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazeffexytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghoqwerttyjxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "abfcdeffeedba", "e")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkemjxbopglbghojxxwnovsmrqajxsdknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretzbcdafghijklmnoprstuvQWERTYqwertzzzszuouzzzazywxeyzzouzzzzaepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugabcDEFghi", "E")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "zbcdafaetttxuxzzrtttabcdeffeezbcdabbkrtfdoiyyiuyfghijklmnoprszouzzzayzzouzzzaqwerrty", "e")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "zzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghieoprszuouzzzaz", "a")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "bbkybbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnefdoiyyiuyy", "e")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "tttxuxzzzrttQzWERTYTqw", "E")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "zzzszuouzzzzaz", "a")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "ttttxuxzzttt", "u")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "tttxuxzzrtttabcdeffzbcdafghijklmnoprstuvQWERTYqWwlertywxeyzzouzzzamnoprszouzzza", "o")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "zbcydafacbcdeffeedcbaghijklmnoypvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzaty", "a")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "zbcdafghijkllmnoxyzabczbcdafghijklmnoprtuvwxeyzzouzzzaDEDFghiprszuouzzza", "i")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "abcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedzjklmnoprstuvEQWERTYqwertywxpeyzzouzzzacba", "a")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "abcdeffeedcbabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoprstuvwwxyaeyzzouzzzaqkooxnzbcdabbkrtfdoiyyzbcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzaneaa", "a")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "zzzszuozuzzuzaz", "a")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "abfcdeffeedbttttxuxzzrttta", "u")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaabcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedzjklmnoprstuvEQWERTYqwertywxpeyzzouzzzacbazabcDEFghi", "E")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "qweezbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyrty", "e")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabczbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzaeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "zjklmnoprstuvEQWERTYqwertywxeyzzozbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwertyuzzza", "u")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "ahijklmnoprszuouzzzazeffeedcbafeedcba", "a")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriuilawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxzaqwertyfghxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghiijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepwertywxpeyzzouzzza", "e")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "xyzabcDEDFFghDi", "E")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "xyzDabcDEDF", "E")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxzzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazbopglbgzxyzabcDEDFghihojxxwnovsmrqajx", "a")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifptttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzzzqaiozzzbcdafghijklmnoprszuouzzzazaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "tttttExuxzzzrttQzbcdabbkrtfdoiyyiuyfghijklmnoprszouzozzarqajxWERTYqwzrttQWERTYqw", "E")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugQWEabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazeffeedcbaRTYqwerty", "e")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "abcdzzzqaiozzzbcdafghtttxuxzzzrtttijklmnoprszuoubbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiibbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyzbcydafabcdeffeedcbaghijklmnoypvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnezzzazeffeedcba", "e")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "zzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertycnvtvlztxxmgwabcdzzzqaiozzzbczzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghieoprszuouzzzaz", "a")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "abdcdeffeabdcdeffeeMxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghissdcbatttxuxzrtyeba", "e")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "zbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuTvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzza", "u")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "zbcdafghijklmnoprstuvwwabcdzzzqzbcdafghilmnoprstuvwxUVWXYZukvzbcdafzghijklmnoprstuvwxeyzouzzzaaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwaerty", "a")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "zbcydafabcdeffeedcbaxyhzabcDEDFghDighijklmnoyprstuvwwxyaeyzzobbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneuzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzaty", "a")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvtttxuxzrtxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttxyzabczbcdafghirrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghiynpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "xyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffebbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhawpqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneeMssdecbatttxuxzrtyghi", "u")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknxsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvidzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfwghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdpeffeedcbazzaqwerty", "e")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "zbcdafghijkMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkemjxbopglbghojxxwnovsmrqajxslmnoprstuvwxeyzzouzzza", "e")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "zbzbcdxyzabcDEDFghDiafghijklm", "i")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemzjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "zbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghiQWERTYqwerEtyyghijklmnoprszuouzzzzazklmnotabdcdeffeedcbattxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnopzbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnotttxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzarstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "hijklmnoprszuouzzzzazklmnotttxuxzzzrttQWERTYqwerzbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwertytyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "bbkirtiyyiuy", "i")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "atttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxbfcdeffeedba", "e")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "stttxuxzztrttttxyzabczbsMbbkrtoiyyiuysscdafghijklmnoouzzzaDEDFghi", "E")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "xyzabczbcdafghiijklmnoprtuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxzzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazbopglbgzxyzabcDEDFghihojxxwnovsmxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffebbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhawpqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneeMssdecbatttxuxzrtyghirqajx", "a")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "zobcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzza", "e")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "zbcdafghijklmnopzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzarszbcdafghijklmnoprstuvwxUVWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzatuvQWERTYqwlertywxeyzzouzzza", "e")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "zbzbcdafghijklmnoprszaouzzzacdmafghijklmnoprszuouza", "o")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "zbcydafabcdeffeedcbaghijklmnoyprstuvwwsxyaeyzzouzzzaqwerty", "e")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "zbcdafghizbcdabbkrtfgdoiyyizbcdafghijklqwerty", "e")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffeeMssdecbatttxuxzrtyghiertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "zbcdafghijklmnoprstuvwwabcdzzzqzbcdafghilmnoprstuvwxUVWXYZukvzbcdafzghijklmnoprstuvwxeyzouzzzaaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwaertytttxuxzzrtttabcdeffeezblmnoprszouzzza", "o")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "abcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwertyzzouzzzaqwertyfeedcba", "e")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvjydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzlzhkemjxbopglbghojxxwnovsmrqajxzzzqaiozzzbcdafghijklmnoprszuouzzzaz", "a")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "txyzabcDEDFgDhittuxzrty", "u")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "zbzbcdafgtxyzabcDEDFghittuxzrtyhijklmnoprszouzzzacdmafghijklumnoprszuouza", "o")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "xyzabczbzbcdafghijklzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwertytymnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "IA", "")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "abdcdeffeeMxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafgghijklmnoprstuvwwxyaeyzzouzzzakqwertyfeedcbaurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghissdcbatttxuxzrty", "u")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "QWEqRTYqwerty", "e")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "zzzszuouzzbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvidzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfwghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdpeffeedcbazzaqwertyzzaz", "a")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofdzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepwertywxQnohszzza", "o")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "MszxyzabcDEDFgis", "i")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinpzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprszbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwertyaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxuxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxrvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "zzzqaiozzzbcMsssdatttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxzzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazbopglbgzxyzabcDEDFghihojxxwnovsmrqajxz", "a")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "tttxuxzbcdafghijklmnoprszuouzzzahirtysMss", "i")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "zbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeeadcbaghijklmnoyprstuvwwxyaeyzzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzza", "u")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "zzzzqaiEFghizbcdafghikooxnnejklmnoprszuouzzzazbcdafghijklmnoprszouzzza", "o")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "zzzqaiozzzbcdafghijklmnoprszqweertyuouzzzaz", "a")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "zbcdafghzxyzabcDEDFghiijklmnoprstuvwxUVytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "kooxnzbcdabbkrtfdoiyyzbrcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzane", "a")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknxsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhe", "o")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "abcdzzzqaiozzzxyzabcDEFghibcdatxyzahbcDEDFghittuxzrtyfghijklmnoprszuouzzzazeffeedzjklmnoprstuvEQWERTYqwertywxpeyzzouzzzacba", "a")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "MsMs", "")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "zbcdafghizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouztttuuxzrttyzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "tttuzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzaxzzbcdafghijkzlzbczbcdafghijkzlmnoprszuouzzzaydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuy", "u")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "abfcdeffezzzqaiozzzbcdafghijklmnoprszqweertyuouzzzazedbttttxuxzzrttta", "u")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghozjxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "tttxuxzztrttttxyzabczbsMbbkrtiyyiuysscdafghijkclmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "ttttrtt", "")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "zbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbarty", "a")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkuriifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "abcdzzzqaiozzzxyzabcDEFghibcdatxyzaertywxpeyzzouzzzacba", "a")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "tttuxzzbcdafghijkzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnprszuouzzzarttuy", "u")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "bbkrtiytttrttyiruykooxnne", "u")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "zzzqaiozzdafghijklmnoprszqweertyuouzzzaz", "a")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "e", "")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghijklmnoprszuouzzzzazklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertylcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "QWEqRTYqwertttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxuxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqwty", "E")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "zbcdafghijklmnoprstuvwxUVWXYkooxnzbcdabbkrtfdoiyyzbrcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzanenoprstuvwxeyzouzzza", "e")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffeeMssdecbatttxuxzrtyghiertyfghijklmnoprszuouzzzaziiiiiinprlxfqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkqajxkrtiyyiuykooxnne", "i")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "LNFZmHOo", "")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "zbcydafacbcdeffeedcbaghijklmnoypvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTkYqwertywxeyzzouzzzaty", "a")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "zbcdafghijklmnoprstuvQWERTYqwertzzzszzuzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaouzzzazywxeyzzouzzzza", "e")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "zbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuozbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzkooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaea", "o")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiabfcdeffeedcbiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "Mssss", "")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "zbcdafghijklmnoprstuvwxUVtttuxiozmacnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbgwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "zbcydafacbcdetttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxffeedcbaghijklmnoypvwwxyaeyzzouzzzsaqwerzjklmnoprstuvEQWERTkYqwertywxeyzzouzzzaty", "a")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "abcdzzzqaiozzzbcdafghijkzbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuouzalmnoprszuouzzzazeffeedcba", "e")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "zzzqaiozzzbcdafghijklmnxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertycnvtvlztxxmgwabcdzzzqaiozzzbczzzqaiozzzbcdafghijkzbcdafghijktttxuxzztrttttlmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghieoprszuouzzzaz", "a")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "zbcydafabcdeffeedczbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzzaijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzzzaqwertyty", "e")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiitvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "zbzbcdafghijklmnoprszaouzzzacdmafghijtttxuxzzrtttabcdeffeezbcdabbkrtfdoiyyiuyfghijklmnoprszouzzzaprszuouza", "a")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "abcdzrzzqaiozzzbcdafghijklmnoprszuouzfxyzabcDEFghizztttrttazbbkrtiyyiuykooxnneefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaba", "a")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "QWEqRTYqwerYty", "e")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvabcdzzzqaiozzzbcdafghijkzbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuouzalmnoprszuouzzzazeffeedcbayscurovmjxebakretepxhapqjriulopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "MszabdcdeffeeMssdcbatttxuxzrtyxyzabcDEDFgis", "i")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "tttxuxzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzazztrtttt", "a")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhtttuuxzrttyvyscurovmxebakretepxhzbcdafghijklmnoprszuouzzzaapqjriulawnperyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjbbkrtiyyiuyjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "abcdzzzqaiozzzbcdafghijklmntttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepwertywxpeyzzouzzzaoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoprstuvwwxyaeyzzouzzzaqkooxnzbcdabbkrtfdoiyyzbcdafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzanea", "a")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "stttxuxzztrttttxyzabczbsMbbkrtoiyyiuyssctttxuxzzzrttQzWERTYTqwdafghijklmnoouzzzaDEDFghi", "E")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "zzzzuouzzzaz", "a")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "zbcdafghijklmdnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghiQWERTYqwerEtyyghijklmnoprszuouzzzzazklmnotabdcdeffuzzzawxyaeyzzouzzza", "a")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "zzzqaizozzz", "o")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbartyzzouzzzaqwerty", "e")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "tttxuxzzzrttQzWERTYzTqw", "E")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjsjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwtttuzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzaxzzbcdafghijkzlzbczbcdafghijkzlmnoprszuouzzzaydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuyiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "MsMzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretvepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwertys", "e")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "abfcdeffezzzqaiozzzzzqaiEFghizbcdafghikooxnnejklmnoprszuouzzzazbcdafghijklmnoprszouzzzaafghijklmnoprszqweertyuouzzzazedbttttxuxzzrttta", "u")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "zzzqaizozz", "o")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "tttxuxzzzrttQzWERTYqwerty", "e")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "zbcdafghizbcdabbkrtfdoiyyMsstttuxiozmcnrvxaxeeeeekzpzbcdafghijkMsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkemjxbopglbghojxxwnovsmrqajxslmnoprstuvwxeyzzouzzzawiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxsizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzajklmnoprstuvwvwxyaeyzzouzabcdeffeedcbazzaqwerty", "e")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "atttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiizbcdafghijklmnoprszouzzzaiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxbfcdeffeedba", "e")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "abcdzzzqaiozzzxyzabcDEFghibcdatxyzahbcDEDFghittuxzrtyfghijklmnoprszuouzzzazeffeedzjklmnoprstuvEQWERTYabbfcdeffeedcbqwertywxpeyzzouzzzacba", "a")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaassxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "tttxuxzzzrttQzWERTYTw", "E")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuryzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "zbcdafghijkllmnopaprszlpuouzzza", "a")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "bbkrtiyyiuykooxnnne", "i")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "xyzabczbzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyizzzqaiozzzuysscdafghijklmlinoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "zbcdabbkrtfdoiyyiuzyfghijklmnoprszouzzza", "o")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "zbcdafghijaklmnoprszouzza", "o")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "abccdeffeeda", "e")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbartyzzouzzzaqwertyhkemjxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "zbcdafghijklhmnoprstuvwxUVttctuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuoubbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnezzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "tttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprtepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxuxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqw", "E")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "abcdeffeedcbabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeytxyzabcDEDFghittuxzrtyaa", "u")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "tttxuxzzzrttQzWERTYqwqwertyxyzabDcrDEFghierty", "E")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "xyzabczbzbcdafghijklmsMbbkrtiyyzbcdafghijklmnoprstuvwwabcdzrzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzczzgaqwertyiuyssnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrticyyiuysscdafghijklmnoprstuvwxeyzzouzzzaDEDFghi", "E")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "abdcdefazuxzrty", "u")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "tttxuxzrtyzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzasMss", "a")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghiqjklmzzzqaiozzzbcdafghijklmnoprszuouzzzaznoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghoqwerttyjxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpmtbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "tttxuxzzzrttuQWRTYqw", "u")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknxsnhptbcttrrrzkurifpqjyypugyhliiiiiizbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwertyiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxtaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuryzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuryzabcDEDFghDijxkiyhfwmbvdtttrttzmssxxpwoaynylrzjklmnoprstuvEQWERTYqwertywxeyzzouzzzalzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwerty", "e")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtysMssondjofzhhxyhzabcnylrlzhkxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "zbcdafghijklmnotttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhtttuuxzrttyvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzaeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "zbcdafghijklmnoprstuvwwabcdzzzqzbcdafgVhilmnoprstuvwxUVWXYZukvzbcdafzghijklmnoprstuvwxeyzouzzzaaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwaertytttxuxzzrtttabcdeffeezblmnoprszouzzza", "o")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszzbcdafghijklmnoprstuvwxUVWXYZukvzbcdafghijklmnoprstuvwxeyzouzzzauouzzzzazklmnoaprszuouzzzazeffeedcbaxyaeyzzouzzzbgaqwaerty", "a")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "xyzabczbcdafghijklmnoprtuvwxeyzzLNFZmHOoouzzzaDEDFghi", "E")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "OLNFZ", "")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "abfcdeffeedbabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafgghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbaa", "e")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijklmnoprszuzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbartyzzouzzzaqwerty", "e")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "xyzabcDFghi", "a")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "zbcdafghijklmnoprstuvwwabcdzzzqzbcdafghilmnoprstuvwxUVWXYZukvzbcdafzghijklmnoprstuvwxeyzouzzzaaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuoupzzzazeffeedcbaxyaeyzzouzzzbgaqwaerty", "a")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaakooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaeaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxrvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwertyhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "qwertyxyzabDcDEDFghi", "E")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmnne", "i")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiibbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiizbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjsjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwtttuzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzaxzzbcdafghijkzlzbczbcdafghijkzlmnoprszuouzzzaydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuyiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwertywoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnneinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "zbzbcdafghijklmnoprszaouzzzacdmafghijtttxuxzzrtttabcdeffeezbcdabbkrtfdotiyyiuyfghijklmnoprszouzzzaprszuouza", "a")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "kooxtttxuxzzzrttQzWERTYzTqwnne", "E")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "zzzqzatttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiizbcdafghijklmnoprszouzzzaiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxbfcdeffeedbaaizozz", "o")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "qqwerrt", "e")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "zbzbcdafgtttxuxzzzrtthijklmnoprszouzzzacdmafghijklumnoprszuouza", "o")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffseedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "HtorPc", "o")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmabcdzzzqaiozzzbcdafghijklmnobprsabcdzrzzqaiozzzbcdafghijklmnoprszuouzfxyzabcDEFghizzazbbkrtiyyiuykooxnneefzbcdafghijklmnoprstuvwwxyaeyzzouzzzabazuouzzzazeffeedcbaetepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaoqwerty", "e")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "zbcdafghijklmnoprstuvwwabcdzzzqzbcdafghilmnoprstuvwxUVWXYZukvzbcdafzghijklmnotttExuxzzzrttQtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprtepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxuxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWERTYqwprstuvwxeyzouzzzaaiozzzxyzabcDEFghibcdafghijzzzqasiozzzbcdafghijklmnoprszuouzzzzazklmnoaprszuoupzzzazeffeedcbaxyaeyzzouzzzbgaqwaerty", "a")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlaztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeffeedcbaondjofzhhvyscurovmxebakretepxhapqjriuilawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "stttxuxzztrttttxyzabczbsMbbkrtoiryyiuysscdafghihjklmnoouzzzaDEDFghi", "E")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "qtzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjsjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwtttuzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzaxzzbcdafghijkzlzbczbcdafghijkzlmnoprszuouzzzaydafabcdeffeedcbaghijklmnoyprstuvwwxzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatymnoprszuouzzzarttuyiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwertyweertty", "e")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "ttztxuzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabczbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzaeffeedcbaxyaeyzzouzzzgaqwertyxzxrty", "e")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "zbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmabdcdeffeeMssdzabzbcdafghijklmnoprszouzzzacdmafghaijklmnoprszuouzaecbatttxuxzrtynoprszuouza", "o")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "zobcdafghijklmnoprstuvhQWERTYqwerWtywxeyzzouzzza", "e")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "DeMLGjH", "e")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "zbcdafghijkzlmnoxyzahbcDEFghipsrszutttxuxzrtiyozbcydafabcdeffeeadcbaghijklmnoyprstuvwwxyaeyzzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzza", "u")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "tttuxiozzbzbcdafghijkzbcdafghijklmnoprszuouzzzalmnoprszouzzzacdmafghijklmnoprszuouzamcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyxhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzzzqaiozzzbcdafghijklmnoprszuouzzzaz", "a")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "zz", "")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "zzzqaiozzzbcdafghijklmnoprszqweertyuouzzzazssMsss", "a")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvtttxuxzrxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknlsnhpbcttxyzabczbcdafghirrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdaxyzabcDEFghizuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghiynpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "abcdeffeedcbafghijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzaneaa", "a")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "zbcydazbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbartyfacbcdeffeedcbaghijklmnoypvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTkYqwertywxeyzzouzzzaty", "a")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "abcdzzzqaiozzzbcdafghijklmntttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepwertywxpeyzzkooxnzbcdabbkrtfdoiyyiuyfghijklmnoprszouzzzaneouzzzaoprszuouzfzzazefzbcdafghzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaoprstuvwwxyaeyzzouzzzaqkooxnzbcdabbkrtfdoiyyzbcdafgabzddcdefabcdzzzqaiozzczbcdafghijklmnoprszuouzzzazeffeedcbafeedcbahijklmnoprstuvQWERTYqwerWtywxeyzzouzzzaiuyfghijklmnoprszouzzzanea", "a")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "zzzqaiozzzbcMsssdatttuxiozmcnrvxaxeeeeekzpwiktlvbjjxvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxzzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazbopglbgzxsyzabcDEDFghihojxxwnovsmrqajxz", "a")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffeeMssdecbatttxuxzrtyghiertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "qtweertwty", "")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "xyzabcDbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpsqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhazbcdafghijklmnoprszuouzzzapqjriulawnpeytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhxyhzabcDEDFghDiurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnehEiFghi", "e")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcodafghijklmnoprszuzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbarteyzzouzzzaqwe", "a")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "zfghzbcdafghijklmnoprstuvQWERTYqWwlertywxeyzzouzzzaijkzlmnoprszuonuzzza", "u")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "zzzszzuozuzzuz", "u")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "MtttxuxzzzrttQWERTYqwertysbbkyyrtfdoiyyiuyyss", "e")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "zbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaauztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyjscurovmxebakrezbcdafghijkllmnopaprszlpuouzzzatepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwerty", "e")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "zbcdafghijklmnoprstusMsvwxUVWXYZuvzbcdafghijklmnoprstuuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "zbcdafghijklmnoprstuvwxUVWXYZuvzbcbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertylnylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnne", "i")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "QWERTYqwertytttuxzrty", "u")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "zbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzabcdzrzzqaiozzzbcdafghijkIAlmnoprszuzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbartyzzouzzzaqwerty", "e")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbgzxyzabcDzzzzqaiozzxyzabcDEFghizbcdafghikooxnnejklmnoprszuouzzzazbcdafghijklmnoprszouzzzaEDFghihojxxwnovsmrqajx", "a")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "abcdzzzqaiozzzxyzabcDEFghibcdatxyabdcdeffeabdcdeffeeMxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqxaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxzabcDEFghissdcbatttxuxzrtyebazaertywxpeyzzouzzzacbza", "a")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "QWEabcdzzzoprszuouzfzzazeffeedcbaRTYqwerty", "e")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "zbcdafgyhizbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzttdcbazzaqwerty", "e")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "ttttxuxzztttt", "u")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "tttxuxzzxyzabczbzbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzasMbbkrtiyyizzzqaiozzzuysscdafghijklmlinoprstuvwxeyzzouzzzaDEDFghizrtt", "i")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "MsstttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwtttxuxzrtyzsMssondjofzhhxyhzabcnylrlzhkxbopglbghojxxwnovsmrqajxs", "a")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "bbkirtiyyxytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaabcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedzjklmnoprstuvEQWERTYqwertywxpeyzzouzzzacbazabcDEFghiiuy", "E")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "zjklmnoprstuviEQWERTYqwertywxeyzzozbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvzzzzuouzzzazbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwertyuzzza", "u")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "abccdeffeedzbcdafghizbcdabbkrtfdoiyyizbcdzbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzzaqwertya", "e")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxzzzqaiozzzbcdafghijkzbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzalmnoprszuouzzzazbopglbgzxyzabcDEDFghihojxxwnovsmxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFabdcdeffebbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhawpqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertynylrlzhkemjxbopglbghojxxwnzbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghiQWERTYqwerEtyyghijklmnoprszuouzzzzazklmnotabdcdeffeedcbattxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeyzzouzzzawxyaeyzzouzzzaovsmrqajxkrtiyyiuykooxnneeMssdecbatttxuxzrtyghirqajx", "a")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "tttxuxzzztrttQzWERtTYTw", "E")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "zbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabczbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzbcdafghijklmnoprstuvwxUVWXYZukvzbcdafghijklmnoprstuvwxeyzouzzzazzouyzzzaeffeedcbaxyaeyzzouzzzgaqwerty", "e")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "zbcwdafghijkQWEqRTYqwertylmnoprnstuvwtzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyttxuxzrtyUVWXYZuvwza", "u")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrxyzabczbcdafghijklmnoprstuvwxeyzzouzzzaDEDFghirzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxzzzqzatttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiizbcdafghijklmnoprszouzzzaiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscuraovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxbfcdeffeedbaaizozzebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "MssszbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertys", "e")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "tttttExuxzzzrttQzbcdabbkrtfdoiyyiuzbcdafghzxyzabcDEDFghiijklmnoprstuvwxUVytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyyfghijklmnoprszouzozzarqajxWERTYqwzrttQWERTYqw", "E")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "xyzabczbcdafghiijklmnoprtuvwxeyzzouzzzbcdafghijklmnoprstuvwxUVWXYZuvzbcbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoayzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdazbcdafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyfghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxnhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlezhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertylnylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnezaDEDFghi", "E")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "ttztxuzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabczbcdafghijklmnoprstuvwxUVWXYZuvzbcdijklmnoprstuvwxeyzzouzzzawxyaeyzzouyzzzabccdeffeedzbcdafghizbcdabbkrtfdoiyyizbcdzbcdafghijkzlmnopsrszutttxuxzrtiyozbcydafabcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwerzjklmnoprstuvEQWERTYqwertywxeyzzouzzzatyuzzzaqwertyaaeffeedcbaxyaeyzzouzzzgaqwertyxzxrty", "e")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "MsMzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretvepxhapqjynylrlzhkemjxbopglbghowjxxwnovsmrqajxWXYZuvwxyaeyzzouzzzaqwertys", "e")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "abcdzzzqasMbbkrtiyyzbcdafghijklmnoprstuvwwabcdzrzzqaiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyiuyssiozzzxyzabcDEFghibcdafghijklmnoprszuouzzzazeffeedcba", "e")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "zbcdafghijklmnoprstuvwxUVzbcdafghijklmnoprstuvwwabcdzzzqaiozzzxyzabcDEFghibcdafghijzzzqaiozzzbcdafghiabcdzzzqaiozzzbcdafghijklmnoprszuouzfzzazefzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyfeedcbajklmnoprszuouzzzzazklmnotttxuxzzzrttQWERTYqwertyprszuouzzzazeffeedcbaxyaeyzzouzzzgaqwertyWXYZuvzbcdafghijklmnoprstuvwxeuyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "zabzbcdafghijkttttxuxzzttttlmnoprszouzzzacdmafghaijklmnoprszuouza", "o")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "IUhh", "")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "zbcdafughijklmnoprstusMsvwxUVWXYZuvzbcdafghijklmnoprstuuvwxeyzzouzzzawxyaeyzzouzzza", "a")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "xytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaakooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaeaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwabcdzzzqaiozzzbcdafghijklmnoprszuouzzzazeulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvabjjvydknsnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaabdcdeffeedcbaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxrvlnufkwcyxyzabcDEDFghDijxkiyhfwmbvdtttrttzmzbcdafghijklmnoprstuvwxUVtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbctbbkrtiyyiuykooxnneWXYZuvwxyaeyzzouzaoqwertyhkemjxbopglbghojxxwnovsmrqajxzabcDEFghi", "E")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "tttxuxzrtyzbcdafghijklmnoprstuvrQWERTYqwerWtywxeyzzouzzzasMbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmnness", "e")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "bbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiitttttExuxzzzrttQzbcdabbkrtfdoiyyiuzbcdafghzxyzabcDEDFghiijklmnoprstuvwxUVytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsbnhpbcttrrrzkurifpqtjyypugyhiiiiiiiizzzqaiozzzbcdafghijklmnoprszuouzzzaziiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcanvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxWXYZuvwxyaeyzzouzaqwertyyfghijklmnoprszouzozzarqajxWERTYqwzrttQWERTYqwiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmnne", "i")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "abfcdeffezzzqaiozzzbcddafghijklmnoprszqweertyuouzzzazedbttttxuxzzrttta", "u")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "qweezbcydafaibcdeffeedcbaghijklmnoyprstuvwwxyaeyzzouzzzaqwertyrty", "e")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "qwertyrxyzabDcrDEFgqhi", "E")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "kooxtttxuxzbcdafghijklmnoprstuvwwxyaeyzzouzzzaqwertyWERTYzTqwnne", "E")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "zbcdaabbbitttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhptbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwszmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxkrtiyyiuykooxnnebkrtfdoiyyiuyfghijklmnoprszouzzza", "o")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "ttzbzbcdafghijklmnoprszouzzzacdmafghijklmnoprszuozbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzkooxnnzbcdabbkrtfdoiyyizbcdafghijklmnoprstuvwxUVWXYZuvwxyaeyzzouzzzaqwertyuyfghijklmnoprszouzzzaeatty", "o")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "a", "")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "b", "")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "aAa", "")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "bb", "")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "AAAAbbbbb", "")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "ABCabc", "a")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "zyx", "")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "aa", "")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "xyzazbcDEFyi", "E")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "zbcDEFyi", "E")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "xyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghi", "a")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "QWERTzbcDEFyiYqwerty", "e")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "bbkrtfdoiyxyzabcDEFghi", "E")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "seRyB", "e")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "yseRyB", "e")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "QWERTzbcDEFzyiYqwerty", "e")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "tttxuxzQWERTzbcDEFyiYqwertyzzrttt", "e")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "tttxuxtzQWERTzbcDEFyiYqwertyzzrttt", "e")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "zbcdafgheyzzouzzza", "e")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "bbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "QWERTzbcDEFyiYqwertYy", "e")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "ttttxuxzzzrttt", "u")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "tttxt", "")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "kobbkrtfdoiyyiuyoxnne", "o")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "kobbkrtfdoiyyyiuyoxnne", "o")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "zbRTzbcDEFzyiYqwertyDEFyi", "E")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "xttttxuxzzzrtttyzazbcDEFyi", "E")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "xyzabcDEzbcydafghijklmnoprstuvwxeyzzouzaFghi", "a")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "abcdefftttxteedcba", "e")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "kobbkrtfdoiyyiiuyoxnne", "o")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzaFghity", "i")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "kobbkrtfdoiyyiiuyoxne", "o")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "QWERTzbcDEFyiEYqwerty", "e")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "zbzzzqaiozzzRTzbcDEFzyiYqwertzyDEFyi", "E")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "QWERTzbcDEFzyierty", "E")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "ztbcdafghijklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "yseRBkobbkrtfdoiyyiuyoxnne", "o")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "tttuxiozmcnrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "xyzazbcDEyi", "E")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "bbkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwertyeyzzouzyzzay", "a")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrttt", "u")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "zbcdafgheyzzozbcdafgheyzzouzzzauzzzza", "e")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "tttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrttt", "e")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "kobbkrtfdoiyyiuyrtfdoiyyyiuyoxnne", "o")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "kobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghioiyyiuyoxnne", "o")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "yseRBkobbkrtfdoiyytttxtiuyoxnne", "o")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "kobrbkrtfdoiyyiuyrtfdoiyyykobbkrtfdoiyyiiuyoxunnee", "u")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "KiUHqiz", "i")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "bbkrtfdoiyxyz", "")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "BSco", "")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "ttztxuxzzzrttt", "u")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "xyzabcDEFgEhi", "E")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "yseRyRBzbRTzbcDEFzyiYqwertyDEFyi", "E")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnne", "o")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "zbcdafgheyzzodzbcdafgheyzzouzzzauzzzza", "e")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "QWERRTzbcDEFyiEYqwerty", "e")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "RQWERTzbcDEFEyiYqwertYy", "e")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "xyzazbccDE", "a")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "kobbkrrtfdoiyyyiuyoxnne", "o")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "azbcdafghijzouzzza", "i")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "azbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "kobbkrttttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrtttoxnn", "o")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytettxuxzzzrttt", "u")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "zbcdafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "xyzazbcFyibbkrtfdoiyyiuzbbkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwertyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "QWERTzbcDEFzyitYqwerty", "e")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "tttuxiozmcnrvxaxeeeeekzpwiktglbghzbcDEFyiojxxwnovdsmrqajx", "a")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "xyzazbccDzbcdafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzaE", "e")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "QWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwerty", "e")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "zbDEFyi", "E")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "QYPV", "")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "WQWE", "")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "QWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYy", "e")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "QWERTzbcDErty", "E")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "RQWERTzbcDEFEyiYqwertYQWERTzbcDEFyiYqwertYy", "e")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "xyzxyzazbcDEFyiabcDEFgEhi", "E")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "QWERTzbcDEFzyiYqwertQy", "e")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "zbcgdafghzbcdafdgheyzzouzzzauzzzza", "e")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "QWErRTzbcDEFzyierty", "E")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "QEWERTzbcDErtyYqwerty", "e")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "xyzazbccDzbcdafzbcdafgheyzzouzzzaghijklmnopazbcdafghijzouzzzarstQWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYyuvwxeyzzouzzzaE", "e")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "UVWXXYZuvwxya", "u")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "zyzzay", "a")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvsxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajx", "a")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "xyzazzzqaiozzzbcDEFgEhi", "E")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "xyzazbcDEFyiQWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYy", "e")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "azbcdafgzza", "a")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "xyztazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "QWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwerty", "e")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "ttttxuxzzzrtazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzzat", "a")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzza", "e")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "bbkrtfdoiyyiuzbcdafghQWERTzbcDEFyixyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttYqwertyeyzzouzzzay", "a")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "yseRBkobbkrtfdkozbcdafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzaiyytttxtiuyoxnne", "o")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "zbcdafghijklmnoprstuvwxeyyseRyRBzbRTzbcDEFzyiYqwertyDEFyizzouzzza", "i")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "abcdefftttxteedcbtttuxiozmcnrvxaxeeeeekzpwiktglbghzbcDEFyiojxxwnovdsmrqajxa", "a")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "p", "")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "QEWERTzbcDErtywYqwerty", "e")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzrttt", "u")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "RQWERTzbcWDEFEyiYqwertYQWERTzbcDEFyiYqwertYy", "e")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzayzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "xyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwertyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnone", "o")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "zbzzzqaiozzzRqwertzyDEFyi", "E")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabczbcdafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzaDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "kobbkobbkrtfdoiyyyiduyoxnnekrtfdoiyyyiuyoxnone", "o")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "bbkrtfdoiyyy", "")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "QWERTzbcDEFyiYqwertyYy", "e")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "ttttx", "")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiaiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzayzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "kobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetx", "e")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "yseRyyB", "e")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnnepqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwlleyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "ttttxuxxzzzrttt", "u")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "bbkrtfdoiyyz", "")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijxyzazzzqaiozzzbcDEFgEhiklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnnepqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "zkobbkrtfdoiyyyiuyoxnnebcdafgheyzzouzzza", "e")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "abcdeffededcba", "e")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "kobbkrtfdoiyyiuyrtfdyiuyoxnne", "o")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "UVWXwYZuvwxya", "u")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "tbbkrtfdoiyyztttxuxkobbkrtzzrttt", "o")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "xyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTtttxuxtzQWERTzbcDEFyiYqwertyzzrtttzbcDEFyyiYqwertyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayzbcDEFyiYqwertyeyzzouzzzaytettxuxzzzrttt", "u")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzzzzaytettxuxzzzrttt", "u")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "tttuxiozmcnkrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "zbzzzqaiozzzRTzbcDEFzyiYqwertzyDEFyiYqwerty", "e")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "zbcdafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzz", "e")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "QeWERTYqwerty", "e")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqtajx", "a")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttirrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "tttuxiozmcnrvxaxazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcgdafghzbcdafdgheyzzouzzzauzzzzafzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "zbcdafghijklmnoprstuuvwxeyzzouzzza", "e")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "zbcdafgheyzzozbcdafgheyzzouzzzauzza", "e")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "zbcdtttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqtajxafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "bbkbrtfdoifyyz", "")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "xyzbbkrtfdoiyyyxyzazbcDEFyiabcDEFgEhi", "E")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "zbDEF", "E")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "ttt", "")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "ysseRyyB", "e")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "kobbkrtfduyoxnne", "o")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "zbcdafzbcdafgheyzzouzzzaghigjklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "yseRBkobbkrtfdxyzababcdeffededcbacDEFghioiyyiuyoxnne", "o")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "xyzazbcFyibbkrtfdoifyyiuzbcdafghQWERTxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzzzzaytettxuxzzzrttt", "u")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "azbcdafghijzouzzzza", "i")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "QWERRTzbcDEFyiEYqweyrty", "e")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "QWUVWXYZuvwxya", "u")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "QWERTzbcazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaDEFyiYqwerty", "e")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "ysseRyByB", "e")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "xyzazbccDzbcdafzbcdafgheyzzouzzzaghijklmnopazbcdafghijzouzzzarstQWERTzbQWERTzbcDEFyseRBkobbkrtfdoiyyiuyoxnneyiEYqwertycDEFyiYqwertYyuvwxeyzzouzzzaE", "e")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "ysseRyByBB", "e")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "xyzazbcFyibbkrtfdoiyyiukzbcdafghQWERTxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayzbcDEFyiYqwertyeyzzouzzzaytettxuxzzzrttt", "u")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "zBScobDEF", "E")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "tttxuxzzzrtttttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrttt", "e")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "zbcdafgheyzzbbkrtfdoiyyzodzbcdafgheyzzouzzzauzzzza", "e")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "kobbkrrtfdoiyyyiuyoxnnne", "o")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "seRyRQWERTzbcWDEFEyiYqwertYQWERTzbcDEFyiYqwertYyB", "e")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "yseRByyB", "e")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "zbzbzzzqaiozzzRqwertzyDEFyicdafgheyzzozbcdafgheyzzouzzzauzza", "e")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "bbkrtfdoixyzazbcDEFyiQWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYyyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayzbcdafzbcdafgheyzzouzzzaghigjklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxmrqtajx", "a")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "zbcdafgheyzzozbcdafgheyzzouzzzauzzztttuxiozmcnrvxaxeeeeekzpwxiktglbghojxmrqtajx", "a")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "bboiyyiuy", "")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "dSJxyzazbcDEFyiXDCfwPU", "i")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "bbkrkooxnnetfdoiyxyz", "e")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "zbzzzqysseRyyBiozzzRqwertzyDEFyi", "E")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvzouzzza", "o")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "kobrbkrtfdoiyyiuyrtrfdoiyyykobbkrtfdoiyyiiuyoxunnee", "u")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "xyzbbkrtfdoiyyyxzbcdafgheyzzozbcdafgheyzzouzzzauzzztttuxiozmcnrvxaxeeeeekzpwxiktglbghojxmrqtajxyzazbcDEFyiabcDEFgEhi", "E")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "zbDseRyRQWERTzbcWDEFEyiYqwertYQWERTzbcDEFyiYqwertYyBDEF", "E")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "kobbkrtfdoiysseRyyByyiuyrtfdyiuyoxnne", "o")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghorjxxwnovdsmrqajx", "a")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzamgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghorjxxwnovdsmrqajx", "a")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "kxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayiyyiiuyoxne", "o")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "RQyWERTzbckobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetxDEFEyiYqwertYy", "e")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "QWERTzbcDEFFzzyierty", "E")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "QWERTzbcDEFzyiYqwerxyzabcDrEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcgdafghzbcdafdgheyzzouzzzauzzzzafzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvnlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "zbcgdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnne", "o")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "tttuxiozQWERTzbcDErtymcnkrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "xttttxuxzzzrtttzazbcDEFyi", "E")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "UVWXwxUya", "U")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEQWERTYqwertyzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakreteptxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqaajx", "o")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "WQW", "")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "QWErRTzbcDDEFzyierty", "E")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiaiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopgzzzqaiozzzlbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzayzzaybcdafghQWERTzbcDEFyiYqwertyeyzztouzzzayapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwikxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghimjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "yssRyBBB", "")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyifghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "bbkrtfdoiyyiuzbcdafghQWERTzbcDEFyixyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzKiUHqizzaytttxuxzzzbbkrtfdoiyyytyeyzzouzzzay", "a")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "tttt", "")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "ttxttxuxzzzrttt", "u")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqtkobbkrtfdoiyyyiuyoxnneajx", "o")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "tttuxiozmcnrvxaxazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "xyzbbkirtfdoiyyyxyzazbcDEFyiabcDEFgEhi", "E")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "azbcdafghijzfouzzzza", "i")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "QeWERTYqwert", "e")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "KadH", "a")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "xttttxuxzzzrtttyzazbcDEFyiQWERRTzbcDEFyiEYqwerty", "e")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "ysseRytttuxiozmcnkrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajxByBB", "a")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "kobbkrtfdoiysseRyyByyiuyrtfdyiutyoxnne", "o")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuttttxuxzzzrtttyoxnne", "o")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "yseRyyBxyzazbcFyibbkrtfdoiyyiuzbcdbboiyyiuyt", "i")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "QWERTzbcazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrErrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaDEFyiYqwerty", "e")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "bazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnnepqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzabkbrtfdoiyxyzabcDEFghi", "E")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "tbbkrtfdoiyyztttxuxkobbkrtzzrtzbzzzqaiozzzRqwertzyDEFyitt", "i")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFzbDEFyiyiYqwertyeyzzouzzzaytttxuxzrttt", "u")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "QWErRTzbcDDEFzyiertty", "E")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "abcdeffededfcba", "e")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEgFyiYqweabcdeffededfcbartyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "ttttt", "")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "tbbkryseRyyBtfdoiyyztttxuxkobbkrtzzrtzbzzzqaiozzzRqwertzyDEFyitt", "i")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "xyzlmnzbcdafzbcdafgheyzzouzzzaghigjklmnoprstuvwxeyzzouzzzaprstuvwxeyzzouzzzaFghi", "a")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "QWEQWERTzbcazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaDEFyiYqwertyerty", "e")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "xattttxuxzzzrtttzazbcDEFyi", "E")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "QWERTzbcDEFzyiYqwerxyzabcDEzstuvwxey", "e")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkuriiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "ysseRyy", "e")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "xyzazzzazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaqaiozzzbcDEFgEhi", "E")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "zbzzzqaiozzzRqwerQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwertyFyi", "e")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "zbcDEFy", "E")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "ttttxuxzzzrtazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfQWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzaFghitywmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzzat", "a")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "bbkrtfkdoiyyz", "")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "ttttxuxxzzzrtttt", "u")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "xttttxuxzzcDEFyi", "E")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "ttxttxuxztbbkryseRyyBtfdoiytttxuxkobbkrtzzrtzbzzzqaiozzzRqwertzyDEFyittttt", "i")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "ttzrttxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttt", "u")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwikQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwertytlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "kobbzbcdafzbcdafgheyzzouzzzaghigjklmnoprstuvwxeyzzouzzzaiyyyiduyoxnnekrtfdoiyyyiuyoxnone", "o")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijxyzazzzqaiozzzbcDEFgEhiklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnnepqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxxyzazbccDzbcdafzbcdafgheyzzouzzzaghijklmnopazbcdafghijzouzzzarstQWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYyuvwxeyzzouzzzaEeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrdSJxyzazbcDEFyiXDCfwPUqajxghijzouzzza", "i")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "WQWazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaE", "i")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "tttuxiozmcnrvxaxeeeeekzpxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzrtttghojxmrqtajx", "a")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "yseRBkodedcbacDEFghioiyyiuyoxnne", "o")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "zbcdafghijklmnvoprstuuvwxeyzzouzzza", "e")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "zbcgdafghzbcdafdgheyzzouzzzauzzzzakobbkrQWERTzbcDEFzyitYqwertyrtfdoiyyyiuyoxnne", "o")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "WW", "")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "akeobbkrrtfdoiyyyiuyoxnnebcdtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretebbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxefftttxteedcba", "e")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "xyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwerytyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "UVxWXYZuvwxya", "u")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "zbcgdafghzbcdafdgheyzzouzzzauzzzzakobbkrkobbkrtfdoiysseRyyByyiuyrtfdyiutyoxnnerotfdoiyyyiuyoxnne", "o")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "zbzzzqysseRyyeBiozzzRqwertzyDEFyi", "E")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknfsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "RYQWERTzbcDEFEyiYqwertYy", "e")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "zbcdafgheyzzbbkcrtfdoiyyzodzbcdafgheyzzouzzzauzzzza", "e")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "WQWpE", "")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "xyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwertyeyzzouzyzzaybcdafghQWERTzbcDEbFyiYqwertyeyzzouzzzay", "a")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "ztzzzaa", "")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwikQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwertytlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpbbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaywiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "RyB", "")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxmzzzqaiozzzrqtajx", "a")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "kobbkrtfdoiyyyiuyoxne", "o")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyifghQWERTzbcDEFyiYqwertyeyzzouzzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYkobbkrtfdoiysseRyyByyiuyrtfdyiuyoxnneqwertyeyzzouzzzayssRyBBBytttxuxzrttt", "u")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEgFyiYqweabcdxttttxuxzzzrtttzazbcDEFyieffededfcbartyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "QWErRTzbcDDEFzyierttytttxuxzzzrtttttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrttt", "e")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "tttuxiozmcnrvxaxeeeeekyseRByyBzpwxiktglbghojxxwnovdsmrqaajx", "o")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "xyzbbkirtfdoiyyyxyzazbcDhEFyiabcDEFgEhi", "E")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "tttuxiozmcnrvxaxeeeeekyseRByyBzpwxiktsmrqaajx", "i")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "QEWERTzbYcDErtywYqwerty", "e")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "kobbkrtkfduyoxnzbDEFne", "E")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "tttuxiozmcnrvxaxeeeceekzpwxiktglbgQWERTzbcDErtyhojxmzzzqaiozzzrqtajx", "a")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "tttuxiozmcnrvxaxyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTtttxuxtzQWERTzbcDEFyiYqwertyzzrtttzbcDEFyyiYqwkobbkrtfdoiyyyiuyoxnneertyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayxeeeeekyseRBByyBzpwxiktsmrqaajx", "i")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "QWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEtYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwerty", "e")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "kobyrbkrtfdoiyyiuyrtrfdoiyyykobbkrtfdoiyyiiuyoxunnee", "u")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "QWERTzbazabcDEzstuvwxey", "e")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhttztxuxzzzrtttiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "zbcdafgheyzzozbcdatttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqajxfgheyzzouzzzauzza", "e")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "ZnjGWPk", "")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "czBScobDEF", "E")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "zbcdafgheyzzbbkrtfdoiyyzodzbcdafgheykobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetxzzouzzzauzzzza", "e")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcgdafghzbcdafdgheyzzouzzzauzzzzafzhhvyscurovmxebakretepxhapqjriulawfnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvnlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "tbbkryseRyyBtfdoiyyztttxuxkobbkrtzzrtzbzezzqaiozzzRqwertzyDEFyitt", "i")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "abcdeffQWERTzbQWERTzbcDEFyiEYqwertycDEFyiYqwertYyededfcba", "e")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "zbzzzqaiozzzRqzwertzyDEFyi", "E")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "kobbkrttkobbkrrtfdoiyyyiuyoxnneTzbcDEFyiYqwertyzzrtttoxnn", "o")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "kobbkobbkrtfdoiyyyiQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwertyuyoxnnekrtfdoiyyyiuyoxnne", "o")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "xttttxuxzzzrtttyzazb", "a")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "kobbkobbkrtfdoiyyyiQWERzbcdafgheyzzodzbcdafgheyzzoxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiuzzzauzzzzaTzbcDEFyiEYqwertyuyoxnnekrtfdoiyyyiuyoxnne", "o")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "zbzcdafghezyzzouzzza", "e")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "xyzazzzqaiozzzbcDEFgEhEi", "E")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "ttxttxuxzzzrztt", "u")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqmrqajx", "a")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEgFyiYqweabcdxttttxuxzzzrtttzazbcDZnjGWPkytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "zbcdafgheyzzbbkrtfdoiyyzodzbcdafgheykobbkrtfdxyzabcDazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvzouzzzaghoiyyiuyoxnnetxzzouzzzauzzzza", "e")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "yseRyRBzbRTzbttttxuxzzzrtttcDEFzyiYqwertyDEFyi", "E")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "kobbkrrtfdoiyyyzbcdafgheyzzozbcdafgheyzzouzzzauzzztttuxiozmcnrvxaxeeeeekzpwxiktglbghojxmrqtajxiuyoxnnne", "o")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "xyzazbcFyiyseRBkobbkrtfdoiyyiuyoxnnebbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxxzzzrttt", "u")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "kobbkobbkrtfdoiyyyiuyoxnnekseRyBzrtttyoxnne", "o")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiaiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzayzzaybcdafghQWERTzbcDEFyiYqwerttxttxuxzzzrtttxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "WE", "")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "tttuUVxWXYZuvwxyaxiozmcnrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "Kqiz", "i")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "yseRBkobbkrtfdxyzababcdeffededcbacDEFghioiQWERTzbcDEFyiYqwertyYyyyiuyoxnne", "o")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "ysextiuyoxnne", "o")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "zbcdtttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnUVWXYZuvwxyaovdsmrqRYQWERTzbcDEFEyiYqwertYytajxafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzza", "e")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "ttztxuxzzzrtttazbcdafghijzouzzza", "i")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "zbcdafgheyzzozbcdafgheyzzzouzzzauzza", "e")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "RQyWERTzbckobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetxabcdefftttxteedcbtttuxiozmcnrvxaxeeeeekzpwiktglbghzbcDEFyiojxxwnovdsmrqajxaDEFEyiYqwertYy", "e")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "QWERTzbcazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrErrzkurifpqjyypugyhiiixyrzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaDEFyiYqwerty", "e")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "yseRBkodeodcbacDEFghioiyyiuyoxnne", "o")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "WQWpExyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTtttxuxtzQWERTzbcDEFyiYqwertyzzrtttzbcDEFyyxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzaFghiqwertyeyzzouzzzay", "a")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "QWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEtYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfty", "u")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "tttuxiozQWERkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnoneovdsmrqajx", "a")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjygypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzamgwondjofmzhhvyscurovmxebRyBakretepxhaxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghipqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghorjxxwnovdsmrqajx", "a")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "AaXcik", "i")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "yseRBkodDEFghnne", "E")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "rds", "")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "tttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzamFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "ttttxuxzzzrtaxyzxyzazbcDEFyiabcDEFgEhizbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzzat", "a")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "RQyWERTzEbckobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetxDEFEyiYqwertYy", "e")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "kobbkrtfdoiyyiuyoxtttuxiozQWERkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnoneovdsmrqajxnne", "a")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "tttuxiozmcnrvxaxeeeeekzpwiktglbghoojxxwnovdsmrqajx", "a")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyyiuyoxnone", "o")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "QWERTzbcDEFzyiYqwerxyzabcDEzbbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwikQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvtttxuxzQWERTzbcDEFyiYqwertyzzrtttdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwertytlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurxovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzouzzza", "i")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "yseysseRytttuxiozmcnkrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajxByBBRBkobbkrtfdoiyyiuyoxnne", "o")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "bbbkrtfdoiyxyz", "")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "QWERRTzbcDEDFyiEYqweyrty", "e")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlfzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "QWERzbcnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwerty", "e")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "xyzbbkirtfdoiyyyxyzazbcDhEFyiabcDEFgEczBScobDEFhi", "E")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "tttuxiozmcnrvxaxeeeeekzpwxiktglbghojxxwnovdsmrqtkobbkrtfdoiyyyiiuyoxnneajx", "o")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "zbcdafgheyzzozbcdafgheyzzouzzzauzzztttuozmcnrvxaxeeeeekzpwxiktglbghojxmrqtajx", "a")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "kobbkrtfdxyzabcDEzbcydafghijkmnoprstuvwxeyzzouzzzaFghioiyyiuyoxnne", "o")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlfzhkemjxbopglbghojxxwnxjyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "xyzabcDEzbcydafghijklmnoprstuvwxeyzzoiuzaFghi", "a")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "abcdeffQWERTzbzbcgdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnneQWERTzbcDEFyiEYqwertycDEFyiYqwertYyededfcba", "e")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "WQ", "")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijxyzazzzqaiozzzbcDEFgEhiklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnbbkrtfdoiyyiuyhpbcttrrrzkurifkobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyyiuyoxnnepqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdpzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "tttuxiozmcnrvxaxeeeeekzpwxiktglbhghojxmrqtajx", "a")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "QeWERTYqwQert", "e")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "QxyzabcDEFgEhiWERTzbcDEFzyiYqwerty", "e")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "pp", "")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktzbzzzqaiozzzRqzwertzyDEFyilvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "xyzxyzaxzbcDcDEFgEhi", "E")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "yseRBkodeodcbacDEFoghioiyytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqmrqajxiuyoxnne", "o")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "zbczbzzzqaiozzzRqwerQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwertyFyigdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnne", "o")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "tbbkryseRyytttuxiozmcnrvxaxazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeeeeekzpwiktglbghojxxwnovdsmrqajxBtfdoiyyztttxuxkobbkrtzzrtzbzezzqaiozzzRqwertzyDEFyitt", "i")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafxghQWERTzbcDEgFyiYqweabcdxttttxuxzzzrtttzazbcDZnjGWPkytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "Qrty", "")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "ttUVxWXYZuvwxyatuxiozmcnrvxaxeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "WQWazbcdafghifjzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqahijzouzzzaE", "i")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaabbbkrtfdoiyxyzaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgiheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxrqajxghijzouzzzQWErRTzbcDDEFzyierttytttxuxzzzrtttttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrttta", "e")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "xttttxuxzzzrtttyzaxzbcDEFyi", "E")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "tttxuxzQWERTzBScobcDEFyiYqwertyzzrttt", "e")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "zbczbzzzqaiozzzRqwerQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaThzbcDEFyiEYqwertyFyigdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnne", "o")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "QWERTzbccDEFyiYqwertYy", "e")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "zbcdafghazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwikxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghimjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeyzzouzzza", "i")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "abcdefftttxtazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeedcba", "i")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "QWEQWERTzbcazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaDEFyiYqwertyerty", "e")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "tttuxiozmcnrvxaxeeeeekzpbbkrtfdoiyyyxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyezbcdtttuxiozmcnrvxaxeeeeekzpwxiknUVWXYZuvwxyaovdsmrqRYQWERTzbcDEFEyiYqwertYytajxafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzayzzouzzzaytttxuxzrtttghojxmrqtajx", "a")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "tttuxiozmcnrvxaxesnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaatqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxxbopglbghojxxwnovdsmrqajx", "a")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyzbczbzzzqaiozzzRqwerQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwertyFyigdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnneyiuyoxnne", "o")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "xyzazbcFyibbkrtfdoiyyiuzbbzxyzlmnzbcdafzbcdafgheyzzouzzzaghigjklmnoprstuvwxeyzzouzzzaprstuvwxeyzzouzzzaFghiuzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzay", "a")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "azbcdafghzijzouzzzza", "i")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "tttuxiozmcnrvxaxazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdnzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzzaeeeeekzpwiktglbghojxxwnovdsmrqajx", "a")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "kobbkobbkrtfdoiyyyiQWERzbcdafzauzzzzaTzbcDEFyiEYqwertyuyoxnnekfrtfdoiyyyiuyoxnne", "o")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "tttxtt", "")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "zttzzzaa", "")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "RQWERTzbcDYiEFEyiYqwertYy", "e")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "RQWERTzbcWDExyzazbcFyibbkrtfdoiyyiuzbbzkrtfdoiyyiuzbcdafghQWERTzbcDEFyyiYqwertyeyzzouzyzzaybcdafghQWERTzbcDEFyiYqwertyeyzzouzzzayFEyiYqwertYQWERTzbcDEFyiYqwertYy", "e")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "ysseRyBkobbkrtfdxyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghoiyyiuyoxnnetxyB", "e")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "xttttxuxzzzrtttyzazbcDEFzyi", "E")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "xyzazbccDzbcdafzbczdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzaE", "e")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "kobbkrttkobbkrrtfdoiyyyiuyoxKiUHqiznneTzbcDEFyiYqwertyzzrtttoxnn", "o")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "tttuxiozmcnrvxaxeeeeekzpbbkrtfdoiyyyxyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyezbcdtttuxiozmcnrvxaxeeeeekzpxyzazbcFyiyseRBkobbkrtfdoiyyiuyoxnnebbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertyeyzzouzzzaytttxuxxzzzrttthwxiknUVWXYZuvwxyaovdsmrqRYQWERTzbcDEFEyiYqwertYytajxafzbcdafgheyzzouzzzaghijklmnoprstuvwxeyzzouzzzayzzouzzzaytttxuxzrtttghojxmrqtajx", "a")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "xyzbbkirtfdoiyyyxyzazbcDEFyiiabcDEFgEhi", "E")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "tttuxiozmcnrvxaxeeeeekzpwikttztxuxzzzrtttazbcdafghijzouzzzatglbghzbcDEFyiojxxwjnovdsmrqajx", "a")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "azbhcdafghijzouzzza", "i")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, "azbcdafghijzouzzzaazbcdaftttuxiozmcnQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzawTzbcDEFyiEtYtttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovsmrqajxqwertyrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrqajxghijzouzzza", "i")
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, "kobbkobbkrtfdoiyyyiuyoxnnekrtfdoiyyzbzczbzzzqaiozzzRqwerQWERzbcdafgheyzzodzbcdafgheyzzouzzzauzzzzaTzbcDEFyiEYqwertyFyigdafghzbcdafdgheyzzouzzzauzzzzakobbkrrtfdoiyyyiuyoxnneyiuyoxnne", "o")
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, "QWERTzbcDEFzyiYqwerxyzabcDEzbcydafghijklmnopxyzazbcFyibbkrtfdoiyyiuzbcdafghoQWERTzbcDEgFyiYqweabcdxttttxuxzzzrtttzazbcDEFyieffededfcbartyeyzzouzzzaytttxuxzzzrtttrstuvwxey", "e")
    puts "ok 1008 HEP_OK_TOKEN"
    check(1009, "NZDMITxGSp", "I")
    puts "ok 1009 HEP_OK_TOKEN"
    check(1010, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxweeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyzbzzzqaiozzzRqzwertzyDEFyiYyuvwxeyzzouzzzaEeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghojxxwnxyzabcDEFgEhiovdsmrdSJxyzazbcDEFyiXDCfwPUqajxghijzouzzza", "i")
    puts "ok 1010 HEP_OK_TOKEN"
    check(1011, "azbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaxeeeeekzpwiktazbcdafghijzouzzzaazbcdaftttuxiozmcnrvxaUVWXYZuvwxyaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaabbbkrtfdoiyxyzaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwwcyjxkiyhfwmbvdzmssxxpwdoaynylrlzhkemjxbopglbghojxxwnovdsmrqajxghijzzbcdafgiheyzzodzbcdafgheyzzouzzzauzzzzaouzzzalvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaaaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofzhhvyscurovmxebakretepxhapqjriulawnpeyxvlanufkwcyjxkiyhfwmbvdzmssxxrqajxghijzouzzzQWErRTzbcDDEFzyierttytttxuxzzzrtttttxuxkobbkrtfdoiyyiuyoxnnetzQWERTzbcDEFyiYqwertyzzrttta", "e")
    puts "ok 1011 HEP_OK_TOKEN"
    check(1012, "xyzazbcFyibbkrtfdoiyyiuzbcdafghQWERTzbcDEFyiYqwertytttuxiozmcnrvxaxeeeeekzpwiktlvbjjvydknsnhpbcttrrrzkurifpqjyypugyhiiixyzabcDEzbcydafghijklmnoprstuvwxeyzzouzzzaFghiiiiiiiiiiiinprlxfaaauaaaaaaaaztqdwllntofsacsitzzlcnvtvlztxxmgwondjofmzhhvyscurovmxebakretepxhapqjriulawnpeyxvlnufkwcyjxkiyhfwmbvdzmssxxpwoaynylrlzhkemjxbopglbghorjxxwnovdsmrqajxeyzzouzzzaytttxuxzrttt", "u")
    puts "ok 1012 HEP_OK_TOKEN"
  end
end
