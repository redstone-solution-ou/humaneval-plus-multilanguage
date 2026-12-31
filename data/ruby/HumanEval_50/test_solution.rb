require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = decode_shift(s)
    assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, "tantywccpjkimslotpzs", "oviotrxxkefdhngjokun")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "clknfxdnox", "xgfiasyijs")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "dtzqyosaovdbafbg", "youltjnvjqywvawb")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "dffjvztknohzf", "yaaequofijcua")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "brhkdngfwd", "wmcfyibary")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "amlcrporykmgbhzctpnh", "vhgxmkjmtfhbwcuxokic")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "ondbgojmipwoofzeyrh", "jiywbjehdkrjjauztmc")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "atobiwyiitrvhuctz", "vojwdrtddomqcpxou")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "kyrzjawonglfbsedmhmk", "ftmuevrjibgawnzyhchf")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "esusgpgnaelf", "znpnbkbivzga")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "jbocbcqiuggvenbq", "ewjxwxldpbbqziwl")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "zmmcumljlx", "uhhxphgegs")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "ibrcruwukgetv", "dwmxmprpfbzoq")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "ncbelcfjqcgxshtdiz", "ixwzgxaelxbsncoydu")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "xgcckzjdfp", "sbxxfueyak")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "gzlnmjjytxhydvy", "bugiheetosctyqt")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "zxlxfflljav", "usgsaaggevq")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "kfeabaemohxvodorv", "fazvwvzhjcsqjyjmq")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "kdfcevzlswkkmkwdrcrg", "fyaxzqugnrffhfrymxmb")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "oxtrmhyjjbm", "jsomhcteewh")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "bvhfetbvrspmepdqu", "wqcazowqmnkhzkylp")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "lycqknawupoydpve", "gtxlfivrpkjtykqz")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "vmbjsfxvtgjkxgvazub", "qhwenasqobefsbqvupw")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "ffkskhcrjnixkkdivamc", "aafnfcxmeidsffydqvhx")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "zszowxcyfksyaiov", "unujrsxtafntvdjq")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "mcqqnjopwar", "hxlliejkrvm")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "dkglzmaccvjlrjuhgmp", "yfbguhvxxqegmepcbhk")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "hudnjifakmaknaiwjjoz", "cpyiedavfhvfivdreeju")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "ppineedncm", "kkdizzyixh")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "nhnnpeyazv", "iciikztvuq")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "hfgrlomgpnzomltm", "cabmgjhbkiujhgoh")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "opejcxrnkfi", "jkzexsmifad")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "caocjafernbzwkerkjul", "xvjxevazmiwurfzmfepg")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "uenrgscamkc", "pzimbnxvhfx")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "ntphbmfuyhgxxekrh", "iokcwhaptcbsszfmc")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "lullbgnzzlpsf", "gpggwbiuugkna")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "nfzgyzvqkkkhqwoc", "iaubtuqlfffclrjx")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "rseeagndpy", "mnzzvbiykt")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "jzfmflvqsujn", "euahagqlnpei")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "zhemzjdbgmzhlojon", "uczhueywbhucgjeji")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "bejmmyaivqmztwx", "wzehhtvdqlhuors")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "dkrixwritnwanp", "yfmdsrmdoirvik")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "phbenxhnsrceqgo", "kcwziscinmxzlbj")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "lkwatqvqox", "gfrvolqljs")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "sodavpratfhciez", "njyvqkmvoacxdzu")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "rdbebqamnqnrojlyc", "mywzwlvhilimjegtx")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "qpcjvbttxkfoarmbgaj", "lkxeqwoosfajvmhwbve")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "buoybjwmnkca", "wpjtwerhifxv")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "zhsxvqgydfzom", "ucnsqlbtyaujh")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "ebqzwqwgczokyqlleqv", "zwlurlrbxujftlggzlq")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "zkblrdvzwzfcucl", "ufwgmyquruaxpxg")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "qhyokykhohqmbg", "lctjftfcjclhwb")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "ppivcuwwha", "kkdqxprrcv")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "tojlipluqsrqxmkl", "ojegdkgplnmlshfg")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "pmtxclojrsx", "khosxgjemns")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "ankmnlxytriytxuycfar", "vifhigstomdtosptxavm")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "vbxyasxabsgmm", "qwstvnsvwnbhh")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "nvscnydxnomkbhzo", "iqnxitysijhfwcuj")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "qnfhjywwxbewrtwqz", "liacetrrswzrmorlu")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "qcopkrvocdnbvok", "lxjkfmqjxyiwqjf")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "vmiimkfgpijybehf", "qhddhfabkdetwzca")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "umivhawwroqbi", "phdqcvrrmjlwd")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "ngtcnxdbfem", "iboxisywazh")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "rceydgerfqlcdjwqufp", "mxztybzmalgxyerlpak")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "xiwqysuzxhrok", "sdrltnpuscmjf")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "pbiutcflmhcatu", "kwdpoxaghcxvop")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "eigoipkfsygpkzdbfba", "zdbjdkfantbkfuywawv")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "pksrbhoobdcxuzztpry", "kfnmwcjjwyxspuuokmt")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "ufpgxygqut", "pakbstblpo")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "ruysajspjftawat", "mptnvenkeaovrvo")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "htltipbsjyeyd", "cogodkwnetzty")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "nbdcbfdwridowau", "iwyxwayrmdyjrvp")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "tmppfczqbbymxz", "ohkkaxulwwthsu")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "uozrdjywqt", "pjumyetrlo")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "hntgkfcaqplmvwigugcn", "ciobfaxvlkghqrdbpbxi")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "fjvtaauddtbfxyx", "aeqovvpyyowasts")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "oueajaaouchg", "jpzvevvjpxcb")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "xjnoxinpwjxfkdhypha", "seijsdikresafyctkcv")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "ydkfspcqqgoy", "tyfankxllbjt")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "zkhvcaficnsrpftfyacc", "ufcqxvadxinmkaoatvxx")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "uhvwguwpwp", "pcqrbprkrk")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "caqjqcvjknjpxvsh", "xvlelxqefieksqnc")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "jgartypykutysuu", "ebvmotktfpotnpp")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "kcjkljbqqqllnvvn", "fxefgewlllggiqqi")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "cyhmtsgqyz", "xtchonbltu")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "kfznlgufze", "fauigbpauz")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "evvyotysuo", "zqqtjotnpj")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "bszxdxfofeuqowuul", "wnusysajazpljrppg")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "fxrorccues", "asmjmxxpzn")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "fjbitcryrirgche", "aewdoxmtmdmbxcz")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "esmaafzdoathkfbr", "znhvvauyjvocfawm")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "nyglikurdgsrxppfaaaq", "itbgdfpmybnmskkavvvl")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "tbnxtryklhivaozovo", "owisomtfgcdqvjujqj")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "ysapkxzhoyt", "tnvkfsucjto")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "szmyeptvbecdu", "nuhtzkoqwzxyp")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "aehjjihebqyikhgbfdv", "vzceedczwltdfcbwayq")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "blxkxtkcpajpuyghrj", "wgsfsofxkvekptbcme")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "yfctlzlvmg", "taxogugqhb")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "ltlczacgtm", "gogxuvxboh")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "kenorgfepxvymu", "fzijmbazksqthp")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "abcdefghijklmnopqrstuvwxyz", "vwxyzabcdefghijklmnopqrstu")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "encoded message with shift", "zixjyzyihznnvbzirdocincdao")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "abcde", "vwxyz")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "vwxyz", "qrstu")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "hello world", "czggjirjmgy")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "the quick brown fox jumps over the lazy dog", "oczilpdxfiwmjriiajsiephknijqzmioczigvutiyjb")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "\u{e9}\u{ee}\u{f8}\u{fc}\u{f1}", "bgquj")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "", "")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "hello", "czggj")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "world", "rjmgy")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "the quick brown fox jumps over the abcdefghijklmnopqrstuvwxyzlazy dog", "oczilpdxfiwmjriiajsiephknijqzmioczivwxyzabcdefghijklmnopqrstugvutiyjb")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "\u{e9}\u{ee}\u{f8}\u{fc}hello world\u{f1}", "bgquczggjirjmgyj")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "worlencoded message with shiftd", "rjmgzixjyzyihznnvbzirdocincdaoy")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "abcdefghijklmnopqrsttuvwxyz", "vwxyzabcdefghijklmnoopqrstu")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "worhello worldld", "rjmczggjirjmgygy")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "worlencoded messagevwxyz with shift", "rjmgzixjyzyihznnvbzqrstuirdocincdao")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "worlencoded messagevtwxyz with shift", "rjmgzixjyzyihznnvbzqorstuirdocincdao")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "helleo", "czggzj")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "abcdefghijklmnopqrsttupvwxyz", "vwxyzabcdefghijklmnoopkqrstu")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "the quick brown fox jumps olazy dog", "oczilpdxfiwmjriiajsiephknijgvutiyjb")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "worello worl dld", "rjmzggjirjmgiygy")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "abcdefghijklmnopqrsttuvwxhello wo\u{e9}\u{ee}\u{f8}\u{fc}hello world\u{f1}rldyz", "vwxyzabcdefghijklmnoopqrsczggjirjbgquczggjirjmgyjmgytu")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "hoello world", "cjzggjirjmgy")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "\u{e9}vwxyz\u{ee}\u{f8}\u{fc}\u{f1}", "bqrstugquj")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "worldd", "rjmgyy")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "worlencoded messagetwxyz with shift", "rjmgzixjyzyihznnvbzorstuirdocincdao")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "abcdefghijklmnopqrsattupvwxyz", "vwxyzabcdefghijklmnvoopkqrstu")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "abcworld\u{f1}rldyz", "vwxrjmgyjmgytu")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "worello abcdew orl dld", "rjmzggjivwxyzrijmgiygy")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "abcdefghijklmnopqrstuvwxyzhelleo", "vwxyzabcdefghijklmnopqrstuczggzj")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "abcwlorldabcdefghijklmnopqrsattupvwxyz\u{f1}rldyz", "vwxrgjmgyvwxyzabcdefghijklmnvoopkqrstujmgytu")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "the quick brpown fox jumps olazy dog", "oczilpdxfiwmkjriiajsiephknijgvutiyjb")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "worello wor", "rjmzggjirjm")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "v", "q")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "worlencoded messagetwxyzt", "rjmgzixjyzyihznnvbzorstuo")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "bdce", "wyxz")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "worellco abcdew orl dld", "rjmzggxjivwxyzrijmgiygy")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "helllo", "czgggj")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "worhello worrldld", "rjmczggjirjmmgygy")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "worello worl ldld", "rjmzggjirjmgigygy")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "abcdefghijklworlencoded messagetwxyz with shiftmnopqrsttuvwxyz", "vwxyzabcdefgrjmgzixjyzyihznnvbzorstuirdocincdaohijklmnoopqrstu")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "abcwlorworello worl ldldghijkltmnopqrsattupvwxyz\u{f1}rldyz", "vwxrgjmrjmzggjirjmgigygybcdefgohijklmnvoopkqrstujmgytu")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "worencoded message with shifworello worl ldldtld", "rjmzixjyzyihznnvbzirdocincdarjmzggjirjmgigygyogy")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "encoded message wsith sft", "zixjyzyihznnvbzirndocinao")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "abcwlorldabcdenfghijklmnopqrsattupvwxyz\u{f1}rldyz", "vwxrgjmgyvwxyziabcdefghijklmnvoopkqrstujmgytu")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "vwxyhello woroldz", "qrstczggjirjmjgyu")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "worellrl dld", "rjmzggmgiygy")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "hellllo", "czggggj")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "worlencoded messagevwxyz with shivft", "rjmgzixjyzyihznnvbzqrstuirdocincdqao")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "abcdetfghijklworlencoded messagetwxyz with shiftmnopqrsttuvwxyz", "vwxyzoabcdefgrjmgzixjyzyihznnvbzorstuirdocincdaohijklmnoopqrstu")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "worellco abcdew orv dld", "rjmzggxjivwxyzrijmqiygy")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "wworlencoded messagevwxyz with shiftorldd", "rrjmgzixjyzyihznnvbzqrstuirdocincdaojmgyy")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "abcdefghijklmnopqrstuworlencoded messagetwxyz with shiftvwxyzhelleo", "vwxyzabcdefghijklmnoprjmgzixjyzyihznnvbzorstuirdocincdaoqrstuczggzj")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "worlvwxyzcoded messagevtwxyz with shift", "rjmgqrstuxjyzyihznnvbzqorstuirdocincdao")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "\u{e9}\u{ee}\u{f8}\u{fc}hello \u{f1}world\u{f1}", "bgquczggjijrjmgyj")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "encoded mwsith sft", "zixjyzyihrndocinao")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "wworlenccoded messagevwxyz with shiftorldd", "rrjmgzixxjyzyihznnvbzqrstuirdocincdaojmgyy")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "vwxyyz", "qrsttu")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "encoded mwsith ssft", "zixjyzyihrndocinnao")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "worlthe quick brpown fox jumps olazy dogvwxyzcoded messagevtwxyz with shift", "rjmgoczilpdxfiwmkjriiajsiephknijgvutiyjbqrstuxjyzyihznnvbzqorstuirdocincdao")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "worebcdew orl dld", "rjmzwxyzrijmgiygy")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "abcdefghijklmworlencoded messagevwxyz with shivftnopqrstuworlencoded messagetwxyz with shiftvwxyzhelleo", "vwxyzabcdefghrjmgzixjyzyihznnvbzqrstuirdocincdqaoijklmnoprjmgzixjyzyihznnvbzorstuirdocincdaoqrstuczggzj")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "worebcdew orl dworlencoded messagevwxyz with shivftld", "rjmzwxyzrijmgiyrjmgzixjyzyihznnvbzqrstuirdocincdqaogy")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "abc\u{f1}world\u{f1}rldyz", "vwxjrjmgyjmgytu")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "vwxyzwxz", "qrstursu")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "abcwlorldabcdefghijklmnopqrsazttupvwxyz\u{f1}rldyz", "vwxrgjmgyvwxyzabcdefghijklmnvuoopkqrstujmgytu")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "worlencoded messagevwxyz wishifft", "rjmgzixjyzyihznnvbzqrstuirdncdaao")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "worlddd", "rjmgyyy")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "worlthe quick brpown fox jumps olazy dogvwxyzcworlencoded messagevwxyz with shivftoded messagevtwxyz with shift", "rjmgoczilpdxfiwmkjriiajsiephknijgvutiyjbqrstuxrjmgzixjyzyihznnvbzqrstuirdocincdqaojyzyihznnvbzqorstuirdocincdao")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "worhdld", "rjmcygy")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "worelllrl dld", "rjmzgggmgiygy")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "abcddefthe quick brpown fox jumps olazy dogghijklmnopqrsttuv\u{ee}\u{f8}\u{fc}hello world\u{f1}rldyz", "vwxyyzaoczilpdxfiwmkjriiajsiephknijgvutiyjbbcdefghijklmnoopqgquczggjirjmgyjmgytu")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "abcdetfghijklworlencoded messagetwxyz with shiftmnopqrmsttuvwxyz", "vwxyzoabcdefgrjmgzixjyzyihznnvbzorstuirdocincdaohijklmhnoopqrstu")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "abcdde", "vwxyyz")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "worello worl lldldhelllo", "rjmzggjirjmgiggygyczgggj")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "worellrdld", "rjmzggmygy")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "encoded messagwworlencoded messagevwxyz wishifftsith sft", "zixjyzyihznnvbrrjmgzixjyzyihznnvbzqrstuirdncdaaondocinao")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "abcede", "vwxzyz")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "wworlencoded messagevwxgyz with shrldd", "rrjmgzixjyzyihznnvbzqrsbtuirdocincmgyy")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "worhello wold", "rjmczggjirjgy")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "abcdefghijmnopqrstuvwxyz", "vwxyzabcdehijklmnopqrstu")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "helabcwlorldabcdefghijklmnopqrsazttupvwxyz\u{f1}rldyzlllo", "czgvwxrgjmgyvwxyzabcdefghijklmnvuoopkqrstujmgytugggj")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "\u{e9}\u{ee}\u{f8}\u{fc}helwlo world\u{f1}", "bgquczgrgjirjmgyj")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "t fox jumps olazy dog", "oiajsiephknijgvutiyjb")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "abcddefthe quick brpown fox jumps olazy dogghijklm\u{e9}\u{ee}\u{f8}\u{fc}hello \u{f1}world\u{f1}nopqrsttuv\u{ee}\u{f8}\u{fc}hello world\u{f1}rldyz", "vwxyyzaoczilpdxfiwmkjriiajsiephknijgvutiyjbbcdefghbgquczggjijrjmgyjijklmnoopqgquczggjirjmgyjmgytu")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "the quick brown fox jumps oulazy do\u{e9}\u{ee}\u{f8}\u{fc}hello \u{f1}world\u{f1}g", "oczilpdxfiwmjriiajsiephknijpgvutiyjbgquczggjijrjmgyjb")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "\u{e9}\u{ee}worhello worldld\u{f8}\u{fc}\u{f1}", "bgrjmczggjirjmgygyquj")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "abc\u{f1}world\u{f1}rldoyz", "vwxjrjmgyjmgyjtu")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "the quick brown fox jumps over the abcdefghijklmnopqg", "oczilpdxfiwmjriiajsiephknijqzmioczivwxyzabcdefghijklb")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "the quick brown fox jumps overabcdefghijklmnopqrsattupvwxyz the abcdefghijklmnopqg", "oczilpdxfiwmjriiajsiephknijqzmvwxyzabcdefghijklmnvoopkqrstuioczivwxyzabcdefghijklb")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "abcwlorworlthe quick brpown fox jumps olazy dogvwxyzcworlencoded messagevwxyz with shivftoded messagevtwxyz with shiftldabcdefghijklmnopqrsazttupvwxyz\u{f1}rldyz", "vwxrgjmrjmgoczilpdxfiwmkjriiajsiephknijgvutiyjbqrstuxrjmgzixjyzyihznnvbzqrstuirdocincdqaojyzyihznnvbzqorstuirdocincdaogyvwxyzabcdefghijklmnvuoopkqrstujmgytu")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "worlencoded message with shiftwd", "rjmgzixjyzyihznnvbzirdocincdaory")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "abcworhdldddefthe quick brpown fox jumps orlazy dogghijklmnopqrsttuv\u{ee}\u{f8}\u{fc}hello world\u{f1}rldyz", "vwxrjmcygyyyzaoczilpdxfiwmkjriiajsiephknijmgvutiyjbbcdefghijklmnoopqgquczggjirjmgyjmgytu")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "worlencoded messagetwxyz with worlencoded message with shiftwdshift", "rjmgzixjyzyihznnvbzorstuirdocirjmgzixjyzyihznnvbzirdocincdaoryncdao")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "habworlencoded messagetwxyz with worlencoded message with shiftwdshiftcdeellllo", "cvwrjmgzixjyzyihznnvbzorstuirdocirjmgzixjyzyihznnvbzirdocincdaoryncdaoxyzzggggj")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "\u{e9}\u{ee}ld\u{f1}", "bggyj")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "encoded message wsith worlencoded messagetwxyz with worlencoded message with shiftwdshiftsft", "zixjyzyihznnvbzirndocirjmgzixjyzyihznnvbzorstuirdocirjmgzixjyzyihznnvbzirdocincdaoryncdaonao")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "worlencoded messagetwxyz witsh worlencoded message with shiftwdshift", "rjmgzixjyzyihznnvbzorstuirdoncirjmgzixjyzyihznnvbzirdocincdaoryncdao")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "t fos olazy dog", "oiajnijgvutiyjb")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "worleabcdefghijklmnopqrsttuvwxyzncoded message with shiftd", "rjmgzvwxyzabcdefghijklmnoopqrstuixjyzyihznnvbzirdocincdaoy")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "thequickbrownfoxjumpsoverthelazydog", "oczlpdxfwmjriajsephknjqzmoczgvutyjb")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "1a2d3g4j5m6p9s8v7y0z", "zvaybbcedhekhngqftyu")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "thequickbrownfoxjumpsoverthelazydog123", "oczlpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "a", "v")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "xyz", "stu")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "vwxyzabcdefghijklmnopqrstuvwxyz", "qrstuvwxyzabcdefghijklmnopqrstu")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "this is a test", "ocdnidniviozno")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "test input with spaces", "oznoidikpoirdocinkvxzn")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "is", "dn")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "abcdefghijklmnopqrstuvwxywithz", "vwxyzabcdefghijklmnopqrstrdocu")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "xyzxyz", "stustu")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "vwxyzabcdefghijklmnopqrstuyvwqxyz", "qrstuvwxyzabcdefghijklmnoptqrlstu")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "thequickxyzbrownfoxjumpsoverthelazydog", "oczlpdxfstuwmjriajsephknjqzmoczgvutyjb")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "jumpsoverthelazydog123", "ephknjqzmoczgvutyjbzab")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "xyxyzxyz", "ststustu")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "this", "ocdn")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "itthis", "doocdn")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "tihis", "odcdn")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "tihisis", "odcdndn")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "with", "rdoc")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "abcdefghijklmnopqrstuvwx", "vwxyzabcdefghijklmnopqrs")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "1a28d3g4j5m6p9s8v7y0z", "zvagybbcedhekhngqftyu")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "input", "dikpo")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "xyxzyzxyz", "stsutustu")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "1a28d3itthis6p9s8v7y0z", "zvagybdoocdnekhngqftyu")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "itthis is a test", "doocdnidniviozno")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "thequickbrownfoxjumpsoverthelazydoeg", "oczlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "xyxthequickbrownfoxjumpsoverthelazydoegyzxyz", "stsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustu")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "iput", "dkpo")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "abcdefghijklmnopqrstuvwhx", "vwxyzabcdefghijklmnopqrcs")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "thequickxyzbrownfoxjumpsoverthitthiselaznydog", "oczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjb")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "wihth", "rdcoc")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "iputabcdefghijklmnopqrstuvwx", "dkpovwxyzabcdefghijklmnopqrs")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "wit", "rdo")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "abcdewithfghijklwithmnopqrsinputtuvwiputx", "vwxyzrdocabcdefgrdochijklmndikpoopqrdkpos")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "spaces", "nkvxzn")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "thequickxyzbwihthrownfoxjumpsoverthdog", "oczlpdxfstuwrdcocmjriajsephknjqzmocyjb")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "xyxzzxyz", "stsuustu")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "thequickxyzbrownfoxjumpsoverthelazthis is a testydog", "oczlpdxfstuwmjriajsephknjqzmoczgvuocdnidnivioznotyjb")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "athequickbrownfoxjumpsoverthelazydoeg", "voczlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "1a28d3ihtthis6p9s8v7y0z", "zvagybdcoocdnekhngqftyu")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "abcdefghiabcdefghijklmnopqrstuvwxyzjklmhx", "vwxyzabcdvwxyzabcdefghijklmnopqrstuefghcs")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "tiabcdefghijklmnopqrstuvwxywithzlshis", "odvwxyzabcdefghijklmnopqrstrdocugncdn")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "vwxyzabcydefghijklmnopqrstuvwxyz", "qrstuvwxtyzabcdefghijklmnopqrstu")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "iathequibrhownfoxjumpsoverthelazhydoeg", "dvoczlpdwmcjriajsephknjqzmoczgvuctyjzb")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "abcdefghiabcdefbghijklmnopqrstuvwxyzjklmhx", "vwxyzabcdvwxyzawbcdefghijklmnopqrstuefghcs")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "spvwxyzabcdefghijklmnopqrstuyvwqxyzaces", "nkqrstuvwxyzabcdefghijklmnoptqrlstuvxzn")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "thequickxyzbrownfoxjumpsoverthelazthis", "oczlpdxfstuwmjriajsephknjqzmoczgvuocdn")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "awhx", "vrcs")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "abcdefghijklmnopqrinputstuvwx", "vwxyzabcdefghijklmdikponopqrs")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "abcdefghiabcdefghijklmnobpqrstuvwxyzjklmhx", "vwxyzabcdvwxyzabcdefghijwklmnopqrstuefghcs")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "thequickbrspvwxyzabcdefghijklmnopqrstuyvwqxyzacesownfoxjumpsoverthelazydoeg", "oczlpdxfwmnkqrstuvwxyzabcdefghijklmnoptqrlstuvxznjriajsephknjqzmoczgvutyjzb")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "xyxzyyzxyz", "stsuttustu")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "thequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthis", "oczlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdn")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "thequickxyzbrownfoxjumpsoverthelazyddog", "oczlpdxfstuwmjriajsephknjqzmoczgvutyyjb")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "tiabcdespacesfghijklmnopqrstuvwxywithzlshis", "odvwxyznkvxznabcdefghijklmnopqrstrdocugncdn")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "abcdewithfghivjklwithmnopqrsinputtuvpwiputx", "vwxyzrdocabcdqefgrdochijklmndikpoopqkrdkpos")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "athequickbrolwnfoxjumpsoverthelazydoeg", "voczlpdxfwmjgriajsephknjqzmoczgvutyjzb")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "thequickxyzbrownfoexjumpsoverthelazthis", "oczlpdxfstuwmjriajzsephknjqzmoczgvuocdn")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "iputabcdefghijklmnopqspvwxyzabcdefghijklmnopqrstuyvwqxyzacesrstuvwx", "dkpovwxyzabcdefghijklnkqrstuvwxyzabcdefghijklmnoptqrlstuvxznmnopqrs")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "awhwx", "vrcrs")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "abcdewithfghivjqrsinputtuvpwiputx", "vwxyzrdocabcdqelmndikpoopqkrdkpos")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "t", "o")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "1a28d3itthis6p9s8z", "zvagybdoocdnekhngu")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "jumpsoazspacesydog123", "ephknjvunkvxzntyjbzab")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "athezydoeg", "voczutyjzb")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "wihtjumpsoazspacesydog123h", "rdcoephknjvunkvxzntyjbzabc")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "iathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoeg", "dvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzb")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "witth", "rdooc")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "aabcdefghiabcdefbghijklmnopqr", "vvwxyzabcdvwxyzawbcdefghijklm")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "tiabcdefghijklmnopqrstuvwthequickxyzbrownfoxjumpsoverthelazyddogxywithzlshis", "odvwxyzabcdefghijklmnopqroczlpdxfstuwmjriajsephknjqzmoczgvutyyjbstrdocugncdn")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsois", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjdn")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "athequickbrownfoxjumpsoverthelapzydoeg", "voczlpdxfwmjriajsephknjqzmoczgvkutyjzb")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "abcdefghixjklmnopqrstuvwx", "vwxyzabcdsefghijklmnopqrs")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "sxyzaces", "nstuvxzn")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "abcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwx", "vwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrs")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "sxthis is a testyzaces", "nsocdnidnivioznotuvxzn")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "wihhth", "rdccoc")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "spacces", "nkvxxzn")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "tiabcdespaicesfghijklmnopqrstuvwxywithhzlshis", "odvwxyznkvdxznabcdefghijklmnopqrstrdoccugncdn")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "tiasbcdespacesfghijklmnopqrstuvwxywithzlshis", "odvnwxyznkvxznabcdefghijklmnopqrstrdocugncdn")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "thequickxyzbrownfoxjumpsoverthelazthis is stydog", "oczlpdxfstuwmjriajsephknjqzmoczgvuocdnidninotyjb")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "test", "ozno")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "xthequickxyzbrownfoxjumpsoverthitthiselaznydogyz", "soczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbtu")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "tiabcdefgihijklmnopqrstuvwxywithzlshis", "odvwxyzabdcdefghijklmnopqrstrdocugncdn")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "thxyxzyzxxyzyzequickbrownfoxjumpsoverthelazydoeg", "ocstsutusstutuzlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "athezydoegt", "voczutyjzbo")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "xvwxyzabcdefghijklmnopqrstuvwxyz", "sqrstuvwxyzabcdefghijklmnopqrstu")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "thequickxyzbrownfoxjumpsoverthelazsthis is sabcdefghijklmnopqrstuvwxyzog", "oczlpdxfstuwmjriajsephknjqzmoczgvunocdnidninvwxyzabcdefghijklmnopqrstujb")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "abcdewithfghivjklwithmnopqrsinnputtuvpwiputx", "vwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkpos")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "sabcdefghijklmnopqrstuvwxyzog", "nvwxyzabcdefghijklmnopqrstujb")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "abcdewithtestfghijklwithmnopqrsituvwiputx", "vwxyzrdocoznoabcdefgrdochijklmndopqrdkpos")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "spvwxyzabcdefghijklmnopqthequickbrownfoxjumpsoverthelazydog123rstuyvwqxyzaces", "nkqrstuvwxyzabcdefghijkloczlpdxfwmjriajsephknjqzmoczgvutyjbzabmnoptqrlstuvxzn")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "iwitthtthis is a test", "drdoocoocdnidniviozno")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "spvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzaces", "nkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxzn")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "jumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123", "ephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzab")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "abjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrstuvwx", "vwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnopqrs")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "thequickxyzbrownfoxjumpsoverthelazsthis", "oczlpdxfstuwmjriajsephknjqzmoczgvunocdn")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "wiiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegtth", "rddvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbooc")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "tthequickbrownfoxjumpsoverthelazydog123", "ooczlpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "xvwcxyzabcdefghijklmnopqrstuvwxyz", "sqrxstuvwxyzabcdefghijklmnopqrstu")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "athequickbrownbfoxjumpsoverthelazydoeg", "voczlpdxfwmjriwajsephknjqzmoczgvutyjzb")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "athequictkbrownbfoxjumpsoverthelazydoeg", "voczlpdxofwmjriwajsephknjqzmoczgvutyjzb")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "itwitthtthis is a testspaces", "dordoocoocdnidnivioznonkvxzn")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "abcdefghijkathequickbrolwnfoxjumpsoverthelazydoeglmnopqrstuvwxyz", "vwxyzabcdefvoczlpdxfwmjgriajsephknjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "thequickxyzbrownfoexjumpsoverthelazitthis is a testthis", "oczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnidnivioznoocdn")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "itthis tiabcdefghijklmnopqrstuvwxywithzlshisis a test", "doocdniodvwxyzabcdefghijklmnopqrstrdocugncdndniviozno")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "jumpsoverthelazydo23", "ephknjqzmoczgvutyjab")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "wihtjumpsoazspacesydawhwxog123h", "rdcoephknjvunkvxzntyvrcrsjbzabc")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "asbcdefghijklmnopqrstuvwhx", "vnwxyzabcdefghijklmnopqrcs")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "vwxyzabcdefghijklmnopqrstuyvwqxyisz", "qrstuvwxyzabcdefghijklmnoptqrlstdnu")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "abcdefghijklmqnopqrinputstuvwx", "vwxyzabcdefghlijklmdikponopqrs")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "doegyzxzyz", "yjzbtusutu")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "wiiathequibrhownfogxjumpsoverthexlaxyxzyzxyzzhydoegtth", "rddvoczlpdwmcjriajbsephknjqzmoczsgvstsutustuuctyjzbooc")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "vwxyzabcydefghijklmnoprs", "qrstuvwxtyzabcdefghijkmn")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "wihtjumpsoazspacesydawhwxo23h", "rdcoephknjvunkvxzntyvrcrsjabc")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "itwitthtthis", "dordoocoocdn")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "testthis", "oznoocdn")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "xythequickxyzbrownfoxjumpsoverthelazsthisxz", "stoczlpdxfstuwmjriajsephknjqzmoczgvunocdnsu")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "xyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyz", "stvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustu")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "aethezydoegt", "vzoczutyjzbo")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "watmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "rvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "sxthis", "nsocdn")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "itestydognpwihtjumpsoazspacesydog1z23hut", "doznotyjbikrdcoephknjvunkvxzntyjbzuabcpo")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "thequickxyzbrownfoexyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzxjumpsoverthelazthis", "oczlpdxfstuwmjriajzstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustusephknjqzmoczgvuocdn")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "iathequibrhownfoxjumpsuoverthelazhydoeg", "dvoczlpdwmcjriajsephknpjqzmoczgvuctyjzb")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "thequickbrownfoxjumpsoverthelazydo3", "oczlpdxfwmjriajsephknjqzmoczgvutyjb")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "thequickxyzbrownfoxjuiathequthequickxyzbrownfoexyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthis", "oczlpdxfstuwmjriajsepdvoczlpoczlpdxfstuwmjriajzstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdn")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "thequickbrspvwxyzabctthequickbrownfoxjumpsoverthelazydog123defghijklmnopqrstuyvwqxyzacesownfoxjumpsoverthelazydoeg", "oczlpdxfwmnkqrstuvwxooczlpdxfwmjriajsephknjqzmoczgvutyjbzabyzabcdefghijklmnoptqrlstuvxznjriajsephknjqzmoczgvutyjzb")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "aeethezydspaccesoegt", "vzzoczutynkvxxznjzbo")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "iwitthtthis", "drdoocoocdn")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "abcdefghijkathequickbrolwnfoxjumpscoverthelazydoeglmnopqrstuvwxyz", "vwxyzabcdefvoczlpdxfwmjgriajsephknxjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "uiput", "pdkpo")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "tewatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "athequickbrolwnfoxjumpswihtjumpsoazspacesydog123hoverthelazydoeg", "voczlpdxfwmjgriajsephknrdcoephknjvunkvxzntyjbzabcjqzmoczgvutyjzb")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "abcdefghiabcdefbghisjklmnopqrstuvwxyzjklmhx", "vwxyzabcdvwxyzawbcdnefghijklmnopqrstuefghcs")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "vwxyzabcydefgohijklmnopqrstuvwxyz", "qrstuvwxtyzabjcdefghijklmnopqrstu")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "hwihhthh", "crdccocc")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "thxyxzyzxxyzyzequickbrownfoxjumpsothequickxyzbrownfoxjumpsoverthitthiselaznydogverthelazydoeg", "ocstsutusstutuzlpdxfwmjriajsephknjoczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbqzmoczgvutyjzb")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "sxyzacethequickxyzbrownfoxjumpsoverthelazsthiss", "nstuvxzoczlpdxfstuwmjriajsephknjqzmoczgvunocdnn")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitathhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "testyzaces", "oznotuvxzn")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "1a28d3itthis36p9s8z", "zvagybdoocdnbekhngu")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "abcdefghijkavwxyzabcydefghijklmnoprsjumpsoverthelazydoeglmnopqrstuvwxyz", "vwxyzabcdefvqrstuvwxtyzabcdefghijkmnephknjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "tiabcdefghijklspvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesmnopqrstuvwxywithzlshis", "odvwxyzabcdefgnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznhijklmnopqrstrdocugncdn")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "thequickxyzbrownfoxjumpsovertheslazthis is a testydog", "oczlpdxfstuwmjriajsephknjqzmoczngvuocdnidnivioznotyjb")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "wt", "ro")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "test input with spacews", "oznoidikpoirdocinkvxzrn")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "testxthequickxyzbrownfoxjumpsoverthitthiselaznydogyzthis", "oznosoczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbtuocdn")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "hwihhthhh", "crdccoccc")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "thequickxyzbrthisownfoexjumpsoverthelazthis", "oczlpdxfstuwmocdnjriajzsephknjqzmoczgvuocdn")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "thequickxyzbrownfoxojumpsoveiputabcdefghijklmnopqspvwxyzabcdefghijklmnopqrstuyvwqxyzacesrstuvwxog", "oczlpdxfstuwmjriajsjephknjqzdkpovwxyzabcdefghijklnkqrstuvwxyzabcdefghijklmnoptqrlstuvxznmnopqrsjb")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "aeetheezydspaccesoeitestydognpwithequickxyzbrownfoxjumpsoverthelazthishtjumpsoazspacesydog1z23hutgt", "vzzoczzutynkvxxznjzdoznotyjbikrdoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvunkvxzntyjbzuabcpobo")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "vwyzabcdefghijklmnopqrstuyvwfqxyz", "qrtuvwxyzabcdefghijklmnoptqralstu")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "spaccces", "nkvxxxzn")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "vwxyzabcde", "qrstuvwxyz")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "splvwxyzabcdefghijklmnopqrstuycvwqxyzaces", "nkgqrstuvwxyzabcdefghijklmnoptxqrlstuvxzn")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "tihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrstuvwx", "odcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnopqrs")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "abcdewithfghivjklwithmnxvwcxyzabcdefghijklmnopqrstuvwxyzwiputx", "vwxyzrdocabcdqefgrdochisqrxstuvwxyzabcdefghijklmnopqrsturdkpos")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "wihytjumpsoazspacesydawhwxo23h", "rdctoephknjvunkvxzntyvrcrsjabc")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "abcdefghiabcdefghijklmnopqrstuvwxcyzjklmhx", "vwxyzabcdvwxyzabcdefghijklmnopqrsxtuefghcs")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "xyxthequickvbrownfoxjumpsoverthelazydoegyzxyz", "stsoczlpdxfqwmjriajsephknjqzmoczgvutyjzbtustu")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitattihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrsptuvwxhhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoodcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnkopqrsccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "abcdefghijkavwxyzabcydefghijkvwxyz", "vwxyzabcdefvqrstuvwxtyzabcdefqrstu")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "abcdefghithequickxyzbrownfoexjumpsoverthelazitthisvwxyz", "vwxyzabcdoczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnqrstu")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "itithis is a test", "dodocdnidniviozno")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "ttiabcdefgihijklmnopqrstuvwxywithzlshishis is a test", "oodvwxyzabdcdefghijklmnopqrstrdocugncdncdnidniviozno")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "ttimabcdefgihijklmnopqrstuvwxywithzlshishis is a test", "oodhvwxyzabdcdefghijklmnopqrstrdocugncdncdnidniviozno")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "tabcdewithfghivjklwithmnopqrsinnputtuvpwiputx", "ovwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkpos")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "abcdefghiabcdefbghisjklmnopqrstu1a28d3ihtthis6p9s8v7y0zvwxyzjklathequickhwihhthhbrolwnfoxjumpsoverthelazydoegmhx", "vwxyzabcdvwxyzawbcdnefghijklmnopzvagybdcoocdnekhngqftyuqrstuefgvoczlpdxfcrdccoccwmjgriajsephknjqzmoczgvutyjzbhcs")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "tiabcdespacesfghijklmnopqrstulshis", "odvwxyznkvxznabcdefghijklmnopgncdn")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "iputabcdefghijklmnopqrs1a28d3g4j5m6p9s8v7y0ztuvwx", "dkpovwxyzabcdefghijklmnzvagybbcedhekhngqftyuopqrs")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "vwxyzabcdefghtestthisijklmnopqrstuyvwqxyisz", "qrstuvwxyzabcoznoocdndefghijklmnoptqrlstdnu")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "xvxyz", "sqstu")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "iputabcdefghijklmnopqrstuvx", "dkpovwxyzabcdefghijklmnopqs")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "abcdefghiabcdefbghijklmnopqrstuvwxygzjklmhx", "vwxyzabcdvwxyzawbcdefghijklmnopqrstbuefghcs")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "abcttimabcdefgihijklmnopqrstuvwxywithzlshishis is a testdefghithequickxyzbrownfoexjumpsoverthelazitthisvwxyz", "vwxoodhvwxyzabdcdefghijklmnopqrstrdocugncdncdnidnivioznoyzabcdoczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnqrstu")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "ititsabcdefghijklmnopqrstuvwxyzoghis", "dodonvwxyzabcdefghijklmnopqrstujbcdn")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "abcduthxyxzyzxxyzyzequickbrownfoxjumpsoverthelazydoegiputefghijkathequickbrolwnfoxjumpscoverthelazydoeglmnopqrstuvwxyz", "vwxypocstsutusstutuzlpdxfwmjriajsephknjqzmoczgvutyjzbdkpozabcdefvoczlpdxfwmjgriajsephknxjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "vwxyzabcdefghijkplmnopqrstuvwxyz", "qrstuvwxyzabcdefkghijklmnopqrstu")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "thequickxyzbrownfoxojumpsoveiputabcdefghijklmnopqspvwxyzabcdefghijtihisklmnopqrstuyvwqxyzacesrstuvwxog", "oczlpdxfstuwmjriajsjephknjqzdkpovwxyzabcdefghijklnkqrstuvwxyzabcdeodcdnfghijklmnoptqrlstuvxznmnopqrsjb")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "abcdefghijkatlazydoeglmnopqrstuvwxyz", "vwxyzabcdefvogvutyjzbghijklmnopqrstu")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "ititsabcdefghijklmnopyqrstuvwxyzoghis", "dodonvwxyzabcdefghijktlmnopqrstujbcdn")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "abcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutx", "vwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcspos")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "ththequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisis a test", "ococzlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdndniviozno")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "athequickbrownfoxjumpsoverthelazydoe", "voczlpdxfwmjriajsephknjqzmoczgvutyjz")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "abcdefghijklmqnopqrinathequickbrownfoxjumpsoverthelapzydoegputstuvwx", "vwxyzabcdefghlijklmdivoczlpdxfwmjriajsephknjqzmoczgvkutyjzbkponopqrs")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "tiabcdefghijklmnopqrstuvwxywithzlshisis", "odvwxyzabcdefghijklmnopqrstrdocugncdndn")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "iathelazhydoeg", "dvoczgvuctyjzb")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "vwxyzabcdefghtestthisijklmnopqxrstuyvwqxyisz", "qrstuvwxyzabcoznoocdndefghijklsmnoptqrlstdnu")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "1a28da3itthis6p9s8v7yawhwxz", "zvagyvbdoocdnekhngqftvrcrsu")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "1a28d3itthistestthis36p9s8z", "zvagybdoocdnoznoocdnbekhngu")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "iwitthtthiwihtjumpsoazspacesydawhwxog12", "drdoocoocdrdcoephknjvunkvxzntyvrcrsjbza")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "vwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyz", "qrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstu")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "abcdspacewsewithtestfghijklwithmnopqrsituvwiputx", "vwxynkvxzrnzrdocoznoabcdefgrdochijklmndopqrdkpos")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "hwihh", "crdcc")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "xyxthequickbrownfoxjumpsovevwxyzabcydefghijklmnoprsthelazydoegyzxyz", "stsoczlpdxfwmjriajsephknjqzqrstuvwxtyzabcdefghijkmnoczgvutyjzbtustu")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "iathelazzhydoeg", "dvoczgvuuctyjzb")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "jumlazydo23", "ephgvutyjab")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoexjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajzsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "xvwthequickxyzbrownfoxjumpsoverthitthiselaznydogcxyzabcdefghijklmnopqrstuvwxyz", "sqroczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbxstuvwxyzabcdefghijklmnopqrstu")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "tje", "oez")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "jumpsoazspacesyzdog123", "ephknjvunkvxzntuyjbzab")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "aeetheezydspaccesoeitestydognpwithequickxyzbrownfoxjumpsoverthelazthishtjumpsoaszspacesydog1z23hutgt", "vzzoczzutynkvxxznjzdoznotyjbikrdoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvnunkvxzntyjbzuabcpobo")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "tabcdewithfghivjklwithmnopqrsinnputuvpwiputox", "ovwxyzrdocabcdqefgrdochijklmndiikpopqkrdkpojs")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "jumpsoverthelazyedo23", "ephknjqzmoczgvutzyjab")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "wiiathequibrhownfogxjumpsovaeethezydspaccesoegterthelaxyxzyzxyzzhydoegtth", "rddvoczlpdwmcjriajbsephknjqvzzoczutynkvxxznjzbozmoczgvstsutustuuctyjzbooc")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "tiabcdespacesfdghijklmnopqrstulshis", "odvwxyznkvxznaybcdefghijklmnopgncdn")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "tiabcdefghijklmnopqrstuvwxywithzlshisttimabcdefgihijklmnopqrstuvwxywithzlshishis is a test", "odvwxyzabcdefghijklmnopqrstrdocugncdnoodhvwxyzabdcdefghijklmnopqrstrdocugncdncdnidniviozno")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "iathequuibrhownfoxjumpsuoverthelazhydoeg", "dvoczlppdwmcjriajsephknpjqzmoczgvuctyjzb")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "xititsabcdefghijklmnopyqrstuvwxyzoghisyabcdewithfghivjklwithmnopqrabcdefghiabcdefghijklmnobpqrstuvwxyzjklmhxyyzxyz", "sdodonvwxyzabcdefghijktlmnopqrstujbcdntvwxyzrdocabcdqefgrdochijklmvwxyzabcdvwxyzabcdefghijwklmnopqrstuefghcsttustu")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "abcdefghijklmnopqrinputstuvvwx", "vwxyzabcdefghijklmdikponopqqrs")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "tiabcdespacesfghijklmnopqrstnuvwxywithzlshis", "odvwxyznkvxznabcdefghijklmnoipqrstrdocugncdn")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoexjumpsozverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajzsephknjuqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "tihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijkitestydognpwihtjumpsoazspacesydog1z23hutlmnopqrstuvwx", "odcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefdoznotyjbikrdcoephknjvunkvxzntyjbzuabcpoghijklmnopqrs")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "thequickbrownifoxjumpsoverthelazydog123", "oczlpdxfwmjridajsephknjqzmoczgvutyjbzab")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "hwihhwitthhhh", "crdccrdoocccc")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "iwitthtthiwihtjumpxyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzsoazspacesydawhwxog12", "drdoocoocdrdcoephkstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustunjvunkvxzntyvrcrsjbza")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "tiabcdespaceshfghijklmnopqrstulshis", "odvwxyznkvxzncabcdefghijklmnopgncdn")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "wihtjumpsoazspacesydog23h", "rdcoephknjvunkvxzntyjbabc")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "thequickbrownifoxjumpsoaverthelazydog123", "oczlpdxfwmjridajsephknjvqzmoczgvutyjbzab")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "abcdefthequickxyzbrownfoxjuiathequthequickxyzbrownfoexyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisghijklmnopqrinputtuvwx", "vwxyzaoczlpdxfstuwmjriajsepdvoczlpoczlpdxfstuwmjriajzstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdnbcdefghijklmdikpoopqrs")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "abcdspacewsewithtestfghijklwithmnopqrsituvwi1a28da3itthis6p9s8v7yawhwxzputx", "vwxynkvxzrnzrdocoznoabcdefgrdochijklmndopqrdzvagyvbdoocdnekhngqftvrcrsukpos")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "watmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibbrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "rvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "sabcdefghijklmnopqrstuvwxytestyzaceszog", "nvwxyzabcdefghijklmnopqrstoznotuvxznujb")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "aththequickbrownfoxjumpsoverthelazydog123equickbrownfoxjumpsoverthelazydoeg", "vococzlpdxfwmjriajsephknjqzmoczgvutyjbzabzlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "theqzuicktxyzbrownfoxjumpsovertheslazthis is a testydog", "oczlupdxfostuwmjriajsephknjqzmoczngvuocdnidnivioznotyjb")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "athezyddoegt", "voczutyyjzbo")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "abcttimabcdefgihijklmnopqrstuvwxywithzlshishis is a testdefghithequickxyzbrownfoexjumpsotthisvwxyz", "vwxoodhvwxyzabdcdefghijklmnopqrstrdocugncdncdnidnivioznoyzabcdoczlpdxfstuwmjriajzsephknjoocdnqrstu")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "thequickbrownfoxjumpsovertheilazydog123", "oczlpdxfwmjriajsephknjqzmoczdgvutyjbzab")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverlthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmgoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "vtuyvwqxyisz", "qoptqrlstdnu")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "abcdefghijkathequiiathelazhydoeglwnfoxjumpscoverthelazydoeglmnopqrstuvwxyz", "vwxyzabcdefvoczlpddvoczgvuctyjzbgriajsephknxjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "thequtjeickxyzbrthisowsoverthelazthis", "oczlpoezdxfstuwmocdnjrnjqzmoczgvuocdn")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "thequicsabcdefghijklmnopqrstuvwxyzogkxyzbrownfoxjumpsovertheslazthis", "oczlpdxnvwxyzabcdefghijklmnopqrstujbfstuwmjriajsephknjqzmoczngvuocdn")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "itithis", "dodocdn")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "abcdewithfghivjklwithiwitthtthismnopqrsinnputtuvpwiputx", "vwxyzrdocabcdqefgrdocdrdoocoocdnhijklmndiikpoopqkrdkpos")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "sxthtewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spacesis", "nsocozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzndn")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "tst", "ono")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "thequictestthiskbrspvwxyzabcdefghijeklmnopqrstuyvwqxyzacesownfoxjumpsoverthelazydoeg", "oczlpdxoznoocdnfwmnkqrstuvwxyzabcdezfghijklmnoptqrlstuvxznjriajsephknjqzmoczgvutyjzb")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "thequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg123", "oczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzab")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "vwxjklmnoprs", "qrsefghijkmn")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "uiputt", "pdkpoo")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "iwitthtthiwihtjumpsoazspacesaydawhwxog12", "drdoocoocdrdcoephknjvunkvxznvtyvrcrsjbza")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "twt", "oro")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "vwxyzabcdevwqxyisz", "qrstuvwxyzqrlstdnu")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "vwxyzathequickxyzbrownfoexjumpsoverthelazitthisbcdefghtestthisijklmnopqxrstuyvwqxyisz", "qrstuvoczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnwxyzabcoznoocdndefghijklsmnoptqrlstdnu")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifborhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawjmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "testspaces", "oznonkvxzn")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "itititsabcdefghijklmnopyqabcdewithfghivjklwithmnopqrsinnputtuvpwiputxrstuvwxyzoghiswitthis", "dododonvwxyzabcdefghijktlvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposmnopqrstujbcdnrdoocdn")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "thequickbgrownifoxjumpsoverthelazydog123", "oczlpdxfwbmjridajsephknjqzmoczgvutyjbzab")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "1a28abcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8v7y0z", "zvagvwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngqftyu")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "xyxthequickbrownfoxjumpsovevathequickbrolwnfoxjumpswihtjumpsoazspacesydog123hoverthelazydoegwxyzabcydefghijklmnoprsthelazydoegyzxyz", "stsoczlpdxfwmjriajsephknjqzqvoczlpdxfwmjgriajsephknrdcoephknjvunkvxzntyjbzabcjqzmoczgvutyjzbrstuvwxtyzabcdefghijkmnoczgvutyjzbtustu")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "spac1a28abcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8v7y0z", "nkvxzvagvwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngqftyu")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "thequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydog", "oczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjb")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "abcdefghijkathequththequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisiszydoeglmnopqrstuvwxyz", "vwxyzabcdefvoczlpococzlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdndnutyjzbghijklmnopqrstu")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "vwxyzabcydefghijklmnop1a28d3itthis6p9s8zrs", "qrstuvwxtyzabcdefghijkzvagybdoocdnekhngumn")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "vwx", "qrs")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "splvwxyzabvcdefghijklmnopqrstuycvwqxyzaces", "nkgqrstuvwqxyzabcdefghijklmnoptxqrlstuvxzn")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "abcdefghiabthequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhx", "vwxyzabcdvwoczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcs")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "1a28d3gs4j58m6p9s8v7y0z", "zvagybbncedghekhngqftyu")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "jumpsoaxyxthesquickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123", "ephknjvstsocznlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzab")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "tytewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoexjumpsoverthelazhydoegxyxzyyzxyzmpsoisstestspaces", "otozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajzsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoznonkvxzn")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "wittth", "rdoooc")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "1a28d3ihtthis6p9s8v7yiwitthtthiwihtjumpsoazspacesydawhwxog120z", "zvagybdcoocdnekhngqftdrdoocoocdrdcoephknjvunkvxzntyvrcrsjbzayu")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "tthequickbrownfoxjumpsovert1helazydog123", "ooczlpdxfwmjriajsephknjqzmozczgvutyjbzab")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "abcdexyxzyyzxyzfghijklmnopqrinputstuvvwx", "vwxyzstsuttustuabcdefghijklmdikponopqqrs")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "bxvwxyzabcdefghijklmnopqrstuvwxyz", "wsqrstuvwxyzabcdefghijklmnopqrstu")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "tthequick1a28d3gs4j58m6p9s8v7y0zbrownfoxjumpsovert1helazydog123", "ooczlpdxfzvagybbncedghekhngqftyuwmjriajsephknjqzmozczgvutyjbzab")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "thequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg12v3", "oczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqb")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "ttheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitathhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg123", "ooczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdntyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzab")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "spac1a28abcdefghiabcdefbghijklmnopqrsgtuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8v7y0z", "nkvxzvagvwxyzabcdvwxyzawbcdefghijklmnbopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngqftyu")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "itthis eis a test", "doocdnizdniviozno")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "vwxyzabcdefghtestthisijklmnoqxrstuyvwqxyisz", "qrstuvwxyzabcoznoocdndefghijlsmnoptqrlstdnu")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "abcdefghiabcdefbghisjklmnopqrstu1a28d3ihtthis6p9s8v7y0zvwxyzjklathequickhwihhthhbrolwnfoxjumpsoverthelazydoegmhxthxyxzyzxxyzyzequickbrownfoxjumpsoverthelazydoeg", "vwxyzabcdvwxyzawbcdnefghijklmnopzvagybdcoocdnekhngqftyuqrstuefgvoczlpdxfcrdccoccwmjgriajsephknjqzmoczgvutyjzbhcsocstsutusstutuzlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "y1a28d3g4j5m6p9s8vv7y0z", "tzvagybbcedhekhngqqftyu")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "tewatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdnnoidikpoirdocinkvxzn")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "xyxzyyzxtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitathhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisyz", "stsuttusoczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdntu")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "xyxthefquickvbrownfoxjumthequickxyzbwihthrownfoxjumpsoverthdogzydoegyzxyz", "stsoczalpdxfqwmjriajsephoczlpdxfstuwrdcocmjriajsephknjqzmocyjbutyjzbtustu")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "abcdefghidjklmnopqrstuvwx", "vwxyzabcdyefghijklmnopqrs")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "abjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxititsabcdefghijklmnopqrstuvwxyzoghisuvwx", "vwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfsdodonvwxyzabcdefghijklmnopqrstujbcdnpqrs")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverlthelazhydoegxyxzyyzxyzmpsoisst", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmgoczgvuctyjzbstsuttustuhknjdnno")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "abcdewithfghivjklwithmpnopqrsinnputtuvpwiputx", "vwxyzrdocabcdqefgrdochkijklmndiikpoopqkrdkpos")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "abcdefghiabthequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthisthequickxyzbrownfoxjumpsoverthitthiselaznydogelaznydogcdefbghijklmnopqrstuvwxygzjklmhx", "vwxyzabcdvwoczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnoczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbzgvuityjbxyzawbcdefghijklmnopqrstbuefghcs")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "abcdefghiabthequickxyzbroywwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhx", "vwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcs")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "w", "r")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "atheabcdefghijklmnopqrstuvwxzyddoegt", "voczvwxyzabcdefghijklmnopqrsutyyjzbo")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "tiabcdespacesfdnopqrstulshis", "odvwxyznkvxznayijklmnopgncdn")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "thequickxyzbrownfoabcdefghijkathequiiathelazhydoeglwnfoxjumpscoverthelazydoeglmnopqrstuvwxyzxjumpsoverthitstthiselaznydog", "oczlpdxfstuwmjriajvwxyzabcdefvoczlpddvoczgvuctyjzbgriajsephknxjqzmoczgvutyjzbghijklmnopqrstusephknjqzmocdonoocdnzgvuityjb")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "atheabcdefghijklmnopqrstuvwxzzyddoegt", "voczvwxyzabcdefghijklmnopqrsuutyyjzbo")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "spvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuhyvwqxyzaces", "nkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnopctqrlstuvxzn")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "testydog", "oznotyjb")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifborhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with hspaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawjmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocicnkvxzn")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "1a28d3vwxyzabcdevwqxyiszg4j5m6p9s8v7y0z", "zvagybqrstuvwxyzqrlstdnubcedhekhngqftyu")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "abcdefghijklmqnopqrinathequickbwx", "vwxyzabcdefghlijklmdivoczlpdxfwrs")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "hspaces", "cnkvxzn")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "hsabcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxpaces", "cnvwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrskvxzn")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "wiiaxthequibrhownfogxjumpsoverthexlaxyxzyzxyzzhydoegtth", "rddvsoczlpdwmcjriajbsephknjqzmoczsgvstsutustuuctyjzbooc")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "wihhh", "rdccc")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnno")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "owatmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibbrhownfoxjumpsoverthelazhydoegxyxzyyzxfyzmpsois", "jrvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwwmcjriajsephknjqzmoczgvuctyjzbstsuttusatuhknjdn")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "watmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzskxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "rvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustunfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "lthequickbrooxjumsoaverthelazydog12spacces3", "goczlpdxfwmjjsephnjvqzmoczgvutyjbzankvxxznb")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "thequidoegbcdefghijklmnopqrstuyvwqxyzacesg12v3", "oczlpdyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqb")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "athzezyddoegt", "vocuzutyyjzbo")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "ttimabcdefgihijklmnopqrstuvwxywithzlshishis", "oodhvwxyzabdcdefghijklmnopqrstrdocugncdncdn")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "cdefghijklmnopqrrstuyvwqxyzaces", "xyzabcdefghijklmmnoptqrlstuvxzn")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "jumpsovj58m6p9s8v7y0zbmpsovert1helazydog123thelazydog123", "ephknjqedghekhngqftyuwhknjqzmozczgvutyjbzaboczgvutyjbzab")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "abcdefghijkatlazydoeglm", "vwxyzabcdefvogvutyjzbgh")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "hwihhthhvwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyz", "crdccoccqrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstu")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "tewatmheozydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoexjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczjutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajzsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "ihtthis is a ttest", "dcoocdnidnivioozno")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "tiasbcdespacesfghijklmnopqrstuvwxycwithzlshis", "odvnwxyznkvxznabcdefghijklmnopqrstxrdocugncdn")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "thequickbrownifoxjumpsoverthelazydog1hwihh23", "oczlpdxfwmjridajsephknjqzmoczgvutyjbzcrdccab")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "txyxyzxyzestthis", "oststustuznoocdn")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "abcdefgxyxthequickbrownfoxjumpsovevathequickbrolwnfoxjumpswihtjumpsoazspacesydog123hoverthelazydoegwxyzabcydefghijklmnoprsthelazydoegyzxyzhixjklmnopqrstuvwx", "vwxyzabstsoczlpdxfwmjriajsephknjqzqvoczlpdxfwmjgriajsephknrdcoephknjvunkvxzntyjbzabcjqzmoczgvutyjzbrstuvwxtyzabcdefghijkmnoczgvutyjzbtustucdsefghijklmnopqrs")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "wiiathequibirhownfogxjumpsoverthexlaxyxzyzxyzzhydoegtth", "rddvoczlpdwdmcjriajbsephknjqzmoczsgvstsutustuuctyjzbooc")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "sxyzacethequrickxyzbrownfoxjumpmsoverthelazsthiss", "nstuvxzoczlpmdxfstuwmjriajsephkhnjqzmoczgvunocdnn")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "vtuyvwqxyiysplvwxyzabvcdefghijklmnopqrstuycvwqxyzacessz", "qoptqrlstdtnkgqrstuvwqxyzabcdefghijklmnoptxqrlstuvxznnu")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "abcdefghiabcdefbghisjklmnopqrstu1a28d3ihtthis6p9s8v7y0zvwxyzjklathequickhwihhthhbrolwnfoxjumpsovazydoegmhx", "vwxyzabcdvwxyzawbcdnefghijklmnopzvagybdcoocdnekhngqftyuqrstuefgvoczlpdxfcrdccoccwmjgriajsephknjqvutyjzbhcs")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "tj", "oe")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "tthequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisj", "ooczlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdne")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "wiiatheqyuibirhownfogxjumpsoverthexlaxyxzyzxyzzhydoegtth", "rddvoczltpdwdmcjriajbsephknjqzmoczsgvstsutustuuctyjzbooc")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "abcdewixvwthequickxyzbrownfoxjumpsoverthitthiselaznydogcxyzabcdefghijklmnopqrstuvwxyzthfghivjqrsinputtuvpwiputx", "vwxyzrdsqroczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbxstuvwxyzabcdefghijklmnopqrstuocabcdqelmndikpoopqkrdkpos")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "test with spacews", "oznoirdocinkvxzrn")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "xtewatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequisstvxyz", "sozrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdnnoqstu")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "wihthequickxyzbrownfoxojumpsoveiputabcdefghijklmnopqspvwxyzabcdefgttestnopqrstuyvwqxyzacesrstuvwxogtjumpsoazspacesydawhwxo23h", "rdcoczlpdxfstuwmjriajsjephknjqzdkpovwxyzabcdefghijklnkqrstuvwxyzabooznoijklmnoptqrlstuvxznmnopqrsjboephknjvunkvxzntyvrcrsjabc")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "itabcdewithfghivjklwithmnopqrsinnputtuvjpwiputx", "dovwxyzrdocabcdqefgrdochijklmndiikpoopqekrdkpos")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "thequickxyzbrownselaznydog", "oczlpdxfstuwmjrinzgvuityjb")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "witttth", "rdooooc")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "tthequickbrownfoxjumppsovert1helazydog123", "ooczlpdxfwmjriajsephkknjqzmozczgvutyjbzab")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "abcdewithfghivjklwithiwitthtthismnopqrsinnputtuvpwicputx", "vwxyzrdocabcdqefgrdocdrdoocoocdnhijklmndiikpoopqkrdxkpos")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "owatmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxjumpsoverthelazydoelgyzxyzkxyzbrownfoxjuiathequibbrhownfoxjumpsoverthelazhydoegxyxzyyzxfyzmpsois", "jrvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzgbtustufstuwmjriajsepdvoczlpdwwmcjriajsephknjqzmoczgvuctyjzbstsuttusatuhknjdn")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "aeetheezydspaccesoeitestydognpwitiabcdespacesfdghijklmnopqrstulshisthequickxyzbrownfoxjumpsoverthelazthishtjumpsoaszspacesydog1z23hutgt", "vzzoczzutynkvxxznjzdoznotyjbikrdodvwxyznkvxznaybcdefghijklmnopgncdnoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvnunkvxzntyjbzuabcpobo")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "vtuyvwqxyiysplvwxyzabvcdefghijklmnopqrstuycvwq1a28d3ihtthis6p9s8v7y0zxyzacessz", "qoptqrlstdtnkgqrstuvwqxyzabcdefghijklmnoptxqrlzvagybdcoocdnekhngqftyustuvxznnu")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "tabcdewithfghivjklwithmnopqrsinnputuvwpwiputox", "ovwxyzrdocabcdqefgrdochijklmndiikpopqrkrdkpojs")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "wihtjumpsoazsopacesydog23h", "rdcoephknjvunjkvxzntyjbabc")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "abcdefghiabthequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrsotuvwxygzjklmhx", "vwxyzabcdvwoczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnjopqrstbuefghcs")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "ttiabcdefghijkownfoxjumpsoverthelazyddogxywithzlshis", "oodvwxyzabcdefjriajsephknjqzmoczgvutyyjbstrdocugncdn")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "hwihhhh", "crdcccc")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "jumpsoazspacesyzdog123uiput", "ephknjvunkvxzntuyjbzabpdkpo")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "testyxyxthequickvbrownfoxjumpsoverthelazgydoegyzxyzzacejumpsoaxyxthesquickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123s", "oznotstsoczlpdxfqwmjriajsephknjqzmoczgvubtyjzbtustuuvxzephknjvstsocznlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabn")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "vwxyzabcdefghijklmnopqrstuyvabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxititsabcdefghijklmnopqrstuvwxyzoghisuvwxwqxyisz", "qrstuvwxyzabcdefghijklmnoptqvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfsdodonvwxyzabcdefghijklmnopqrstujbcdnpqrsrlstdnu")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "1a28da3itthis6p9s8v", "zvagyvbdoocdnekhngq")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "iputabcdefghijklmnopqspvwxyzabcdefghijklmnopqrstuyvwqxyzitithis is a testacesrstuvwx", "dkpovwxyzabcdefghijklnkqrstuvwxyzabcdefghijklmnoptqrlstudodocdnidnivioznovxznmnopqrs")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "vwxyzabcdefghijkplmnoathequictkbrownbfoxjumpsoverthelazydoegtuvwxyz", "qrstuvwxyzabcdefkghijvoczlpdxofwmjriwajsephknjqzmoczgvutyjzbopqrstu")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "1a28d3vwxyzabcdevwqxyiszg4j5m6p9s8vtewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverlthelazhydoegxyxzyyzxyzmpsoisst7y0z", "zvagybqrstuvwxyzqrlstdnubcedhekhngqozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmgoczgvuctyjzbstsuttustuhknjdnnoftyu")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "thequickbrspvwxyzabctthequicsplvwxyzabcdefghijklmnopqrstuycvwqxyzaceskbrownfoxjumpsoverthelazydog123defghijklmnopqrstuyvwqxyzacesownfoxjumpsoverthelazydoeg", "oczlpdxfwmnkqrstuvwxooczlpdxnkgqrstuvwxyzabcdefghijklmnoptxqrlstuvxznfwmjriajsephknjqzmoczgvutyjbzabyzabcdefghijklmnoptqrlstuvxznjriajsephknjqzmoczgvutyjzb")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "tthequickxyzbelazhydoegmpsoverthelazthisj", "ooczlpdxfstuwzgvuctyjzbhknjqzmoczgvuocdne")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "tiabcdespaces1a28da3itthis6p9s8vnopqrstulsrhis", "odvwxyznkvxznzvagyvbdoocdnekhngqijklmnopgnmcdn")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "atheabcdefghijklmnopqrstuvvwxyzathequickxyzbrownfoexjumpsoverthelazitthisbcdefghtestthisijklmnopqxrstuyvwqxyiszyddoegt", "voczvwxyzabcdefghijklmnopqqrstuvoczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnwxyzabcoznoocdndefghijklsmnoptqrlstdnutyyjzbo")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "vwxyzabcydefghijklmnoprwatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoiss", "qrstuvwxtyzabcdefghijkmrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnn")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "abcdefghijkathequickbrtuvwxyz", "vwxyzabcdefvoczlpdxfwmopqrstu")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "abcdevwxyzabcdefghijkplmnoathequictkbrownbfoxjumpsoverthelazydoegtuvwxyzfghijklmnopqrstuvwhx", "vwxyzqrstuvwxyzabcdefkghijvoczlpdxofwmjriwajsephknjqzmoczgvutyjzbopqrstuabcdefghijklmnopqrcs")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "tewatmhezydoegtheqxyxthequickbrowwnzfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverlthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzboczlstsoczlpdxfwmjrriuajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmgoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "itiititsabcdefghijklmnopyqabcdewithfghivjklwithmnopqrsinnputtuvpwiputxrjumpsoverthelazydo23stuvwxyzoghiswitthis", "doddodonvwxyzabcdefghijktlvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposmephknjqzmoczgvutyjabnopqrstujbcdnrdoocdn")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "abcdewithfghijklwithmnopqrsinputtuvpwiputx", "vwxyzrdocabcdefgrdochijklmndikpoopqkrdkpos")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "sixthis", "ndsocdn")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "tthequickbrownfoxjumpsoverthelazydog12", "ooczlpdxfwmjriajsephknjqzmoczgvutyjbza")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "thxyxzwiiathequibrhownfogxjumpsovaeethezydspaccesoegterthelaxyxzyzxyzzhydoegtthickxyzbrownfoxjumpsoverthitthiselaznydogverthelazydoeg", "ocstsurddvoczlpdwmcjriajbsephknjqvzzoczutynkvxxznjzbozmoczgvstsutustuuctyjzboocdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbqzmoczgvutyjzb")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "theqzuicktxyzbrownfoxjumpsovedog", "oczlupdxfostuwmjriajsephknjqzyjb")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "abcdefghithequickxyzbrownfoexjumpsovexyxyzxyzrthelazitthisvwxyz", "vwxyzabcdoczlpdxfstuwmjriajzsephknjqzststustumoczgvudoocdnqrstu")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "tiabcdefghijklmnopqrstuvwxywithzlshisttimabcdefgihijklmnopqrstuvwxywithzlshishis", "odvwxyzabcdefghijklmnopqrstrdocugncdnoodhvwxyzabdcdefghijklmnopqrstrdocugncdncdn")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "tliabcdespaicesfghijklmnopqrstuvwxywithhzlshis", "ogdvwxyznkvdxznabcdefghijklmnopqrstrdoccugncdn")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "tewatmhezydoexgtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaces", "ozrvohczutyjzsboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzn")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "tiabcdespaicesfghijklmnopqrstuvwxyxvwxyzabcdefghijklmnopqrstuvwxyzwithhzlshis", "odvwxyznkvdxznabcdefghijklmnopqrstsqrstuvwxyzabcdefghijklmnopqrsturdoccugncdn")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "vwxyzabcydefghijklmnoprwatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoizss", "qrstuvwxtyzabcdefghijkmrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdunn")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "abcdefghijklmnopqrstuvwsixthisz", "vwxyzabcdefghijklmnopqrndsocdnu")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "abcdefghijkathequickbrolwnfoxjumepsoverthelazydoeglmnopqrstuvwxyz", "vwxyzabcdefvoczlpdxfwmjgriajsephzknjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "abcdefghithequickxyzbrownfoexjumpsovexyxyzxyzrthelazitthiosvwxyz", "vwxyzabcdoczlpdxfstuwmjriajzsephknjqzststustumoczgvudoocdjnqrstu")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "testjumpsoazspacesyzdog123uiputyzaces", "oznoephknjvunkvxzntuyjbzabpdkpotuvxzn")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "iathequihbrhownfoxjumpsoverthelazhydoeg", "dvoczlpdcwmcjriajsephknjqzmoczgvuctyjzb")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "thequickbgrownifoxjumpshelazydog123", "oczlpdxfwbmjridajsephknczgvutyjbzab")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "xvxyabcdewithfghivjklwithiwitthtthismnopqrsinnputtuvpwiputxz", "sqstvwxyzrdocabcdqefgrdocdrdoocoocdnhijklmndiikpoopqkrdkposu")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "lw", "gr")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "thequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzvwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg12v3", "oczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutuqrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqb")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "sxyzacethequrickxyzbrownfoxjvwxyzumpmsoverthelazsthiss", "nstuvxzoczlpmdxfstuwmjriajseqrstuphkhnjqzmoczgvunocdnn")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "vwxythequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzvwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg12v3thelazydoegyzxyzzspthequickxititsabcdefghijklmnopqrstuvwxyzoghisuvwxwqxyisz", "qrstoczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutuqrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqboczgvutyjzbtustuunkoczlpdxfsdodonvwxyzabcdefghijklmnopqrstujbcdnpqrsrlstdnu")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "hvwxythequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzvwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg12v3thelazydoegyzxyzzspthequickxititsabcdefghijklmnopqrstuvwxyzoghisuvwxwqxyiszwihh", "cqrstoczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutuqrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqboczgvutyjzbtustuunkoczlpdxfsdodonvwxyzabcdefghijklmnopqrstujbcdnpqrsrlstdnurdcc")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "athequickbrotewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifborhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with hspacesuwnfoxjumpsoverthelazydoeg", "voczlpdxfwmjozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawjmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocicnkvxznpriajsephknjqzmoczgvutyjzb")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "thequickxyzbrownfoexjumpsoverthelathis", "oczlpdxfstuwmjriajzsephknjqzmoczgvocdn")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "tewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifbrhownfoexjumpsozverthelazhydoegxyxzyyzxyzmpsoisst", "ozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawmcjriajzsephknjuqzmoczgvuctyjzbstsuttustuhknjdnno")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "spvwxyzaiathequibrhownfogxjumpsoverthelaxytihisxzyzxyzzhyjdoegbcdefghijklmnopqrstuyvwqxyzaces", "nkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstodcdnsutustuucteyjzbwxyzabcdefghijklmnoptqrlstuvxzn")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "iathequibrhownfoxjumpsuovertheliazhydoeg", "dvoczlpdwmcjriajsephknpjqzmoczgdvuctyjzb")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "sxthies is a testyzaces", "nsocdznidnivioznotuvxzn")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "owatmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxjumpsoverthelazydoelgyzxyzkxyzbrownfhoxjuiathequibbrhownfoxjumpsoverthelazhydoegxyxzyyzxfyzmpsois", "jrvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzgbtustufstuwmjriacjsepdvoczlpdwwmcjriajsephknjqzmoczgvuctyjzbstsuttusatuhknjdn")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "thequickxyzbrownfoxjuiathequthequickxyzbrownfoexyatewatmhezydoexgtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spacesbcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthis", "oczlpdxfstuwmjriajsepdvoczlpoczlpdxfstuwmjriajzstvozrvohczutyjzsboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxznwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdn")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "d", "y")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "thdequickbrownfoxjumpsoverthelazydog123", "ocyzlpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "itthis eis a ", "doocdnizdnivi")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "owatmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxjumpsoverthelazydoelgyzxyzkxyzbsxyzacethequickxyzbrownfoxjumpsoverthelazsthissrhownfoxjumpsoverthelazhydoeis", "jrvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzgbtustufstuwnstuvxzoczlpdxfstuwmjriajsephknjqzmoczgvunocdnnmcjriajsephknjqzmoczgvuctyjzdn")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "iathequibrhownfoxjumpsuoveortheliazhydoeg", "dvoczlpdwmcjriajsephknpjqzjmoczgdvuctyjzb")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "owatmhezyxyxzyzxyzdoegtheqxyxthequickbrownfoxsxthtewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spacesisjumpsoverthelazydoelgyzxyzkxyzbrownfhoxjuiathequibbrhownfoxjumpsoverthelazhydoegxyxzyyzxfyzmpsois", "jrvohczutstsutustuyjzboczlstsoczlpdxfwmjriajsnsocozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxzndnephknjqzmoczgvutyjzgbtustufstuwmjriacjsepdvoczlpdwwmcjriajsephknjqzmoczgvuctyjzbstsuttusatuhknjdn")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "hwiihhwitthhhh", "crddccrdoocccc")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "tthequick1a28d3gs4j58m6p9s8v7ry0zbrownfoxjumpsovert1helazydog123", "ooczlpdxfzvagybbncedghekhngqfmtyuwmjriajsephknjqzmozczgvutyjbzab")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "wihtjumpsoazspacesydawhwxo23", "rdcoephknjvunkvxzntyvrcrsjab")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "aththequickbrownfoxjumpsove23equickbrownfoxjumpsoverthelazydoeg", "vococzlpdxfwmjriajsephknjqzabzlpdxfwmjriajsephknjqzmoczgvutyjzb")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "xythequickxryzbrownfoxjumpsoverthelazsthisxz", "stoczlpdxfsmtuwmjriajsephknjqzmoczgvunocdnsu")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "athezydspac1a28abcdefghiabcdefbghijklmnopqrsgtuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8v7y0zoegt", "voczutynkvxzvagvwxyzabcdvwxyzawbcdefghijklmnbopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngqftyujzbo")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "wihytjumpsoaspacesydawhwxo23h", "rdctoephknjvnkvxzntyvrcrsjabc")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "nvwxyzabcdefghijkpmnopqrstuvwxyz", "iqrstuvwxyzabcdefkhijklmnopqrstu")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "hwihthequickxyzbrownfoxjuiathequthequickxyzbrownfoexyatewatmhezydoexgtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spacesbcdewithfghivjklwithmnopqrsinnputtuvpwiputxyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthishthhh", "crdcoczlpdxfstuwmjriajsepdvoczlpoczlpdxfstuwmjriajzstvozrvohczutyjzsboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxznwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdncoccc")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "itwitthtthhsabcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxpacesis", "dordoocooccnvwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrskvxzndn")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "ithwitthtthis is a testspaces", "docrdoocoocdnidnivioznonkvxzn")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "theqzuicktxyzbrownfoxjumpsovertheslazthis", "oczlupdxfostuwmjriajsephknjqzmoczngvuocdn")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "vwxyzabcydefgohijklmnopqrstuvathezydoegyz", "qrstuvwxtyzabjcdefghijklmnopqvoczutyjzbtu")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "jumpsoverthelaabcdefghijkavwxyzabcydefghijkvwxyz23", "ephknjqzmoczgvvwxyzabcdefvqrstuvwxtyzabcdefqrstuab")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "xyxthequickbrownfoxjuiputtumpsovevwxyzabcydefghijklmnoprsthelazydoegyzxyz", "stsoczlpdxfwmjriajsepdkpoophknjqzqrstuvwxtyzabcdefghijkmnoczgvutyjzbtustu")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "tewatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst", "ozrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnno")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitattihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrsptuvwxhhownfoxjumpsoverths", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoodcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnkopqrsccjriajsephknjqzmocn")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "abcdspacewsewithtestfghijklwithmnopqrsituvwabcdewixvwthequickxyzbrownfoxjumpsoverthitthiselaznydogcxyzabcdefghijklmnopqrstuvwxyzthfghivjqrsinputtuvpwiputxiputx", "vwxynkvxzrnzrdocoznoabcdefgrdochijklmndopqrvwxyzrdsqroczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbxstuvwxyzabcdefghijklmnopqrstuocabcdqelmndikpoopqkrdkposdkpos")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "theqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitattihisabjumpsoaxyxthequickquickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrsptuvwxhhownfoxjumpsoverths", "oczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoodcdnvwephknjvstsoczlpdxflpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnkopqrsccjriajsephknjqzmocn")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "xyxzyzxtiabcdespacesfghijklmnabcdefghiabthequickxyzbroywwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxqrstulshisyz", "stsutusodvwxyznkvxznabcdefghivwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcslmnopgncdntu")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "1a28d3ihtthis6py0z", "zvagybdcoocdnektyu")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "xvxyabcdewithfghivjklwithiwitthtthismnopqrsinnputttuvpwiputxz", "sqstvwxyzrdocabcdqefgrdocdrdoocoocdnhijklmndiikpooopqkrdkposu")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "aeetheabcdspacewsewithtestfghijklwithmnopqrsituvwi1a28da3itthis6p9s8v7yawhwxzputxezydspaccesoeitestydognpwithequickxyzbrownfoxjumpsoverthelazthishtjumpsoazspacesydog1z23hutgt", "vzzoczvwxynkvxzrnzrdocoznoabcdefgrdochijklmndopqrdzvagyvbdoocdnekhngqftvrcrsukposzutynkvxxznjzdoznotyjbikrdoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvunkvxzntyjbzuabcpobo")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "thequickxyzbrownfottestxjuiathequthequickxyzbrownfoexyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxxyxzyzxtiabcdespacesfghijklmnabcdefghiabthequickxyzbroywwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxqrstulshisyzyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthis", "oczlpdxfstuwmjriajooznosepdvoczlpoczlpdxfstuwmjriajzstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposstsutusodvwxyznkvxznabcdefghivwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcslmnopgncdntuttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdn")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "tthequickbrovwxyzabcdefghtestthisijklmnopqxrstuyvwqxyiszwnfoxjumppsovert1helazydog123", "ooczlpdxfwmjqrstuvwxyzabcoznoocdndefghijklsmnoptqrlstdnuriajsephkknjqzmozczgvutyjbzab")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "vwxyzabcdefghtestthisijklmnoqxrstuyvwqxyis", "qrstuvwxyzabcoznoocdndefghijlsmnoptqrlstdn")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "swihthequickxyzbrownfoxojumpsoveiputabcdefghijklmnopqspvwxyzabcdefgttestnopqrstuyvwqxyzacesrstuvwxogtjumpsoazspacesydawhwxo23hxyzaces", "nrdcoczlpdxfstuwmjriajsjephknjqzdkpovwxyzabcdefghijklnkqrstuvwxyzabooznoijklmnoptqrlstuvxznmnopqrsjboephknjvunkvxzntyvrcrsjabcstuvxzn")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "hwtiabcdespaceshfghijklmnopqrstulshishhthhh", "crodvwxyznkvxzncabcdefghijklmnopgncdnccoccc")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "hhwihhthh", "ccrdccocc")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "athequickbrownfoxjumpsoverthelapzydjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydogabcdefghijklmnopqrstuvwxyz123oeg", "voczlpdxfwmjriajsephknjqzmoczgvkutyephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbvwxyzabcdefghijklmnopqrstuzabjzb")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "abcdewithfghivjsxthisklwithmnopqrsinputtuvpwiputx", "vwxyzrdocabcdqensocdnfgrdochijklmndikpoopqkrdkpos")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "witttthequickbrownifoxjumpsoaverthelazydog123h", "rdooooczlpdxfwmjridajsephknjvqzmoczgvutyjbzabc")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "hvwxythequickbrownfoxjumpsoverthelazydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzvwabcdewithtestfghijklwithmnopqrsituvwipasbcdefghijklmnopqrstuvwhxutxzabcydefgohijklmnopqrstuvwxyvzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg12v3thelazydoegyzxyzzspthequickxititsabcdefghijklmnopqrstuvwxyzoghisuvwxwqxyiszwihh", "cqrstoczlpdxfwmjriajsephknjqzmoczgvutyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutuqrvwxyzrdocoznoabcdefgrdochijklmndopqrdkvnwxyzabcdefghijklmnopqrcsposuvwxtyzabjcdefghijklmnopqrstqustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzaqboczgvutyjzbtustuunkoczlpdxfsdodonvwxyzabcdefghijklmnopqrstujbcdnpqrsrlstdnurdcc")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "1a28ththequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisis a test3itthistestthis36p9s8z", "zvagococzlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdndnivioznobdoocdnoznoocdnbekhngu")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "sxyezaces", "nstzuvxzn")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "sxthies is a testyz", "nsocdznidnivioznotu")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "xxyxyzxyz", "sststustu")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "ithwittthtthis is a testspaces", "docrdooocoocdnidnivioznonkvxzn")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "1a28abcdefghiabgcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8v7y0z", "zvagvwxyzabcdvwbxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngqftyu")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "ttiabcdefgihijklmnopqrstuvwxywithzlshishis is a testvwxyzabcydefgwhijklmnopprs", "oodvwxyzabdcdefghijklmnopqrstrdocugncdncdnidnivioznoqrstuvwxtyzabrcdefghijkkmn")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "spvwxyzaiathequibrhowntuhyvwqxyzaces", "nkqrstuvdvoczlpdwmcjriopctqrlstuvxzn")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "ititsabcdefghiqjklmnopqrstuvwxyzoghis", "dodonvwxyzabcdlefghijklmnopqrstujbcdn")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "abwithcdewithfghivjklwithiwitthtthismnopqrsinnputtuvpwiputx", "vwrdocxyzrdocabcdqefgrdocdrdoocoocdnhijklmndiikpoopqkrdkpos")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "vwxyzabcydefghijklbmnop1ais6p9s8zrs", "qrstuvwxtyzabcdefgwhijkzvdnekhngumn")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "iathequibrhownfoxjumpsuoownfoxjhumpszoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with spaceseg", "dvoczlpdwmcjriajsephknpjjriajsecphknujqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocinkvxznzb")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "abcdathequickbrotewatmhezydoegtheqxyxthequickbrowwnfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequifborhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisst input with hspacesuwnfoxjumpsoverthelazydoegefghijkatlazydoeglm", "vwxyvoczlpdxfwmjozrvohczutyjzboczlstsoczlpdxfwmjrriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdawjmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnoidikpoirdocicnkvxznpriajsephknjqzmoczgvutyjzbzabcdefvogvutyjzbgh")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "itthxyzxyzis eis a ", "doocstustudnizdnivi")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "sxyzacethequickxyziputabcdefghijklmnopqrstuvxthiss", "nstuvxzoczlpdxfstudkpovwxyzabcdefghijklmnopqsocdnn")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "spacesis", "nkvxzndn")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "txthequickbrownfoxjumpsoverthelazydog12", "osoczlpdxfwmjriajsephknjqzmoczgvutyjbza")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "cesis", "xzndn")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "wihtjumpsoavtuyvwqxyiysplvwxyzabvcdefghijklmnopqrstuycvwq1a28d3ihthequickxyzbrownfottestxjuiathequthequickxyzbrownfoexyabcdewithfghivjklwithmnopqrsinnputtuvpwiputxxyxzyzxtiabcdespacesfghijklmnabcdefghiabthequickxyzbroywwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxqrstulshisyzyyzxyzxjumpsoverthelazthisibrhownfoxjumpsoverthelazhydoegmpsoverthelazthiscesydawhwxog123h", "rdcoephknjvqoptqrlstdtnkgqrstuvwqxyzabcdefghijklmnoptxqrlzvagybdcoczlpdxfstuwmjriajooznosepdvoczlpoczlpdxfstuwmjriajzstvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposstsutusodvwxyznkvxznabcdefghivwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcslmnopgncdntuttustusephknjqzmoczgvuocdndwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdnxzntyvrcrsjbzabc")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "tiasbcdespacesfghijklmnopqthequickxyzbrownfoexjumpsoverthelazitthisrstuvwxycwithzlshis", "odvnwxyznkvxznabcdefghijkloczlpdxfstuwmjriajzsephknjqzmoczgvudoocdnmnopqrstxrdocugncdn")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "theqxyxthequickubrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitattihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjumpsoverthelazsthisacesydog123cdefghijklmnopqrsptuvwxhhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczlstsoczlpdxfpwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoodcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabxyzabcdefghijklmnkopqrsccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, " itithis is a test", "idodocdnidniviozno")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "sabcdefghijklmnopqrstuvwxytesceszog", "nvwxyzabcdefghijklmnopqrstoznxznujb")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "ttest", "oozno")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "abcdefghijkulmnopqrinputstuvwx", "vwxyzabcdefpghijklmdikponopqrs")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "abcdspacewsaewithtestfghijklwdithmnopqrsituvwiputx", "vwxynkvxzrnvzrdocoznoabcdefgrydochijklmndopqrdkpos")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "abcdewithfghivjklwithmpnoitthis tiabcdefghijklmnopqrstuvwxywithzlshisis a testpqrsinnputtuvpwiputx", "vwxyzrdocabcdqefgrdochkijdoocdniodvwxyzabcdefghijklmnopqrstrdocugncdndnivioznoklmndiikpoopqkrdkpos")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "itwitthtthtis", "dordoocoocodn")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "xyxzyzxtiabcdespacesfghijklmnabcdefghiabthequickxyzbroywwihtjumpsoazspacoesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxqrstulshisyz", "stsutusodvwxyznkvxznabcdefghivwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxjzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcslmnopgncdntu")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "tiabcdefgirstuvwxywithzlshis", "odvwxyzabdmnopqrstrdocugncdn")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "tiabcdespaceshvwxyzabcydefghijklmnoprwatmhezydoegtheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoissfghijklmnopqrstulshis", "odvwxyznkvxzncqrstuvwxtyzabcdefghijkmrvohczutyjzboczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdnnabcdefghijklmnopgncdn")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "thequickbrownifozydog123", "oczlpdxfwmjridajutyjbzab")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "abcdefghijkdlmnopqrstuvwsixthisz", "vwxyzabcdefyghijklmnopqrndsocdnu")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "vabcdewithfghivjklwithmpnoitthis tiabcdefghijklmnopqrstuvwxywithzlshisis a testpqrsinnputtuvpwiputxwxyzabcydefghijklmnoprs", "qvwxyzrdocabcdqefgrdochkijdoocdniodvwxyzabcdefghijklmnopqrstrdocugncdndnivioznoklmndiikpoopqkrdkposrstuvwxtyzabcdefghijkmn")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "aabcdefghvwxyzabcdefghijklmnopqrstuyvwqxyziabcdefbghijklmnopqbr", "vvwxyzabcqrstuvwxyzabcdefghijklmnoptqrlstudvwxyzawbcdefghijklwm")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "thequickxyzbrowwihtjumpsoazspacesydog123hnfoxjitabcdewithfghivjklwithmnopqrsinnputtuvjpwiputxumpsoverthitthiselaznydog", "oczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsedovwxyzrdocabcdqefgrdochijklmndiikpoopqekrdkposphknjqzmocdoocdnzgvuityjb")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "itths", "doocn")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "abcdefghijkdlmnopqirstuvwsixthisz", "vwxyzabcdefyghijkldmnopqrndsocdnu")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "wiiatheqyuibirhownfogxjumpsoverthexlaxyxzyzxypzzhydoegtth", "rddvoczltpdwdmcjriajbsephknjqzmoczsgvstsutustkuuctyjzbooc")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "abcduthxyxzyzxxyzyzzequickbrownfoxjumpsoverthelazydoegiputefghijkathequickbrolwnfoxjumpscoverthelazydoeglmnopqrstuvwxyz", "vwxypocstsutusstutuuzlpdxfwmjriajsephknjqzmoczgvutyjzbdkpozabcdefvoczlpdxfwmjgriajsephknxjqzmoczgvutyjzbghijklmnopqrstu")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "iathequibrhownfogxjumpsoverthaelaxyxzyzxyzzhydoeg", "dvoczlpdwmcjriajbsephknjqzmocvzgvstsutustuuctyjzb")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "vwxyzabcydefgghijklmnopqrstuvwxyz", "qrstuvwxtyzabbcdefghijklmnopqrstu")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "tiasbcdespacesfghijklmnopqthequickxyzbhzlshis", "odvnwxyznkvxznabcdefghijkloczlpdxfstuwcugncdn")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "tiabcdespacesfdghijklmnopqrsttestydogulshis", "odvwxyznkvxznaybcdefghijklmnooznotyjbpgncdn")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "iwitthtthiwihtjumpsoazspacesaydawhabcdefghiabcdefbghijklmnopqrstuvwxygzjklmhxwxog12", "drdoocoocdrdcoephknjvunkvxznvtyvrcvwxyzabcdvwxyzawbcdefghijklmnopqrstbuefghcsrsjbza")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "aeettiabcdespaicesfghijklmnopqrstuvwxyxvwxyzabcdefghijklmnopqrstuvwxyzwithhzlshisheezydspaccesoeitestydognpwithequickxyzbrownfoxjumpsoverthelazthishtjumpsoazspacesydog1z23hutgt", "vzzoodvwxyznkvdxznabcdefghijklmnopqrstsqrstuvwxyzabcdefghijklmnopqrsturdoccugncdnczzutynkvxxznjzdoznotyjbikrdoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvunkvxzntyjbzuabcpobo")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "wlw", "rgr")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "theqzuicktxyzbrownwihthequickxyzbrownfoxojumpsoveiputabcdefghijklmnopqspvwxyzabcdefgttestnopqrstuyvwqxyzacesrstuvwxogtjumpsoazspacesydawhwxo23hfoxjumpsovertheslazthis", "oczlupdxfostuwmjrirdcoczlpdxfstuwmjriajsjephknjqzdkpovwxyzabcdefghijklnkqrstuvwxyzabooznoijklmnoptqrlstuvxznmnopqrsjboephknjvunkvxzntyvrcrsjabcajsephknjqzmoczngvuocdn")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "hwtiabcdespaceshfghijklmnopqrstuatheabcdefghijklmnopqrstuvwxzzyddoegtlshishhthhh", "crodvwxyznkvxzncabcdefghijklmnopvoczvwxyzabcdefghijklmnopqrsuutyyjzbogncdnccoccc")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "theqyxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuitathhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsois", "oczltstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdovoccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdn")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "1a28ththequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisis a test3itthis9testthis36p9s8z", "zvagococzlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdndnivioznobdoocdnhoznoocdnbekhngu")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "hwihhhthh", "crdcccocc")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "abcdiefghijklmnopqrstuvwxabcdewithfghivjsxthisklwithmhnopqrsinputtuvpwiputxywithz", "vwxydzabcdefghijklmnopqrsvwxyzrdocabcdqensocdnfgrdochcijklmndikpoopqkrdkpostrdocu")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "iabcdspacewsewithtestfghijklwithmnopqrsituvwiputx", "dvwxynkvxzrnzrdocoznoabcdefgrdochijklmndopqrdkpos")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "abcdewithfghivjklwithmpnoitthis tiabcdefghijklmnopqrstuvxyxthequickbrownfoxjumpsovevwxyzabcydefghijklmnoprsthelazydoegyzxyzsis a testpqrsinnputtuvpwiputx", "vwxyzrdocabcdqefgrdochkijdoocdniodvwxyzabcdefghijklmnopqstsoczlpdxfwmjriajsephknjqzqrstuvwxtyzabcdefghijkmnoczgvutyjzbtustundnivioznoklmndiikpoopqkrdkpos")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "xyxzyyzxthspvwxyzabcdefghijklmnopqrstuyvwqxyzaceseqxyxthequickbrownfoxjumhhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisyz", "stsuttusocnkqrstuvwxyzabcdefghijklmnoptqrlstuvxznzlstsoczlpdxfwmjriajsephccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdntu")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "tthequickbrownfoxjumpsovert1helazydo3", "ooczlpdxfwmjriajsephknjqzmozczgvutyjb")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "thequickbrownfoxjumpabcdefghijkathequiiathelazhydoeglwnfoxjumpscoverthelazydoeglmnopqrstuvwxyzsovertheilazydog123", "oczlpdxfwmjriajsephkvwxyzabcdefvoczlpddvoczgvuctyjzbgriajsephknxjqzmoczgvutyjzbghijklmnopqrstunjqzmoczdgvutyjbzab")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "tihisabjumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspacesydog1z23hutlmnopqrstuvwx", "odcdnvwephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkvxzntyjbzuabcpoghijklmnopqrs")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "tcdefghijklmnopqrrstuyvwqxyzacesestyzaces", "oxyzabcdefghijklmmnoptqrlstuvxznznotuvxzn")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "1a28abcdefghiabgcdefb1a28ththequickxyzbrownfoxjuiathequibrhownfoxjumpsoverthelazhydoegmpsoverthelazthisisghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsoverthdoghwxd3g4j5m6p9s8tihisisv7y0z", "zvagvwxyzabcdvwbxyzawzvagococzlpdxfstuwmjriajsepdvoczlpdwmcjriajsephknjqzmoczgvuctyjzbhknjqzmoczgvuocdndnbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmocyjbcrsybbcedhekhngodcdndnqftyu")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "xyxzyzxtiabcdespacesfghijklmnabcdefghiabthequickxyzbroywwihtjumpsoazspacoesydog123hnfoxjumpsoverthitthiselaznydogacdefbghijklmnopqrstuvwxygzjklmhxqrstulshisyz", "stsutusodvwxyznkvxznabcdefghivwxyzabcdvwoczlpdxfstuwmjtrrdcoephknjvunkvxjzntyjbzabciajsephknjqzmocdoocdnzgvuityjbvxyzawbcdefghijklmnopqrstbuefghcslmnopgncdntu")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "iwitthtthiwihtjumpsoaabcdefghiabthequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxzspacesaydawhwxog12", "drdoocoocdrdcoephknjvvwxyzabcdvwoczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcsunkvxznvtyvrcrsjbza")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "tabcdefghijkathequickbrolwnfoxjumpsoverthelazydoeglmnopqrstuvwxyziabcdefgirstuvwxywithzlshis", "ovwxyzabcdefvoczlpdxfwmjgriajsephknjqzmoczgvutyjzbghijklmnopqrstudvwxyzabdmnopqrstrdocugncdn")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "ttheqxyxthequickbrownfoxjumpsoverthelazydoegyzxyzkxyzbrownfoxjuityathhownfoxjumpsoverthelazhydoegxyxzyyzxyzmpsoisydospvwxyzaiathequibrhownfogxjumpsoverthelaxyxzyzxyzzhydoegbcdefghijklmnopqrstuyvwqxyzacesg123", "ooczlstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustufstuwmjriajsepdotvoccjriajsephknjqzmoczgvuctyjzbstsuttustuhknjdntyjnkqrstuvdvoczlpdwmcjriajbsephknjqzmoczgvstsutustuuctyjzbwxyzabcdefghijklmnoptqrlstuvxznbzab")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "witttthequickbrownifoxjumpsodavterthelazydog123h", "rdooooczlpdxfwmjridajsephknjyvqozmoczgvutyjbzabc")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "abcdefghiabcdefbghijklmnopqrstuvwxyzjklmawthequickxyzbwihthrownfoxjumpsovertsabcdefghijklmnopqrstuvwxyzogoghwx", "vwxyzabcdvwxyzawbcdefghijklmnopqrstuefghvroczlpdxfstuwrdcocmjriajsephknjqzmonvwxyzabcdefghijklmnopqrstujbjbcrs")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "itthis etthequickbrownfoxjumpsoverthelazydog12is a ", "doocdnizooczlpdxfwmjriajsephknjqzmoczgvutyjbzadnivi")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "iputabcdefghijklmnopqrs1a28d3g4j5m6p9s8vxthequickxyzbrownfoxjumpsoverthitthiselaznydogyz7y0ztuvwx", "dkpovwxyzabcdefghijklmnzvagybbcedhekhngqsoczlpdxfstuwmjriajsephknjqzmocdoocdnzgvuityjbtuftyuopqrs")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "iitititsabcdefghijklmnopyqabcdewithfghivjklwithmnopqrsinnputtuvpwiputxrstuvwxyzoghiswitthiswitthtthiwihtjumpsoaabcdefghiabthequickxyzbrowwihtjumpsoazspacesydog123hnfoxjumpsoverthitthiselaznydogcdefbghijklmnopqrstuvwxygzjklmhxzspacesaydawhwxog12", "ddododonvwxyzabcdefghijktlvwxyzrdocabcdqefgrdochijklmndiikpoopqkrdkposmnopqrstujbcdnrdoocdnrdoocoocdrdcoephknjvvwxyzabcdvwoczlpdxfstuwmjrrdcoephknjvunkvxzntyjbzabciajsephknjqzmocdoocdnzgvuityjbxyzawbcdefghijklmnopqrstbuefghcsunkvxznvtyvrcrsjbza")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "itestyddognpwihtjumpsoazspacesydog1z23hut", "doznotyyjbikrdcoephknjvunkvxzntyjbzuabcpo")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "athezydaeetheezydspaccesoeitestydognpwitiabcdespacesfdghijklmnopqrstulshisthequickxyzbrownfoxjumpsoverthelazthishtjumpsoaszspacesydog1z23hutgtoeg", "voczutyvzzoczzutynkvxxznjzdoznotyjbikrdodvwxyznkvxznaybcdefghijklmnopgncdnoczlpdxfstuwmjriajsephknjqzmoczgvuocdncoephknjvnunkvxzntyjbzuabcpobojzb")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "testyxyxthequickvbrownfoxjumpsoverthelazgydoegyzxyzzacejumpsoaxyxthesquickbrownfoxjumpsoveequickxyzbrownfoxjumpsoverthelazsthisacesydog123s", "oznotstsoczlpdxfqwmjriajsephknjqzmoczgvubtyjzbtustuuvxzephknjvstsocznlpdxfwmjriajsephknjqzzlpdxfstuwmjriajsephknjqzmoczgvunocdnvxzntyjbzabn")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "jumpsoaxyxthequickbrownfoxjumpsoverthelazydoegyzxyzzspthequickxyzbrownfoxjuampsoverthelazsthisacesydog123", "ephknjvstsoczlpdxfwmjriajsephknjqzmoczgvutyjzbtustuunkoczlpdxfstuwmjriajsepvhknjqzmoczgvunocdnvxzntyjbzab")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "abcdefghiijklmnopqrinputstuvwx", "vwxyzabcddefghijklmdikponopqrs")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "sxyzacethequickxyzbrownfoxjumpsoverthelazsiputabcdefghijklmnopqspvwxyzabcdefghijklmnopqrstuyvwqxyzitithis is a testacesrstuvwxthiss", "nstuvxzoczlpdxfstuwmjriajsephknjqzmoczgvundkpovwxyzabcdefghijklnkqrstuvwxyzabcdefghijklmnoptqrlstudodocdnidnivioznovxznmnopqrsocdnn")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "abcdewithtestfghijklwithmnopqrsituvrwiputx", "vwxyzrdocoznoabcdefgrdochijklmndopqmrdkpos")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "tt", "oo")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "thequickbrownfoxjumpsovverthelazydog", "oczlpdxfwmjriajsephknjqqzmoczgvutyjb")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "1a2d3g4j", "zvaybbce")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "aa", "vv")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "ttt", "ooo")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "1a2d3g41a2d3g4jj", "zvaybbczvaybbcee")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "testwith", "oznordoc")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "iis", "ddn")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "iis1a2d3g41a2d3g4jj", "ddnzvaybbczvaybbcee")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "stestwith", "noznordoc")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "2iis1a2d3g41a2d3g4jj", "addnzvaybbczvaybbcee")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "tttt", "oooo")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "thazydog", "ocvutyjb")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "etehstwith", "zozcnordoc")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "sis", "ndn")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "thedquickbrownfoxjumpsoverthelazydog123", "oczylpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "thequickbrownfoxjumpsovverthelazydogiis", "oczlpdxfwmjriajsephknjqqzmoczgvutyjbddn")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "1a2d3g41a2d3gj4jj", "zvaybbczvaybbecee")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "testwith2iis1a2d3g41a2d3g4jj", "oznordocaddnzvaybbczvaybbcee")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "testwhith2iis1a2d3g41a2d3g4jj", "oznorcdocaddnzvaybbczvaybbcee")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "iis1iis1a2d3g41a2d3g4jja2d3g41a2d3g4iis", "ddnzddnzvaybbczvaybbceevaybbczvaybbcddn")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "siis", "nddn")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "testthequickbrownfoxjumpsoverthelazydog123with2iis1a2d3g41a2d3g4jj", "oznooczlpdxfwmjriajsephknjqzmoczgvutyjbzabrdocaddnzvaybbczvaybbcee")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "testth", "oznooc")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "testt input with spaces", "oznooidikpoirdocinkvxzn")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "thequickbrownfoxjumpsoverwith", "oczlpdxfwmjriajsephknjqzmrdoc")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "testwjhith2iis1a2d3g41a2d3g4jj", "oznorecdocaddnzvaybbczvaybbcee")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "iss", "dnn")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "txyzhequickbrownfoxjumpsoverwith", "ostuczlpdxfwmjriajsephknjqzmrdoc")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "iis1iis1a2d3g41a2d3g4jja2d3g41a2dj3g4iis", "ddnzddnzvaybbczvaybbceevaybbczvayebbcddn")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "speaces", "nkzvxzn")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "aiispeacs", "vddnkzvxn")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "iis1iis1a2d3g41a2d3g4jja2d3g4tt1a2d3g4iis", "ddnzddnzvaybbczvaybbceevaybbcoozvaybbcddn")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "abcdefghijklmpqrstuvwxyz", "vwxyzabcdefghklmnopqrstu")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "aaa", "vvv")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "testaath", "oznovvoc")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "withthequickbrownfoxjumpsoverthelazydog123", "rdococzlpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "1a2d3g43j", "zvaybbcbe")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "1a2d3g41a2d3ga4jj", "zvaybbczvaybbvcee")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "1a2d3gthequickbrownfoxjumpsovverthelazydogiis4j5m6p9s8yv7y0z", "zvaybboczlpdxfwmjriajsephknjqqzmoczgvutyjbddncedhekhngtqftyu")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "ttestwithhazydog", "ooznordoccvutyjb")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "abcdefghijklmnopzqrstuvwxyz", "vwxyzabcdefghijkulmnopqrstu")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "s2iis1da2d3g41a2id3g4jjis", "naddnzyvaybbczvadybbceedn")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "s2iis1da2d3g41a2i", "naddnzyvaybbczvad")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "thequickbrownfoxojumpsovverthelazydog", "oczlpdxfwmjriajsjephknjqqzmoczgvutyjb")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "testwiththequickbrownfoxjuthis is a testmpsoverwith", "oznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdoc")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "ttteswtwithhazydog", "oooznrordoccvutyjb")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "vwxyzabcdefghijklmnopisqrstuvwxyz", "qrstuvwxyzabcdefghijkdnlmnopqrstu")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123", "rdococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzab")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "agbcdefghijklmpqrstuvwxyz", "vbwxyzabcdefghklmnopqrstu")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "tth", "ooc")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "tttestwitaiispeacshhazydogttt", "oooznordovddnkzvxnccvutyjbooo")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "thequickbrownfabcdefghijklmnop2iis1a2d3g41a2d3g4jjqrstuvwxyzoxojumpsovverthelazydog", "oczlpdxfwmjriavwxyzabcdefghijkaddnzvaybbczvaybbceelmnopqrstujsjephknjqqzmoczgvutyjb")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "ttttt", "ooooo")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "thequickbrownfoxjuelazydog", "oczlpdxfwmjriajsepzgvutyjb")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "aaaa", "vvvv")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "thazydspacesog", "ocvutynkvxznjb")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "s2iis1dga2d3g41a2i", "naddnzybvaybbczvad")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "testvwxyzabcdefghijklmnopisqrstuvwxyzwhith2iis1a2d3g41a2d3g4jj", "oznoqrstuvwxyzabcdefghijkdnlmnopqrsturcdocaddnzvaybbczvaybbcee")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "thtitths", "ocodoocn")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "aitestwiththequickbrownfoxjuthisispeacs", "vdoznordococzlpdxfwmjriajsepocdndnkzvxn")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "testwithhthequickbrownfoxjuthais", "oznordoccoczlpdxfwmjriajsepocvdn")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "iis1a2d3gttteswtwithhazydog41a2daiispeacsjj", "ddnzvaybboooznrordoccvutyjbczvayvddnkzvxnee")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "vwxyzabcdefghijkl mntest input with spacesopisqrstuvwxyz", "qrstuvwxyzabcdefgihioznoidikpoirdocinkvxznjkdnlmnopqrstu")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "spacesopisqrstuvwxyz", "nkvxznjkdnlmnopqrstu")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "testmpsoverwith", "oznohknjqzmrdoc")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "thattteswtwithhazydogzydog", "ocvoooznrordoccvutyjbutyjb")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "vwxyzabcdefghijvklmnopqrstuvwxyz", "qrstuvwxyzabcdeqfghijklmnopqrstu")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "thazydspacesoog", "ocvutynkvxznjjb")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "iis1a2sd3gttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is a testmpsoverwithaiispeacsjj", "ddnzvanybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocvddnkzvxnee")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "tttteswtwithhazydog", "ooooznrordoccvutyjb")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "iis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is ia testmpsoverwithaiispeacsjj", "ddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnidvioznohknjqzmrdocvddnkzvxnee")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "withthequickbrownfoxjumpsoverthewlazydog123", "rdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzab")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "xy", "st")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "testmpsoverttth", "oznohknjqzmoooc")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "withthequickbrownfoxjumpsovertehelthequickbrownfoxojumpsovverthelazydogdog123", "rdococzlpdxfwmjriajsephknjqzmozczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzab")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxyzfghijklmnopisqrstuvwxyz", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstuabcdefghijkdnlmnopqrstu")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "vwxyzabcdefghijklmnopisqrstitthsuvwxyz", "qrstuvwxyzabcdefghijkdnlmnodoocnpqrstu")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "1a2d3g41a2d3gtestmpsoverwithj4jj", "zvaybbczvaybboznohknjqzmrdocecee")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "theq1a2d3g4juickbrownfoxjumpsoverthelazydog", "oczlzvaybbcepdxfwmjriajsephknjqzmoczgvutyjb")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "yxy", "tst")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "testwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3g41a2d3gf4jj", "oznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbczvaybbacee")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "1a2d3gthewiththequickbrownfoxjumpsoverthewlazydog123quickbrownfoxjumpsovverthelazydogiis4j5m6p9s8yv7y0z", "zvaybboczrdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzablpdxfwmjriajsephknjqqzmoczgvutyjbddncedhekhngtqftyu")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "withthequickbrownfoxjumpsovertehtestwithelthequickbrownfoxojumpsovverthelazydogdog123", "rdococzlpdxfwmjriajsephknjqzmozcoznordoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzab")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "etehtstwith", "zozconordoc")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "iisjj", "ddnee")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownfoxjumpsoverthelazydog123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "aitestwiththewquickbrownfoxjuthisispeacs", "vdoznordococzrlpdxfwmjriajsepocdndnkzvxn")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "abcdefghijklmsnopzqrstuvwxyz", "vwxyzabcdefghnijkulmnopqrstu")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "etehyxysswith", "zozctstnnrdoc")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "sii", "ndd")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "iis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is ia testmpsoverwiispeacsjj", "ddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnidvioznohknjqzmrddnkzvxnee")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "abcdefghijklmsnopzqrstuvwxyz1a2d3g4j", "vwxyzabcdefghnijkulmnopqrstuzvaybbce")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "vwxhyzabcdefghijklmnopisqrstitthsuvwxyz", "qrsctuvwxyzabcdefghijkdnlmnodoocnpqrstu")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownfoxjumpsoverthelazydokg123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjriajsephknjqzmoczgvutyjfbzab")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "testthequickbrownfoxjumpsoverthelazydoog123with2iis1a2d3g41a2d3g4jj", "oznooczlpdxfwmjriajsephknjqzmoczgvutyjjbzabrdocaddnzvaybbczvaybbcee")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownfoxjumpsoverthelazydokg123iiss", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjriajsephknjqzmoczgvutyjfbzabddnn")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "si", "nd")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmrdocecee")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "tttiis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis", "oooddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "ttttts2iis1dga2d3g411a2i", "ooooonaddnzybvaybbczzvad")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "1a2d3g", "zvaybb")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "thedquickbrownfoxjumpsoverthvwxyzabcdefghijkl", "oczylpdxfwmjriajsephknjqzmocqrstuvwxyzabcdefg")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "iis1a2sttttd3gttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is a testmpsoverwithaiispeacsjj", "ddnzvanooooybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocvddnkzvxnee")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "ttttvwxyzabcdefghijkl mntest input with spacesopisqrstuvwxyzt", "ooooqrstuvwxyzabcdefgihioznoidikpoirdocinkvxznjkdnlmnopqrstuo")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "ttteswtwiaitestwitvwxhyzabcdefghijklmnopisqrstitthsuvwxyzhthewquickbrownfoxjuthisispeacsydog", "oooznrordvdoznordoqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstucoczrlpdxfwmjriajsepocdndnkzvxntyjb")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "s2diis1dga2d3g41a2i", "nayddnzybvaybbczvad")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwtheq1a2d3g4juickbrownfoxjumpsoverthelazydogithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmroczlzvaybbcepdxfwmjriajsephknjqzmoczgvutyjbdocecee")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "1a2dd3g41a2d3g4jj", "zvayybbczvaybbcee")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "testvwxitthsyzabcdefghijklmnopisqrstuvwxyzwhith2iis1a2d3g41a2d3g4jj", "oznoqrsdoocntuvwxyzabcdefghijkdnlmnopqrsturcdocaddnzvaybbczvaybbcee")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "thequtestwjhith2iis1a2d3g41a2d3g4jjickbrownfoxjuelazydsog", "oczlpoznorecdocaddnzvaybbczvaybbceedxfwmjriajsepzgvutynjb")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "etethattteswtwithhazydogzydoghyxysswith", "zozocvoooznrordoccvutyjbutyjbctstnnrdoc")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "wirththequickbrownfoxjumpsoverthelazydog123", "rdmococzlpdxfwmjriajsephknjqzmoczgvutyjbzab")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "iiss", "ddnn")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "s2diis1dg3a2d3g41a2i", "nayddnzybbvaybbczvad")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "tttts2diis1dg3a2d3g41at2i", "oooonayddnzybbvaybbczvoad")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrgownfroxjumpsoverthelazydog123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmbjriamjsephknjqzmoczgvutyjbzab")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "testthequickbrownfoxjumpsoverthelazydoog123with2iis1a2d3g41da2d3g4jjaa", "oznooczlpdxfwmjriajsephknjqzmoczgvutyjjbzabrdocaddnzvaybbczyvaybbceevv")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "aitestwiththewquickbrownfoxjutttacss", "vdoznordococzrlpdxfwmjriajsepooovxnn")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "t1a2d3gthequickbrownfoxjumpsovverthelazydogiis4j5m6p9s8yv7y0z", "ozvaybboczlpdxfwmjriajsephknjqqzmoczgvutyjbddncedhekhngtqftyu")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "abcdefghijklmnoptestmpsoverwithaiispeacsjjqrstuvwxyz", "vwxyzabcdefghijkoznohknjqzmrdocvddnkzvxneelmnopqrstu")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "abcdefgpzqrstuvwxyz", "vwxyzabkulmnopqrstu")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "ttteswtwithzhazydog", "oooznrordocucvutyjb")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownsiisfoxjumpsoverthelazydog123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjrinddnajsephknjqzmoczgvutyjbzab")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "spacesopisqrstuvwxetehtstwithyzt", "nkvxznjkdnlmnopqrszozconordoctuo")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "iisvwxhyzabcdefghijklmnopisqrstitthsuvwxyzs", "ddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstun")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "stestwittestwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3g41a2d3gf4jjh", "noznordooznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbczvaybbaceec")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "iistestwiththequickbrownfoxjuthis is a testmpsoverwith", "ddnoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdoc")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "siisiistestwiththequickbrownfoxjuthis", "nddnddnoznordococzlpdxfwmjriajsepocdn")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "testwjhs1a2d3g41a2d3g4jjtestth", "oznorecnzvaybbczvaybbceeoznooc")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "testwithhthequickbrvwxyzabcdefghijvklmnopqrstuvwxyzownfoxjuthais", "oznordoccoczlpdxfwmqrstuvwxyzabcdeqfghijklmnopqrstujriajsepocvdn")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "htth", "cooc")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "i", "d")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "1ad3g43j", "zvybbcbe")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "2iis1a2d3ga41a2d3g4jj", "addnzvaybbvczvaybbcee")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "vwxyzabcdefghijksl mntest input with spacesopisqrstuvwxyz", "qrstuvwxyzabcdefngihioznoidikpoirdocinkvxznjkdnlmnopqrstu")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "iis1iis1a2d3g4etehtstwith1a2d3g4jja2d3g4tt1a2dt3g4iis", "ddnzddnzvaybbczozconordoczvaybbceevaybbcoozvayobbcddn")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "etethattteswtitthswithhazydogzydoghyxysswith", "zozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdoc")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "1ad3g43ttttvwxyzabcdefghijkl mntest input with spacesopisqrstuvwxyztj", "zvybbcbooooqrstuvwxyzabcdefgihioznoidikpoirdocinkvxznjkdnlmnopqrstuoe")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "vwxyzabcdevwxyzabcndefghijklmnopqrstuvwxyzfghijklmnopisqrstuvwxyz", "qrstuvwxyzqrstuvwxiyzabcdefghijklmnopqrstuabcdefghijkdnlmnopqrstu")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "iisvwxhyzabcdefghijklmnopisqrstitthsuvwxwiththequickbrownfoxjumpsoverthelazydog123yzs", "ddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrsrdococzlpdxfwmjriajsephknjqzmoczgvutyjbzabtun")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "iis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis", "ddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "iis1a2sd3gwttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is a testmpsoverwithaiispeacsjj", "ddnzvanybbroooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocvddnkzvxnee")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "thazydmntestspacesoog", "ocvutyhioznonkvxznjjb")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "ssii", "nndd")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "1a22d3g4j", "zvaaybbce")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "tiistestwiththequickbrownfoxjuthistest", "oddnoznordococzlpdxfwmjriajsepocdnozno")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "iis1a2d3gttteswtwithhazydoge41a2daiispeacsjj", "ddnzvaybboooznrordoccvutyjbzczvayvddnkzvxnee")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "1a2d3g41a2d3g4j3j", "zvaybbczvaybbcebe")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "tttiis1a2tteswtawithhazydog41a2dtestwiththequickbrownfoxjuthis", "oooddnzvaooznrovrdoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "abcdefghijkwxyz", "vwxyzabcdefrstu")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwtheq1a2d3g4jvwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuwvwxyzthedquickbrgownfroxjumpsoverthelazydog123uickbrownfoxjumpsoverthelazydogithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmroczlzvaybbceqrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstoprqrstuoczylpdxfwmbjriamjsephknjqzmoczgvutyjbzabpdxfwmjriajsephknjqzmoczgvutyjbdocecee")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "iistestwiththequickbrownfoxjuthis", "ddnoznordococzlpdxfwmjriajsepocdn")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "thequickbrownfoxjumpsovverthelag", "oczlpdxfwmjriajsephknjqqzmoczgvb")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "iis1iis1a2d3g41a2d3g4jja2d3g41a2d3gg4iis", "ddnzddnzvaybbczvaybbceevaybbczvaybbbcddn")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "teest", "ozzno")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "testwjhith2iis1a2d3g41thequickbrownfoxjumpsovverthelazydogiisjj", "oznorecdocaddnzvaybbczoczlpdxfwmjriajsephknjqqzmoczgvutyjbddnee")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "iisvwxhyzabcdefghijklmnopisqrstitthsuvwxwiththequickbrownfoxjumpsoverthelazydmog123yzs", "ddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrsrdococzlpdxfwmjriajsephknjqzmoczgvutyhjbzabtun")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "thequickbrownfoxjumpsovverthelazydogiiis", "oczlpdxfwmjriajsephknjqqzmoczgvutyjbdddn")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "ittvwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownfoxjumpsovertheldazydog123hs", "dooqrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjriajsephknjqzmoczgyvutyjbzabcn")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "ttteswtwithvwxyzabcdefghijkl mntest input with spacesopisqrstuvwxyzzhazydog", "oooznrordocqrstuvwxyzabcdefgihioznoidikpoirdocinkvxznjkdnlmnopqrstuucvutyjb")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedqitthsuickbrgownfroxjumpsoveazydog123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczyldoocnpdxfwmbjriamjsephknjqzvutyjbzab")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "etethattteswtwithhazydogzydoghythequickbrownfoxojumpsovverthelazydogysswith", "zozocvoooznrordoccvutyjbutyjbctoczlpdxfwmjriajsjephknjqqzmoczgvutyjbtnnrdoc")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "iisvwxhyzabcdefthisghijklmnopisqrstitthsuvwxyzs", "ddnqrsctuvwxyzaocdnbcdefghijkdnlmnodoocnpqrstun")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "etehtstwtith", "zozconorodoc")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "1a2d3", "zvayb")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "abcdefghijkwxyzz", "vwxyzabcdefrstuu")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "thazydmnt1a2d3estspacesoog", "ocvutyhiozvaybznonkvxznjjb")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "thequickbrownfoxjuelazydgog", "oczlpdxfwmjriajsepzgvutybjb")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "aiistestwjhs1a2d3g41a2d3g4jjtestthpeacs", "vddnoznorecnzvaybbczvaybbceeoznoockzvxn")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "ii", "dd")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "testwiththequickbrownfoxjuthis", "oznordococzlpdxfwmjriajsepocdn")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "txyzhequickbrownfoxjumpspoverwith", "ostuczlpdxfwmjriajsephknkjqzmrdoc")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "1a2d3etethattteswtwithhazydogzydoghyxysswith", "zvaybzozocvoooznrordoccvutyjbutyjbctstnnrdoc")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "testwhith2iis1a2d3g41a2d3g4j1j", "oznorcdocaddnzvaybbczvaybbceze")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "1a2dttttvwxyzabcdefghijkl mntest input with spacesopisqrstuvwxyzt3", "zvayooooqrstuvwxyzabcdefgihioznoidikpoirdocinkvxznjkdnlmnopqrstuob")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "iitestt input with spacessjwj", "ddoznooidikpoirdocinkvxznnere")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "1a2dd3", "zvayyb")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "iis1a2d3g41a2dg3g4jj", "ddnzvaybbczvaybbbcee")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "iiisjj", "dddnee")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "aisispeacs", "vdndnkzvxn")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "eteshtstwtith", "zoznconorodoc")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "testthequiiistestwiththequickbrownfoxjuthis is a testmpsoverwithckbrownfoa2d3g4jj", "oznooczlpdddnoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocxfwmjriajvaybbcee")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "ttttts2iis1dga2d3g411a2ixy", "ooooonaddnzybvaybbczzvadst")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "ttttts2iis1idga2d3g411a2i", "ooooonaddnzdybvaybbczzvad")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "ttestthequickbrownfoxjumpsoverthelazydoog123with2iis1a2d3g41da2d3g4jjaatt", "ooznooczlpdxfwmjriajsephknjqzmoczgvutyjjbzabrdocaddnzvaybbczyvaybbceevvoo")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "testwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog1g41a2d3gf4jj", "oznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzbczvaybbacee")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "testwithhthequickbrvwxyzabcdefghijvklmnopqrstuvwxoxjuthais", "oznordoccoczlpdxfwmqrstuvwxyzabcdeqfghijklmnopqrsjsepocvdn")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "withthequickbrownfoxjumpsoverthewlazydog1iisvwxhyzabcdeftesttthisghijklmnopisqrstitthsuvwxyzs23", "rdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzddnqrsctuvwxyzaoznooocdnbcdefghijkdnlmnodoocnpqrstunab")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "vwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxownfoxjumpsoverthelazydokg123iiss", "qrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrsjriajsephknjqzmoczgvutyjfbzabddnn")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "abcdefghijklmnopestmpsoverwithaiispeacsjjqrstuvwxyz", "vwxyzabcdefghijkznohknjqzmrdocvddnkzvxneelmnopqrstu")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "1a2d3g41thequickbrowniis1a2sd3gttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is a testmpsoverwithaiispeacsjjfoxojumpsovverthelazydoga2d3gtestmpsoverwithj4jj", "zvaybbczoczlpdxfwmjriddnzvanybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocvddnkzvxneeajsjephknjqqzmoczgvutyjbvaybboznohknjqzmrdocecee")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "etethattteswtitthswithhazydogzydwith", "zozocvoooznrodoocnrdoccvutyjbutyrdoc")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "thequickbrownvwxyzabcdefghijvklmnopqrstuvwxyzfoxjumxpsiistestwiththequickbrownfoxjuthisovverthelag", "oczlpdxfwmjriqrstuvwxyzabcdeqfghijklmnopqrstuajsephsknddnoznordococzlpdxfwmjriajsepocdnjqqzmoczgvb")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "iis1a2sd3gwttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis", "ddnzvanybbroooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "vwxyzabcdefghietehyxysswithntest input with spacesopisqrstuvwxyz", "qrstuvwxyzabcdzozctstnnrdocioznoidikpoirdocinkvxznjkdnlmnopqrstu")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "testwjhs1a2td3g41a2d3g4jjth", "oznorecnzvaoybbczvaybbceeoc")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "testwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3getethattteswtitthswithhazydogzydoghyxysswith41a2d3gf4jj", "oznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbzozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdocczvaybbacee")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "thedquickbrownfoxjumpsovexrthvwxyzabcdefghijkl", "oczylpdxfwmjriajsephknjqzsmocqrstuvwxyzabcdefg")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "tttiis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjis", "oooddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsedn")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "iisvwxhyzabcdefghijklmnopisqrstitthsuvwxyzzs", "ddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstuun")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "thequickbrownvwxyzabcdefghijvklmnopqrstuvwxyzfoxjumxpsiistestwiththequickbrownfoxjuthisovverthelarg", "oczlpdxfwmjriqrstuvwxyzabcdeqfghijklmnopqrstuajsephsknddnoznordococzlpdxfwmjriajsepocdnjqqzmoczgvmb")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "etethatttes1a2d3gthewiththequickbrownfoxjumpsoverthewlazydog123quickbrownfoxjumpsovverthelazydogiis4j5m6p9s8yv7y0zoghyxysswith", "zozocvoooznzvaybboczrdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzablpdxfwmjriajsephknjqqzmoczgvutyjbddncedhekhngtqftyujbctstnnrdoc")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "tttttest", "ooooozno")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "spacesopisqrstuvwxetehtstwithyzt1a2d3g4j", "nkvxznjkdnlmnopqrszozconordoctuozvaybbce")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "aitestwiththewquickiabrownfoxjuthisispeacs", "vdoznordococzrlpdxfdvwmjriajsepocdndnkzvxn")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "speacses", "nkzvxnzn")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "abcdefegpzqrstuvwxyz", "vwxyzazbkulmnopqrstu")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "1a2dttttvwxyzabcdefghijkl", "zvayooooqrstuvwxyzabcdefg")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "yxyy", "tstt")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "iiis", "dddn")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "thazytdmntestspacesoog", "ocvutoyhioznonkvxznjjb")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "wirthvwxyzabcdefghijksl mntest input with spacesopisqrstuvwxyzthequickbrownfoxjumpsoverthelaezydog123", "rdmocqrstuvwxyzabcdefngihioznoidikpoirdocinkvxznjkdnlmnopqrstuoczlpdxfwmjriajsephknjqzmoczgvzutyjbzab")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "tvwxyzabcdefghabcdefghijklmpqrstuvwxyzijkl", "oqrstuvwxyzabcvwxyzabcdefghklmnopqrstudefg")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "tttttt", "oooooo")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "testwjhs1a2d3gt41a2d3g4jjtestth", "oznorecnzvaybboczvaybbceeoznooc")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "spacesopisqrstuvwxyzthequickbrownfoxjumpsoverthelaezydog123", "nkvxznjkdnlmnopqrstuoczlpdxfwmjriajsephknjqzmoczgvzutyjbzab")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "abcdefghijktletethattteswtwithhazydogzydoghyxysswithmsnopzqrstuvwxyz", "vwxyzabcdefogzozocvoooznrordoccvutyjbutyjbctstnnrdochnijkulmnopqrstu")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "yetethattteswtitthswithhazydogzydoghyxysswithxxyy", "tzozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdocsstt")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "spacesopisqrstuvwxyzthequickbrownfoxejumpsoverthelaezydog123", "nkvxznjkdnlmnopqrstuoczlpdxfwmjriajszephknjqzmoczgvzutyjbzab")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "testwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3getethattteswtitth1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwithj4jjogzydoghyxysswith41a2d3gf4jj", "oznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbzozocvoooznrodooczvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmrdoceceejbutyjbctstnnrdocczvaybbacee")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "tethazydmntestspacesoogst", "ozocvutyhioznonkvxznjjbno")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "aitewirthvwxyzabcdefghijksl mntest input with spacesopisqrstuvwxyzthequickbrownfoxjumpsoverthelaezydog123stwiththequickbrownfoxjuthnisispeacs", "vdozrdmocqrstuvwxyzabcdefngihioznoidikpoirdocinkvxznjkdnlmnopqrstuoczlpdxfwmjriajsephknjqzmoczgvzutyjbzabnordococzlpdxfwmjriajsepocidndnkzvxn")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "1a2d3g41a2dvwxyzabcdevwxyzabcdefghijklmnopqrstuvrwxyzfghijklmnopisqrstuvwxyzg4j3j", "zvaybbczvayqrstuvwxyzqrstuvwxyzabcdefghijklmnopqmrstuabcdefghijkdnlmnopqrstubcebe")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "tttts2diis1dg3a2d3g41ayxyyt2i", "oooonayddnzybbvaybbczvtsttoad")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "vwyxyzabcdefghijklmnopisqrstitthsuvwxyz", "qrtstuvwxyzabcdefghijkdnlmnodoocnpqrstu")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "1a2d3g433j", "zvaybbcbbe")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "thtitthstestwhith2iis1a2d3g41a2d34g4j1j", "ocodoocnoznorcdocaddnzvaybbczvaybcbceze")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "withthequickbrownfoxjumpswiththequickbrownfoxjumpsoverthewlazydog123overthelazydog123", "rdococzlpdxfwmjriajsephknrdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzabjqzmoczgvutyjbzab")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "speacstestes", "nkzvxnoznozn")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "aiiiaspeacs", "vdddvnkzvxn")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "tettttttstwjhs1a2tdth", "ozoooooonorecnzvaoyoc")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "ttteswtzhazydog", "oooznroucvutyjb")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "thtitthstestwhhith2iis1a2d3g41a2d34g4j1j", "ocodoocnoznorccdocaddnzvaybbczvaybcbceze")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "theequickbrownfoxjumpsovvertthelag", "oczzlpdxfwmjriajsephknjqqzmooczgvb")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "iisvwxttteswtwithzhazydoghyzabcdefghijklmnopisqrstitthsuvwxyzs", "ddnqrsoooznrordocucvutyjbctuvwxyzabcdefghijkdnlmnodoocnpqrstun")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "thequickbrownfoxjumpvverthelaazydog", "oczlpdxfwmjriajsephkqqzmoczgvvutyjb")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "abcdefghijklmnoptestmpsoverwithaiispemacsjjqrstuvwxyz", "vwxyzabcdefghijkoznohknjqzmrdocvddnkzhvxneelmnopqrstu")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "etethattteswtitthswithhazydogzydogetehstwithhyxysswith", "zozocvoooznrodoocnrdoccvutyjbutyjbzozcnordocctstnnrdoc")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "iisvwxttteswtwithzhazydoghyzabcdefghijklmnopisqrstwitthsuvwxyzs", "ddnqrsoooznrordocucvutyjbctuvwxyzabcdefghijkdnlmnordoocnpqrstun")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "thequickbrownvwxyzabcdefghijvklmnopqrstuvwxyzfoxjumxpsiistettttvwxyzabcdefghijklthisovverthelag", "oczlpdxfwmjriqrstuvwxyzabcdeqfghijklmnopqrstuajsephsknddnozooooqrstuvwxyzabcdefgocdnjqqzmoczgvb")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "aisithedquickbrownfoxjumpsovexrthvwxyzabcdefghijklspeacs", "vdndoczylpdxfwmjriajsephknjqzsmocqrstuvwxyzabcdefgnkzvxn")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "etehyxyss1ad3g43ttttvwxyzabcdefghijklh", "zozctstnnzvybbcbooooqrstuvwxyzabcdefgc")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "iisvwxhyzabcdefth1a2dd3isghijklmnopisqrstitthsuvwxyzs", "ddnqrsctuvwxyzaoczvayybdnbcdefghijkdnlmnodoocnpqrstun")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "iis1a2sd3gttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis is a testmpsoverwithaiispeacsjj3g43j", "ddnzvanybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdnidnivioznohknjqzmrdocvddnkzvxneebbcbe")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "tttteswtwithdog", "ooooznrordocyjb")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "iis1iis1a2d3g41a2d3g4jja2d3vwxyzabcdefghijklmnopisqrstitthsuvwxyzg41a2d3g4iis", "ddnzddnzvaybbczvaybbceevaybqrstuvwxyzabcdefghijkdnlmnodoocnpqrstubczvaybbcddn")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "1a2dttttestwhith2iis1a2d3g41a2d3g4j1jtvwxyzabcdefghijkl mntest itestmpsoverwiispeacsjjnput with spacesopisqrstuvwxyzt3", "zvayooooznorcdocaddnzvaybbczvaybbcezeoqrstuvwxyzabcdefgihioznoidoznohknjqzmrddnkzvxneeikpoirdocinkvxznjkdnlmnopqrstuob")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "aisithedquickbrownfoxjumpsovexrththequickbrownfoxjumpvverthelaazydogvwxyzabcdefghijklspeacs", "vdndoczylpdxfwmjriajsephknjqzsmococzlpdxfwmjriajsephkqqzmoczgvvutyjbqrstuvwxyzabcdefgnkzvxn")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "vwxyzabcdefghijksl mmntest input with spacesopisqrstuvwxyz", "qrstuvwxyzabcdefngihhioznoidikpoirdocinkvxznjkdnlmnopqrstu")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "hkijklh", "cfdefgc")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "thequickbrownfosxjumpsovverthelazydogiiis", "oczlpdxfwmjriajnsephknjqqzmoczgvutyjbdddn")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "theq1a2d3g4juickbrownfoxvjumpsoverthelazydog", "oczlzvaybbcepdxfwmjriajsqephknjqzmoczgvutyjb")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "vwxyzaabcdefgttteswtwithvwxyzabcdefghijklhijkwxyzzitthsuickbrgownfroxjumpsoveazydog123", "qrstuvvwxyzaboooznrordocqrstuvwxyzabcdefgcdefrstuudoocnpdxfwmbjriamjsephknjqzvutyjbzab")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "s2iis1da2d23g41a2i", "naddnzyvayabbczvad")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "tttestmpsovertttht", "oooznohknjqzmoooco")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "etethattteswtwithhazydogzydoghyxyssgwith", "zozocvoooznrordoccvutyjbutyjbctstnnbrdoc")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "iistestwiththequickbrownfoxjuthis is a testmpsosverwith", "ddnoznordococzlpdxfwmjriajsepocdnidnivioznohknjnqzmrdoc")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "abcdefghiejkwxyzz", "vwxyzabcdzefrstuu")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "tthequickbrownfoxjumpsovverthelazydogiis", "ooczlpdxfwmjriajsephknjqqzmoczgvutyjbddn")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "testwhith2testiis1a2d3g41a2d3g4jj", "oznorcdocaoznoddnzvaybbczvaybbcee")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "abcdefghijklmnoptestmpsoverwithaiispeaecsjjqrstuvwxyz", "vwxyzabcdefghijkoznohknjqzmrdocvddnkzvzxneelmnopqrstu")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "iis1a2tteswtwithhaacsjj", "ddnzvaooznrordoccvvxnee")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "tttiis1a2tteswtwithhazydog41a2dtestwiththequickbrownfoxjistest", "oooddnzvaooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsednozno")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "thequickbrownfoxjumpsovertheladog", "oczlpdxfwmjriajsephknjqzmoczgvyjb")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "vvwxhyzabcdefghijklmnopisqrstitthsuvwxyz", "qqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstu")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "aaaaa", "vvvvv")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "htttestmpsoverttthth", "coooznohknjqzmooococ")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "abcdefghijklmsnttttvwxyzabcdefghijklopzqrstuvwxyz1a2d3g4j", "vwxyzabcdefghniooooqrstuvwxyzabcdefgjkulmnopqrstuzvaybbce")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "tttestt", "oooznoo")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "testwhith2testiis1a2d3g41stestwitha2d3g4jj", "oznorcdocaoznoddnzvaybbcznoznordocvaybbcee")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "this its a test", "ocdnidoniviozno")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "ttttvwxyzabcdefghijkl", "ooooqrstuvwxyzabcdefg")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "spacesopisabcdefghijklmnoptestmpsoverwithaiispeacsjjqrstuvwxyzqrstuvwxyz", "nkvxznjkdnvwxyzabcdefghijkoznohknjqzmrdocvddnkzvxneelmnopqrstulmnopqrstu")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "spacesopisabcdefghijklmnoptestmpsoverwqithaiispeacsjjqrstuvwxyzqrstuvwxyz", "nkvxznjkdnvwxyzabcdefghijkoznohknjqzmrldocvddnkzvxneelmnopqrstulmnopqrstu")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "theq1a2d3g4jcuickbrownfoxjumpsoverthelazydog", "oczlzvaybbcexpdxfwmjriajsephknjqzmoczgvutyjb")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "1a2d3gthewiththequickbrownfoxjumpsoverthewlazydog123quickbrownfoxjumpsovverthelazydo1a22d3g4jgiis4j5m6p9s8yv7y0z", "zvaybboczrdococzlpdxfwmjriajsephknjqzmoczrgvutyjbzablpdxfwmjriajsephknjqqzmoczgvutyjzvaaybbcebddncedhekhngtqftyu")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "thequickbrownfabcdefghijklmnop2iis1a2d3g41a2od3g4jjqrstuvwxyzoxojumpsovverthelazydog", "oczlpdxfwmjriavwxyzabcdefghijkaddnzvaybbczvajybbceelmnopqrstujsjephknjqqzmoczgvutyjb")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "aisispitthseacs", "vdndnkdoocnzvxn")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "aisithedquickbrownfoxjumpsovexrthvvwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrownsiisfoxjumpsoverthelazydog123wxyzabcdefghijklspeacs", "vdndoczylpdxfwmjriajsephknjqzsmocqqrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmjrinddnajsephknjqzmoczgvutyjbzabrstuvwxyzabcdefgnkzvxn")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwtheq1a2d3g4jvwxyzabcdevwxyzabcdefghijklmnopqrstuvwumpsoverthelazydogithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmroczlzvaybbceqrstuvwxyzqrstuvwxyzabcdefghijklmnopqrphknjqzmoczgvutyjbdocecee")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "withthequickbrownfoxjumpsovertehtestwithelthequickbrownfoxojumpsovve1a2d3g41a2d3ga4jjrthelazydogdog123", "rdococzlpdxfwmjriajsephknjqzmozcoznordoczgoczlpdxfwmjriajsjephknjqqzzvaybbczvaybbvceemoczgvutyjbyjbzab")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "1iis1a2sttttd3gttteswttwithhazydogaitestwiththewquickiabrownfoxjuthisispeacssd3g43j", "zddnzvanooooybboooznroordoccvutyjbvdoznordococzrlpdxfdvwmjriajsepocdndnkzvxnnybbcbe")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "tttttettttst", "ooooozoooono")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "thestwhhith2iis1a2d3g41a2d34g4j1j", "ocznorccdocaddnzvaybbczvaybcbceze")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "1ad3g433j", "zvybbcbbe")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "1a3j", "zvbe")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "spacesaopisqrstuvwxyzthequickbrownfoxejumpsoverthelaezydogsii123", "nkvxznvjkdnlmnopqrstuoczlpdxfwmjriajszephknjqzmoczgvzutyjbnddzab")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "abcdefghijktletethattteswtwithhazydogzydoghyxyssithmsnopzqrstuvwxyz", "vwxyzabcdefogzozocvoooznrordoccvutyjbutyjbctstnndochnijkulmnopqrstu")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "withthequickbrwnfoxjumpsovertehelthequickbrownfoxojumpsovverthelazydogdog123", "rdococzlpdxfwmriajsephknjqzmozczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzab")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "iisvwxhypzabcdefth1a2dd3isghijklmnopisqrstitthsuvwxyzs", "ddnqrsctkuvwxyzaoczvayybdnbcdefghijkdnlmnodoocnpqrstun")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "itestmpsoverwiispeacsjjnput", "doznohknjqzmrddnkzvxneeikpo")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "1a2d3ttestthequickbrownfoxjumpsoverthelazydoog123with2iis1a2d3g41da2d3g4jjaattg41a2d3g4j3j", "zvaybooznooczlpdxfwmjriajsephknjqzmoczgvutyjjbzabrdocaddnzvaybbczyvaybbceevvoobczvaybbcebe")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "ttteswtwithzha", "oooznrordocucv")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "itttiis1a2tteswtawithhazydog41a2dtestwiththequickbrownfoxjuthis", "doooddnzvaooznrovrdoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "etethatttes1a2d3gthewiththequickbrownfoxjaumpsoverthewlazydog123quickbrownfoxjumpsovverthelazyd1ogiis4j5m6p9s8yv7y0zoghyxysswith", "zozocvoooznzvaybboczrdococzlpdxfwmjriajsevphknjqzmoczrgvutyjbzablpdxfwmjriajsephknjqqzmoczgvutyzjbddncedhekhngtqftyujbctstnnrdoc")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "etethattteswtitthswithhazydogzydoghyxysswithazytdmntestspacesoogth", "zozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdocvutoyhioznonkvxznjjboc")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "spacesaopisqrstuvwxyzthequickbrownfoxejumteestpsoverthelaezydogsii123", "nkvxznvjkdnlmnopqrstuoczlpdxfwmjriajszephozznoknjqzmoczgvzutyjbnddzab")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "iisvwxhyzabcdefghijklmnopisqrstitthsuvwxyziis", "ddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstuddn")
    puts "ok 1005 HEP_OK_TOKEN"
    check(1006, "aisithedquickbrownfoxjumpsovexrththequickbrownfoxjumpvverthabcdefghithequickbrownfabcdefghijklmnop2iis1a2d3g41a2d3g4jjqrstuvwxyzoxojumpsovverthelazydogjklspeacs", "vdndoczylpdxfwmjriajsephknjqzsmococzlpdxfwmjriajsephkqqzmocvwxyzabcdoczlpdxfwmjriavwxyzabcdefghijkaddnzvaybbczvaybbceelmnopqrstujsjephknjqqzmoczgvutyjbefgnkzvxn")
    puts "ok 1006 HEP_OK_TOKEN"
    check(1007, "iis1a2d3g41a2dg4jj", "ddnzvaybbczvaybcee")
    puts "ok 1007 HEP_OK_TOKEN"
    check(1008, "1a2d3etethattteswtwithhazydabcdefghijkwxyz", "zvaybzozocvoooznrordoccvutyvwxyzabcdefrstu")
    puts "ok 1008 HEP_OK_TOKEN"
    check(1009, "vwxyzabtestwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3getethattteswtitthswithhazydogzydoghyxysswith41a2d3gf4jjxownfoxjumpsoverthelazydokg123iiss", "qrstuvwoznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbzozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdocczvaybbaceesjriajsephknjqzmoczgvutyjfbzabddnn")
    puts "ok 1009 HEP_OK_TOKEN"
    check(1010, "abcdmefghijklmpqrstuvwxyz", "vwxyhzabcdefghklmnopqrstu")
    puts "ok 1010 HEP_OK_TOKEN"
    check(1011, "1a2d34g4j", "zvaybcbce")
    puts "ok 1011 HEP_OK_TOKEN"
    check(1012, "1a2d3etethattteswtwithhazdogzydoghyxysswith", "zvaybzozocvoooznrordoccvuyjbutyjbctstnnrdoc")
    puts "ok 1012 HEP_OK_TOKEN"
    check(1013, "agbcdefgvwxyzabcdefghijksl mntest input with spacesopisqrstuvwxyzhijklmpqrstuvwxyz", "vbwxyzabqrstuvwxyzabcdefngihioznoidikpoirdocinkvxznjkdnlmnopqrstucdefghklmnopqrstu")
    puts "ok 1013 HEP_OK_TOKEN"
    check(1014, "yetethattteswtitthswithhazydogizydoghyxysswithxxyy", "tzozocvoooznrodoocnrdoccvutyjbdutyjbctstnnrdocsstt")
    puts "ok 1014 HEP_OK_TOKEN"
    check(1015, "spacesopisqrstuvwxyzzhazydog", "nkvxznjkdnlmnopqrstuucvutyjb")
    puts "ok 1015 HEP_OK_TOKEN"
    check(1016, "iis1a2sd3gttteswtwithhazydog41a2dtestwiththequickbrownfoxjuthis", "ddnzvanybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 1016 HEP_OK_TOKEN"
    check(1017, "xxy", "sst")
    puts "ok 1017 HEP_OK_TOKEN"
    check(1018, "s2diis1dga2d3g4testwhith2iis1a2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog123dr3g41a2d3gf4jj11ad3g43ja2i", "nayddnzybvaybbcoznorcdocaddnzvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzabymbbczvaybbaceezzvybbcbevad")
    puts "ok 1018 HEP_OK_TOKEN"
    check(1019, "testwithtttttettttst", "oznordocooooozoooono")
    puts "ok 1019 HEP_OK_TOKEN"
    check(1020, "y", "t")
    puts "ok 1020 HEP_OK_TOKEN"
    check(1021, "spa1cesaopisqrstuvwxyzthequickbrownfoxejumteestpsoverthelaezydogsii123", "nkvzxznvjkdnlmnopqrstuoczlpdxfwmjriajszephozznoknjqzmoczgvzutyjbnddzab")
    puts "ok 1021 HEP_OK_TOKEN"
    check(1022, "iis1a2sttttd3gttteswtwithhazydog41a2dtestwiththequickbrownfuoxjuthis is a testmpsover", "ddnzvanooooybboooznrordoccvutyjbczvayoznordococzlpdxfwmjriapjsepocdnidnivioznohknjqzm")
    puts "ok 1022 HEP_OK_TOKEN"
    check(1023, "withthequickbrownfoxjumpswiththequickbrownfoxjumpsoverthetttteswtwithdogwlazydog123overthelazydog123", "rdococzlpdxfwmjriajsephknrdococzlpdxfwmjriajsephknjqzmoczooooznrordocyjbrgvutyjbzabjqzmoczgvutyjbzab")
    puts "ok 1023 HEP_OK_TOKEN"
    check(1024, "iijklmnos", "ddefghijn")
    puts "ok 1024 HEP_OK_TOKEN"
    check(1025, "1a2d3g41a2dvwxyzabcdevwxyzaqbcdefghijklmnopqrstuvrwxyzfghijklmnopisqrstuvwxyzg4j3j", "zvaybbczvayqrstuvwxyzqrstuvlwxyzabcdefghijklmnopqmrstuabcdefghijkdnlmnopqrstubcebe")
    puts "ok 1025 HEP_OK_TOKEN"
    check(1026, "thvwxyzabcdevwxyzabcdefghijklmnopqrstuvwxytuvwxyzthedquickbrgownfroxjumpsoverthelazydog123equickbrownfoxjumpsovverthelazydog", "ocqrstuvwxyzqrstuvwxyzabcdefghijklmnopqrstopqrstuoczylpdxfwmbjriamjsephknjqzmoczgvutyjbzabzlpdxfwmjriajsephknjqqzmoczgvutyjb")
    puts "ok 1026 HEP_OK_TOKEN"
    check(1027, "steistwith", "nozdnordoc")
    puts "ok 1027 HEP_OK_TOKEN"
    check(1028, "s2iis1da2d3g41a2ixy", "naddnzyvaybbczvadst")
    puts "ok 1028 HEP_OK_TOKEN"
    check(1029, "abcdefghijklmsnopzqrstuvwxmyzttt", "vwxyzabcdefghnijkulmnopqrshtuooo")
    puts "ok 1029 HEP_OK_TOKEN"
    check(1030, "thequickbriisvwxhyzabcdefghijklmnopisqrstitthsuvwxyzzsverthelag", "oczlpdxfwmddnqrsctuvwxyzabcdefghijkdnlmnodoocnpqrstuunqzmoczgvb")
    puts "ok 1030 HEP_OK_TOKEN"
    check(1031, "withthequickbrownfoxjumpswiththequickbrvwxyzabcdefghijkl ymntest input with spacesopisqrstuvwxyzownfoxjumpsoverthetttteswtwithdogwlazydog123overthelazydog123", "rdococzlpdxfwmjriajsephknrdococzlpdxfwmqrstuvwxyzabcdefgithioznoidikpoirdocinkvxznjkdnlmnopqrstujriajsephknjqzmoczooooznrordocyjbrgvutyjbzabjqzmoczgvutyjbzab")
    puts "ok 1031 HEP_OK_TOKEN"
    check(1032, "iisvwxhyzabcdefthisughijklmnopisqrstitthsuvwxyzs", "ddnqrsctuvwxyzaocdnpbcdefghijkdnlmnodoocnpqrstun")
    puts "ok 1032 HEP_OK_TOKEN"
    check(1033, "thestwhhi1a2d3g4jth2iia2d3g41a2d34g4j1j", "ocznorccdzvaybbceocaddvaybbczvaybcbceze")
    puts "ok 1033 HEP_OK_TOKEN"
    check(1034, "tetestt input with spacest", "ozoznooidikpoirdocinkvxzno")
    puts "ok 1034 HEP_OK_TOKEN"
    check(1035, "1a", "zv")
    puts "ok 1035 HEP_OK_TOKEN"
    check(1036, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwtheq1a2d3g4juickbrtttownfoxjumpsoverthelazydogithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmroczlzvaybbcepdxfwmooojriajsephknjqzmoczgvutyjbdocecee")
    puts "ok 1036 HEP_OK_TOKEN"
    check(1037, "ttsi1a2d3ttestthequickbrownfoxjumpsoverthelazydoog123with2iis1a1a2d3etethattteswtwithhazydogzydoghyxysswith3jistteswtwithhazydog", "oondzvaybooznooczlpdxfwmjriajsephknjqzmoczgvutyjjbzabrdocaddnzvzvaybzozocvoooznrordoccvutyjbutyjbctstnnrdocbednooznrordoccvutyjb")
    puts "ok 1037 HEP_OK_TOKEN"
    check(1038, "spacesopisqrstuvwxetehtzstwithyzt1a2d3g4j", "nkvxznjkdnlmnopqrszozcounordoctuozvaybbce")
    puts "ok 1038 HEP_OK_TOKEN"
    check(1039, "withthequickbrownfoxjumpswiththequickbrvwxyzabcdefghijkl", "rdococzlpdxfwmjriajsephknrdococzlpdxfwmqrstuvwxyzabcdefg")
    puts "ok 1039 HEP_OK_TOKEN"
    check(1040, "yxytttttsswith", "tstooooonnrdoc")
    puts "ok 1040 HEP_OK_TOKEN"
    check(1041, "withthequickbrownfoxjumpsoverthelazydoqg123", "rdococzlpdxfwmjriajsephknjqzmoczgvutyjlbzab")
    puts "ok 1041 HEP_OK_TOKEN"
    check(1042, "testwhith2iis1etehtstwitha2withthequickbrownfoxjumpsoverthelthequickbrownfoxojumpsovverthelazydogdog1g41a2d3gf4jj", "oznorcdocaddnzzozconordocvardococzlpdxfwmjriajsephknjqzmoczgoczlpdxfwmjriajsjephknjqqzmoczgvutyjbyjbzbczvaybbacee")
    puts "ok 1042 HEP_OK_TOKEN"
    check(1043, "xxx", "sss")
    puts "ok 1043 HEP_OK_TOKEN"
    check(1044, "ttttvwxyzaiissbcdefghijkl", "ooooqrstuvddnnwxyzabcdefg")
    puts "ok 1044 HEP_OK_TOKEN"
    check(1045, "spaes", "nkvzn")
    puts "ok 1045 HEP_OK_TOKEN"
    check(1046, "iisitestmpsoverwiispeacsjjnput1iis1a2d3g41a2d3g4jja2d3g41a2d3gg4iis", "ddndoznohknjqzmrddnkzvxneeikpozddnzvaybbczvaybbceevaybbczvaybbbcddn")
    puts "ok 1046 HEP_OK_TOKEN"
    check(1047, "iisvwsxhyzabcdefthisughijthequickmpsovverthelagklmnopisqrstitthsuvwxyzs", "ddnqrnsctuvwxyzaocdnpbcdeoczlpdxfhknjqqzmoczgvbfghijkdnlmnodoocnpqrstun")
    puts "ok 1047 HEP_OK_TOKEN"
    check(1048, "iissvwxhyzabcdefth1a2dd3isghijklmnopisqrstitthsuvwxyzs", "ddnnqrsctuvwxyzaoczvayybdnbcdefghijkdnlmnodoocnpqrstun")
    puts "ok 1048 HEP_OK_TOKEN"
    check(1049, "abcdefghijklmpqrstus2iis1dga2d3g41a2i", "vwxyzabcdefghklmnopnaddnzybvaybbczvad")
    puts "ok 1049 HEP_OK_TOKEN"
  end

  def test_0021
    check(1050, "etethattteswtwithhazydogzydoghythequicownfoxojumpsovverthelazydogysswith", "zozocvoooznrordoccvutyjbutyjbctoczlpdxjriajsjephknjqqzmoczgvutyjbtnnrdoc")
    puts "ok 1050 HEP_OK_TOKEN"
    check(1051, "itttiis1a2tteswtawithhazydog41a2dtestwiththequickbrowfoxjuthis", "doooddnzvaooznrovrdoccvutyjbczvayoznordococzlpdxfwmjrajsepocdn")
    puts "ok 1051 HEP_OK_TOKEN"
    check(1052, "aiiiaspiisvwxhyzabcdefth1a2dd3isghijklmnopisqrstitthsuvwxyzseacs", "vdddvnkddnqrsctuvwxyzaoczvayybdnbcdefghijkdnlmnodoocnpqrstunzvxn")
    puts "ok 1052 HEP_OK_TOKEN"
    check(1053, "withthequickbrownfoxjumtettttttstwjhs1a2tdthequickbrownfoxjumpsoverthettttteswtwithdogwlazydog123overthelazydog123", "rdococzlpdxfwmjriajsephozoooooonorecnzvaoyoczlpdxfwmjriajsephknjqzmoczoooooznrordocyjbrgvutyjbzabjqzmoczgvutyjbzab")
    puts "ok 1053 HEP_OK_TOKEN"
    check(1054, "theq1a2d3g4jcuickbrownfoxjumepsoverthelazydo1a2d3g433jg", "oczlzvaybbcexpdxfwmjriajsephzknjqzmoczgvutyjzvaybbcbbeb")
    puts "ok 1054 HEP_OK_TOKEN"
    check(1055, "iistttteswtwithdogs", "ddnooooznrordocyjbn")
    puts "ok 1055 HEP_OK_TOKEN"
    check(1056, "vwxyzabcdefghijksl mntest input with sxyz", "qrstuvwxyzabcdefngihioznoidikpoirdocinstu")
    puts "ok 1056 HEP_OK_TOKEN"
    check(1057, "aetethattteswtwithwithhazydogzydoghythequicownfoxojumpsovverthelazydogysswithbcdefghijklmpqrstuvwxyz", "vzozocvoooznrordocrdoccvutyjbutyjbctoczlpdxjriajsjephknjqqzmoczgvutyjbtnnrdocwxyzabcdefghklmnopqrstu")
    puts "ok 1057 HEP_OK_TOKEN"
    check(1058, "aisithedquickbrownfoxjuvwxyzabcdefghijklmnopisqrstitthsuvwxyzmpsovexrthvwxyzabcdefghijklspeacs", "vdndoczylpdxfwmjriajsepqrstuvwxyzabcdefghijkdnlmnodoocnpqrstuhknjqzsmocqrstuvwxyzabcdefgnkzvxn")
    puts "ok 1058 HEP_OK_TOKEN"
    check(1059, "spacesopisqrstuvwxyzth1equickbrownfoxjumpsoverthelaezydog123stwiththequickbrownfoxjuthnisispeacs", "nkvxznjkdnlmnopqrstuoczzlpdxfwmjriajsephknjqzmoczgvzutyjbzabnordococzlpdxfwmjriajsepocidndnkzvxn")
    puts "ok 1059 HEP_OK_TOKEN"
    check(1060, "spacesopisqabcdefghijklmnoptestmpsoverwithaiispeyzqrstuvwxyz", "nkvxznjkdnlvwxyzabcdefghijkoznohknjqzmrdocvddnkztulmnopqrstu")
    puts "ok 1060 HEP_OK_TOKEN"
    check(1061, "etethattteswtwithhazydogzydoghyxyssgwitth", "zozocvoooznrordoccvutyjbutyjbctstnnbrdooc")
    puts "ok 1061 HEP_OK_TOKEN"
    check(1062, "theequickbrowrnfoxjumpsovvertthelag", "oczzlpdxfwmjrmiajsephknjqqzmooczgvb")
    puts "ok 1062 HEP_OK_TOKEN"
    check(1063, "spacesopisqrstuvwxyzth1equickbrownfoxjumpsoverthelaezydog123stwiththequickbrownfoxjuthhnisispeacs", "nkvxznjkdnlmnopqrstuoczzlpdxfwmjriajsephknjqzmoczgvzutyjbzabnordococzlpdxfwmjriajsepoccidndnkzvxn")
    puts "ok 1063 HEP_OK_TOKEN"
    check(1064, "abcdefghijvwxyzabcdefghietehyxysswithntest input with spacesopisqrstuvwxyzklmpqrstuvwxyz", "vwxyzabcdeqrstuvwxyzabcdzozctstnnrdocioznoidikpoirdocinkvxznjkdnlmnopqrstufghklmnopqrstu")
    puts "ok 1064 HEP_OK_TOKEN"
    check(1065, "1a2d3g41thequickbrownfoxojumpsovverthelazydoga2d3gtestmpsoverwtheq1a2d3g4jvwxyzabcdevwxyzabcdefghijklmnopqrstuvtttttestwumpsoverthelazydogithj4jj", "zvaybbczoczlpdxfwmjriajsjephknjqqzmoczgvutyjbvaybboznohknjqzmroczlzvaybbceqrstuvwxyzqrstuvwxyzabcdefghijklmnopqoooooznorphknjqzmoczgvutyjbdocecee")
    puts "ok 1065 HEP_OK_TOKEN"
    check(1066, "htttestmpsoverttthtttttts2iis1idga2d3g411a2ih", "coooznohknjqzmooocoooooonaddnzdybvaybbczzvadc")
    puts "ok 1066 HEP_OK_TOKEN"
    check(1067, "ttttts2itis1dga2d3g411a2ixy", "ooooonadodnzybvaybbczzvadst")
    puts "ok 1067 HEP_OK_TOKEN"
    check(1068, "spacesopisqrstuvwxyzt", "nkvxznjkdnlmnopqrstuo")
    puts "ok 1068 HEP_OK_TOKEN"
    check(1069, "ittttiis1a2tteswtawithhazydog41a2dtestwiththequickbrownfoxjuthis", "dooooddnzvaooznrovrdoccvutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 1069 HEP_OK_TOKEN"
    check(1070, "thestwhhi1a2d3g4jth2iia2d3g41a2d34g14j1j", "ocznorccdzvaybbceocaddvaybbczvaybcbzceze")
    puts "ok 1070 HEP_OK_TOKEN"
    check(1071, "s2iis1da2d3g41a22id3g4jjis", "naddnzyvaybbczvaadybbceedn")
    puts "ok 1071 HEP_OK_TOKEN"
    check(1072, "vwxyzabcdevwxyzabcdefghijklmnopqrsetuvwxytuvwxyzthedqitthsuickbrgownfroxjumpsoveazydog123", "qrstuvwxyzqrstuvwxyzabcdefghijklmnzopqrstopqrstuoczyldoocnpdxfwmbjriamjsephknjqzvutyjbzab")
    puts "ok 1072 HEP_OK_TOKEN"
    check(1073, "1a2d3g41thequickbrowniis1a2sd3gttteswtwithhazydog4stmpsoverwithaiispeacsjjfoxojumpsovverthelazydoga2d3gtestmpsoverwithj4jj", "zvaybbczoczlpdxfwmjriddnzvanybboooznrordoccvutyjbcnohknjqzmrdocvddnkzvxneeajsjephknjqqzmoczgvutyjbvaybboznohknjqzmrdocecee")
    puts "ok 1073 HEP_OK_TOKEN"
    check(1074, "tvwxpyzabcdefghabcdefghijklmpqrstuvwxyzijkl", "oqrsktuvwxyzabcvwxyzabcdefghklmnopqrstudefg")
    puts "ok 1074 HEP_OK_TOKEN"
    check(1075, "iis1a2sd3gwttteswtazydog41a2dtestwiththequickbrownfoxjuthis", "ddnzvanybbroooznrovutyjbczvayoznordococzlpdxfwmjriajsepocdn")
    puts "ok 1075 HEP_OK_TOKEN"
    check(1076, "etethattteswtwithhazydogzydoghyxysswiththequickbrownvwxyzabcdefghijvklmnopqrstuvwxyzfoxjuelazydog", "zozocvoooznrordoccvutyjbutyjbctstnnrdococzlpdxfwmjriqrstuvwxyzabcdeqfghijklmnopqrstuajsepzgvutyjb")
    puts "ok 1076 HEP_OK_TOKEN"
    check(1077, "tvwxyzabcdefghabcdefghijklmpqrstuvwxyzijklspeacsses", "oqrstuvwxyzabcvwxyzabcdefghklmnopqrstudefgnkzvxnnzn")
    puts "ok 1077 HEP_OK_TOKEN"
    check(1078, "iis1iiyetethattteswtitthswithhazydogzydoghyxysswithxxyys1a2d3g4etehtstwith1a2d3jg4jja2d3g4tt1a2dt3g4iis", "ddnzddtzozocvoooznrodoocnrdoccvutyjbutyjbctstnnrdocssttnzvaybbczozconordoczvaybebceevaybbcoozvayobbcddn")
    puts "ok 1078 HEP_OK_TOKEN"
    check(1079, "sithequickbrownfabcdefghijklmnop2iis1a2d3g41a2d3g4jjqrstuvwxyzoxojumpsovverthelazydogs", "ndoczlpdxfwmjriavwxyzabcdefghijkaddnzvaybbczvaybbceelmnopqrstujsjephknjqqzmoczgvutyjbn")
    puts "ok 1079 HEP_OK_TOKEN"
    check(1080, "vwxyzabcdefghijkl mntest input with spacetttsopisqrstuvwxyz", "qrstuvwxyzabcdefgihioznoidikpoirdocinkvxzooonjkdnlmnopqrstu")
    puts "ok 1080 HEP_OK_TOKEN"
    check(1081, "theq1a2d3g4jcuickbrownfoxjumepsov1a2d3g43jerthelazydo1a2d3g433jg", "oczlzvaybbcexpdxfwmjriajsephzknjqzvaybbcbezmoczgvutyjzvaybbcbbeb")
    puts "ok 1081 HEP_OK_TOKEN"
    check(1082, "iistestwiththequickbroewnfoxjuthis is a testmpsosverwith", "ddnoznordococzlpdxfwmjzriajsepocdnidnivioznohknjnqzmrdoc")
    puts "ok 1082 HEP_OK_TOKEN"
    check(1083, "etethattteswtwithhazyddoghyxyssgwitth", "zozocvoooznrordoccvutyyjbctstnnbrdooc")
    puts "ok 1083 HEP_OK_TOKEN"
    check(1084, "vwxyzabcdevwxyzabcdeftheq1a2d3g4jcuickbrownfoxjumepsov1a2d3g43jerthelazydo1a2d3g433jgqrstuvwxytuvwxownfoxjumpsoverthelaiiss", "qrstuvwxyzqrstuvwxyzaoczlzvaybbcexpdxfwmjriajsephzknjqzvaybbcbezmoczgvutyjzvaybbcbbeblmnopqrstopqrsjriajsephknjqzmoczgvddnn")
    puts "ok 1084 HEP_OK_TOKEN"
    check(1085, "etethattteswtwithhazydogzydxxyoghyxyssgwitth", "zozocvoooznrordoccvutyjbutysstjbctstnnbrdooc")
    puts "ok 1085 HEP_OK_TOKEN"
    check(1086, "iits1a2tteswtwithhaacsjj", "ddonzvaooznrordoccvvxnee")
    puts "ok 1086 HEP_OK_TOKEN"
    check(1087, "testmpsosverwith", "oznohknjnqzmrdoc")
    puts "ok 1087 HEP_OK_TOKEN"
    check(1088, "iis1iis1a2d3g41a2d3g4jja2disqrstitthsuvwxyzg41a2d3g4iis", "ddnzddnzvaybbczvaybbceevaydnlmnodoocnpqrstubczvaybbcddn")
    puts "ok 1088 HEP_OK_TOKEN"
    check(1089, "ia", "dv")
    puts "ok 1089 HEP_OK_TOKEN"
    check(1090, "vwxyzabcdefghijkl s2iis1da2d3g41a2ixymntest input with spacesopisqrstuvwxyz", "qrstuvwxyzabcdefginaddnzyvaybbczvadsthioznoidikpoirdocinkvxznjkdnlmnopqrstu")
    puts "ok 1090 HEP_OK_TOKEN"
    check(1091, "1a2d3gthequickbabcdefghijklmnopqrstuvwxyzrownfoxjumpsovverthelazydogiis4j5m6p9s8yv7y0z", "zvaybboczlpdxfwvwxyzabcdefghijklmnopqrstumjriajsephknjqqzmoczgvutyjbddncedhekhngtqftyu")
    puts "ok 1091 HEP_OK_TOKEN"
    check(1092, "1a2d3gthequickbabcdefghijklmnopqrstuvwxyzrownfoxjumpsovverthelazydogiis4j5m6paisithedquickbrownfoxjuvwxyzabcdefghijklmnopisqrstitthsuvwxyzmpsovexrthvwxyzabcdefghijklspeacsaisithedquickbrownfoxjumpsovexrthvwxyzabcdefghijklspeacs9s8yv7y0z", "zvaybboczlpdxfwvwxyzabcdefghijklmnopqrstumjriajsephknjqqzmoczgvutyjbddncedhekvdndoczylpdxfwmjriajsepqrstuvwxyzabcdefghijkdnlmnodoocnpqrstuhknjqzsmocqrstuvwxyzabcdefgnkzvxnvdndoczylpdxfwmjriajsephknjqzsmocqrstuvwxyzabcdefgnkzvxnhngtqftyu")
    puts "ok 1092 HEP_OK_TOKEN"
    check(1093, "1a2d3g41a2dvwxyzabcdevwxyzabcdefghijklmnopqrstuvrwxyzfghijklmn4j3j", "zvaybbczvayqrstuvwxyzqrstuvwxyzabcdefghijklmnopqmrstuabcdefghicebe")
    puts "ok 1093 HEP_OK_TOKEN"
    check(1094, "1a3jj", "zvbee")
    puts "ok 1094 HEP_OK_TOKEN"
    check(1095, "tethazydmntesiisjjtspacesoogst", "ozocvutyhioznddneeonkvxznjjbno")
    puts "ok 1095 HEP_OK_TOKEN"
    check(1096, "etethattteswtitthsswithhazydogzydoghyxysswithazytdmntestspacesoogth", "zozocvoooznrodoocnnrdoccvutyjbutyjbctstnnrdocvutoyhioznonkvxznjjboc")
    puts "ok 1096 HEP_OK_TOKEN"
    check(1097, "iistestwiththequickbrownfoxspeacstestesjuthis is a testmpsosverwith", "ddnoznordococzlpdxfwmjriajsnkzvxnoznoznepocdnidnivioznohknjnqzmrdoc")
    puts "ok 1097 HEP_OK_TOKEN"
    check(1098, "vwxyzabcdefghijklmnopisqqrstitthsuvwxyz", "qrstuvwxyzabcdefghijkdnllmnodoocnpqrstu")
    puts "ok 1098 HEP_OK_TOKEN"
    check(1099, "qthequiis1iis1a2d3g41a2d3g4jja2disqrstitthsuvwxyzg41a2d3g4iisag", "loczlpddnzddnzvaybbczvaybbceevaydnlmnodoocnpqrstubczvaybbcddnvb")
    puts "ok 1099 HEP_OK_TOKEN"
  end
end
