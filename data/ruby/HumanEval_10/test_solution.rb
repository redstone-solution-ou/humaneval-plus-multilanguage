require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, string, expected)
      got = make_palindrome(string)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "", "")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "x", "x")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "xyz", "xyzyx")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "xyx", "xyx")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "jerry", "jerryrrej")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "race", "racecar")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "level", "level")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "tenet", "tenet")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "noon", "noon")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "redder", "redder")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "refer", "refer")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "dewed", "dewed")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "madam", "madam")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "malayalam", "malayalam")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "radar", "radar")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "r", "r")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "rrefrerace", "rrefreracecarerferr")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "erace", "eracecare")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "raracece", "raracececarar")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "rrrefrear", "rrrefrearaerferrr")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "raceredder", "raceredderecar")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "araracecae", "araracecaeacecarara")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "rradar", "rradarr")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "racrrefreraceereddrce", "racrrefreraceereddrcecrddereecarerferrcar")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "levevl", "levevlvevel")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "lracrrefreraceereddrceevel", "lracrrefreraceereddrceeveleveecrddereecarerferrcarl")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "rrefreracrefere", "rrefreracreferefercarerferr")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "rardar", "rardaradrar")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "levevltenet", "levevltenetlvevel")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "racrrefreraceeredrdrce", "racrrefreraceeredrdrcecrdrdereecarerferrcar")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "racrrefracrrefreraceereddrceaceereddrce", "racrrefracrrefreraceereddrceaceereddrcecrddereecaecrddereecarerferrcarferrcar")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "ararracrrefreraceeredrdrceacecae", "ararracrrefreraceeredrdrceacecaecrdrdereecarerferrcarrara")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "noradarolevevln", "noradarolevevlnlveveloradaron")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "rrefreralevevlce", "rrefreralevevlceclvevelarerferr")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "racrrefreraceereddrcerrefrerace", "racrrefreraceereddrcerrefreracecarerferrecrddereecarerferrcar")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "onoon", "onoono")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "rrefreraracecee", "rrefreraraceceececararerferr")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "tene", "tenet")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "racrrefddrce", "racrrefddrcecrddferrcar")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "dedwed", "dedwedewded")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "erradarrace", "erradarracecarradarre")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "acece", "acececa")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "leevel", "leeveleveel")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "racrrefrracrrefracrrefreraceereddrceaceereddrceacrrefreraceereddrceaceereddrce", "racrrefrracrrefracrrefreraceereddrceaceereddrceacrrefreraceereddrceaceereddrcecrddereecaecrddereecarerferrcaecrddereecaecrddereecarerferrcarferrcarrferrcar")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "rr", "rr")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "rrefreracrdewede", "rrefreracrdewedewedrcarerferr")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "rrrarteneacecee", "rrrarteneaceceececaenetrarrr")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "malaylalam", "malaylalamalalyalam")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "rarcrrefreraceereddrcerrefrerace", "rarcrrefreraceereddrcerrefreracecarerferrecrddereecarerferrcrar")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "rrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedcee", "rrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrr")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "erradarracerradarracee", "erradarracerradarraceecarradarrecarradarre")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "lveevel", "lveeveleveevl")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "rrefreracreerradarracefere", "rrefreracreerradarraceferefecarradarreercarerferr")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "lracrrefreraceereddrceeveltenet", "lracrrefreraceereddrceeveltenetleveecrddereecarerferrcarl")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneacededwedcee", "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "rardaar", "rardaaraadrar")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "erradarracerrlracrrefreraceereddrceeveladarracee", "erradarracerrlracrrefreraceereddrceeveladarraceecarradaleveecrddereecarerferrcarlrrecarradarre")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "levevllevevl", "levevllevevlvevellvevel")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "rrerradarracerradarraceeefreracrefere", "rrerradarracerradarraceeefreracreferefercarerfeeecarradarrecarradarrerr")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "maadam", "maadamadaam")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "ded", "ded")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "CIB", "CIBIC")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "rarcrrefreraceereddrcerrrefrefrace", "rarcrrefreraceereddrcerrrefrefracecarferferrrecrddereecarerferrcrar")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "lvevl", "lvevl")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "re", "rer")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "lracrrefreraceedewedreddrceevel", "lracrrefreraceedewedreddrceeveleveecrdderdewedeecarerferrcarl")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedcee", "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedceecdewdedecaeneecrddecreecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "racrraefracrrefreraceereddrcerrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeaceereddrce", "racrraefracrrefreraceereddrcerrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeaceereddrcecrddereecaeecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrrecrddereecarerferrcarfearrcar")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "rdewedr", "rdewedr")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "rrraertracrrefraclracrrefreracceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedcee", "rrraertracrrefraclracrrefreracceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedceecdewdedecaeneecrddecreecaecrddereecarerferrtenetleveecrddereeccarerferrcarlcarferrcartrearrr")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "mraceredderadam", "mraceredderadamadaredderecarm")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "onnoon", "onnoonno")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "lenet", "lenetenel")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "lrrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeveevel", "lrrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeveeveleveeveecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrrl")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "racrraefracrrefreraceereddrcerrraertracrrefracerrefreraceereddrceaceereddrceeneacededwedceeaceereddrce", "racrraefracrrefreraceereddrcerrraertracrrefracerrefreraceereddrceaceereddrceeneacededwedceeaceereddrcecrddereecaeecdewdedecaeneecrddereecaecrddereecarerferrecarferrcartrearrrecrddereecarerferrcarfearrcar")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "malalam", "malalam")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "erac", "eracare")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "malaararacecaelam", "malaararacecaelamaleacecararaalam")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "levelevellonoon", "levelevellonoonollevelevel")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "acracrrefreraceeredrdrcee", "acracrrefreraceeredrdrceecrdrdereecarerferrcarca")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "errradarracerradarracee", "errradarracerradarraceecarradarrecarradarrre")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "rarcrrefreraceereddrccerrrefrefrace", "rarcrrefreraceereddrccerrrefrefracecarferferrreccrddereecarerferrcrar")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "malatenetlam", "malatenetlamaltenetalam")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "levelevellonoonracrrefddrce", "levelevellonoonracrrefddrcecrddferrcarnoonollevelevel")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "malatenetlamrardaar", "malatenetlamrardaaraadrarmaltenetalam")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "rrefreralevevlmalalamce", "rrefreralevevlmalalamcecmalalamlvevelarerferr")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "malalllam", "malalllamalllalam")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "rraddar", "rraddarr")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "acracrrerardaarcee", "acracrrerardaarceecraadrarerrcarca")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "lracrrefrereddrceeveltenet", "lracrrefrereddrceeveltenetleveecrddererferrcarl")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "CCIB", "CCIBICC")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "racelevevlredder", "racelevevlredderlvevelecar")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "redderradar", "redderradarredder")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "mracereddreradam", "mracereddreradamadarerdderecarm")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "rarcrrefreraceereddrrrefreralevevlmalalamcecerrefrerace", "rarcrrefreraceereddrrrefreralevevlmalalamcecerrefreracecarerferrececmalalamlvevelarerferrrddereecarerferrcrar")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "rarcrrefreraceereddrcerlevelevellonoonracrrefddrcerrefrefrace", "rarcrrefreraceereddrcerlevelevellonoonracrrefddrcerrefrefracecarferferrecrddferrcarnoonollevelevelrecrddereecarerferrcrar")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "errrefrerar", "errrefrerarerferrre")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "malarrefreracraeerradarraceferelam", "malarrefreracraeerradarraceferelamalerefecarradarreearcarerferralam")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "rlevevltenetrefreracrdewede", "rlevevltenetrefreracrdewedewedrcarerfertenetlvevelr")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneaceredderdedwedcee", "rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneaceredderdedwedceecdewdedredderecaeneecrddereecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "rrraertracrrefraclracrrefreraceereddrceeveltenetrrerfreraceereddrceaceereddrceeneacededwedcee", "rrraertracrrefraclracrrefreraceereddrceeveltenetrrerfreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerfrerrtenetleveecrddereecarerferrcarlcarferrcartrearrr")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "rmraceredderadamefer", "rmraceredderadameferefemadaredderecarmr")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "malalllnoonam", "malalllnoonamanoonlllalam")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "zzzazyzzz", "zzzazyzzzyzazzz")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "racecar", "racecar")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "pneumonoultramicroscopicsilicovolcanoconiosis", "pneumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomuenp")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "babad", "babadabab")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "abab", "ababa")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "a", "a")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "ab", "aba")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "abc", "abcba")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "abacabadabacaba", "abacabadabacaba")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "aaaaa", "aaaaa")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "aabc", "aabcbaa")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "racababecar", "racababecaracebabacar")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "abacabadabaccaba", "abacabadabaccabadabacaba")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "zzzabzz", "zzzabzzbazzz")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "abbc", "abbcbba")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "m", "m")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "abaacabadabacaba", "abaacabadabacabadabacaaba")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "baad", "baadaab")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "zzzabaacabadabacabaazyzzz", "zzzabaacabadabacabaazyzzzyzaabacabadabacaabazzz")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "rababecar", "rababecaracebabar")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "dbabad", "dbabadababd")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "baabacabadabaccabaad", "baabacabadabaccabaadaabaccabadabacabaab")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "P", "P")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "zzabaazyzzz", "zzabaazyzzzyzaabazz")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "p", "p")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "aaab", "aaabaaa")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "racabaacabadabacabaecar", "racabaacabadabacabaecaraceabacabadabacaabacar")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "aapneumonoultranmicroscopicsilicovolcanoconiosis", "aapneumonoultranmicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimnartluonomuenpaa")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "Pdbabad", "PdbabadababdP")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "abacacbadabacaba", "abacacbadabacabadabcacaba")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "pnababamicroscopicsilicovolcanoconiosis", "pnababamicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimababanp")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "pneumonoultramicroscopicsilicovolcanoconiosi", "pneumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomuenp")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "aaa", "aaa")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosis", "pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "baabacabadabaccabaadaaab", "baabacabadabaccabaadaaabaaadaabaccabadabacabaab")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "mp", "mpm")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "pneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosis", "pneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaibaocsorcimartluonomuenp")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "abacacbadabacabababad", "abacacbadabacabababadabababacabadabcacaba")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "abacabaaaabdabacca", "abacabaaaabdabaccabadbaaaabacaba")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "racabaacabadabacababcaecar", "racabaacabadabacababcaecaraceacbabacabadabacaabacar")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "bbac", "bbacabb")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "baabacabadabcabaccabaadaaab", "baabacabadabcabaccabaadaaabaaadaabaccabacbadabacabaab")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "pnevolcanoconiosi", "pnevolcanoconiosisoinoconaclovenp")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "Pdbababd", "PdbababdP")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosis", "pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "mm", "mm")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosis", "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "pneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "abaad", "abaadaaba")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "pneumonoacabadabaccababapicsilicovolcanoconiosis", "pneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenp")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "pneumonoultramicroscopicsilicovconiosis", "pneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenp")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "pnababascopicsilicovolcanoconiosis", "pnababascopicsilicovolcanoconiosisoinoconaclovociliscipocsababanp")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "abca", "abcacba")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "zzabaazabacacbadabacabayzzz", "zzabaazabacacbadabacabayzzzyabacabadabcacabazaabazz")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "raabacabaecar", "raabacabaecaraceabacabaar")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "bbaracababecarc", "bbaracababecarcracebabacarabb")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "mmm", "mmm")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "babbc", "babbcbbab")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "mmmlicovolcanoconiosis", "mmmlicovolcanoconiosisoinoconaclovocilmmm")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "abaadd", "abaaddaaba")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "azzabaazyzzz", "azzabaazyzzzyzaabazza")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "pnababascopicsilicovolcaanoconiosis", "pnababascopicsilicovolcaanoconiosisoinoconaaclovociliscipocsababanp")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "rababecrar", "rababecrarcebabar")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "pnebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosis", "pnebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomubaaadaabaccabadabacabaabenp")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisbsisoinoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "ppneumonoacabadabaccababapicsilicovolcanoconiosis", "ppneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenpp")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "mmmlicovolcanoconiosiabcas", "mmmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmm")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis", "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "racabbabecar", "racabbabecaracebabbacar")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "aaaa", "aaaa")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniosisbsisoinnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "pnababamicrosopicsilicovolcanoconiosis", "pnababamicrosopicsilicovolcanoconiosisoinoconaclovocilisciposorcimababanp")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "pneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcas", "pneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabracebabacaracaibaocsorcimartluonomuenp")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "d", "d")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "apneumonoultramicroscopicsilicovconiosis", "apneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenpa")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "rpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "rpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "mmpneumonoultramicroscoabioacabadabaccababapicsilicovolcanooniosis", "mmpneumonoultramicroscoabioacabadabaccababapicsilicovolcanooniosisoinoonaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpmm")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "zzzabaacabadabacabammmlicovolcanoconiosiabcas", "zzzabaacabadabacabammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabacabadabacaabazzz")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "aaaaabab", "aaaaababaaaaa")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "zzzabaacababdabazyzzz", "zzzabaacababdabazyzzzyzabadbabacaabazzz")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosis", "pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "zzzabaacababdababaadazyzzz", "zzzabaacababdababaadazyzzzyzadaababadbabacaabazzz")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "babbbc", "babbbcbbbab")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "pneumonoultramicroscoabiacaracababecarbadabaccilicovolcanoconiosiabcas", "pneumonoultramicroscoabiacaracababecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebabacaracaibaocsorcimartluonomuenp")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "babbcabca", "babbcabcacbacbbab")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "ababad", "ababadababa")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "babbcabcad", "babbcabcadacbacbbab")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "abacacbadabacaaba", "abacacbadabacaabaacabadabcacaba")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "pneumonoultramicroscopicsilicovolcnanoconiosis", "pneumonoultramicroscopicsilicovolcnanoconiosisoinoconanclovociliscipocsorcimartluonomuenp")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "pneuababadmonoultramicroscopicsilicovconiosis", "pneuababadmonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomdababauenp")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "dd", "dd")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "abbcabpneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosiscad", "abbcabpneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosiscadacsisoinoconaclovociliscipababaccabadabacaibaocsorcimartluonomuenpbacbba")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "baabacabca", "baabacabcacbacabaab")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "raceacar", "raceacaracaecar")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisz", "zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazz")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "apneumonoultramicroscoabioacabadabaccababapicsilibaad", "apneumonoultramicroscoabioacabadabaccababapicsilibaadaabiliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosis", "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacabadabaccababapicsilicovolcanoconiosis", "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "bbbabbbc", "bbbabbbcbbbabbb")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "mmpnababamicroscopicsilicovolcanoconiosisP", "mmpnababamicroscopicsilicovolcanoconiosisPsisoinoconaclovociliscipocsorcimababanpmm")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis", "pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenp")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "aa", "aa")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "ppneumonoacabadabaccababapicsilicovoilcanoconiosis", "ppneumonoacabadabaccababapicsilicovoilcanoconiosisoinoconacliovociliscipababaccabadabacaonomuenpp")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "UBI", "UBIBU")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "UBIracabaacabadabacababcaecarI", "UBIracabaacabadabacababcaecarIraceacbabacabadabacaabacarIBU")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "pneumonoacabadabaccababapicsilicovolcis", "pneumonoacabadabaccababapicsilicovolcisiclovociliscipababaccabadabacaonomuenp")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "aaaaabzzabaazyzzzab", "aaaaabzzabaazyzzzabazzzyzaabazzbaaaaa")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "WXcKAI", "WXcKAIAKcXW")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "rar", "rar")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "bbabad", "bbabadababb")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosis", "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "pneumonaaaaoacabadabaccababapicsilicovolcis", "pneumonaaaaoacabadabaccababapicsilicovolcisiclovociliscipababaccabadabacaoaaaanomuenp")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "baabaacabadabcabaccabab", "baabaacabadabcabaccababaccabacbadabacaabaab")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "abacabadaabaccaba", "abacabadaabaccabaadabacaba")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "apneumonoultramicrovolcanoconiosisnoconoiosisb", "apneumonoultramicrovolcanoconiosisnoconoiosisbsisoionoconsisoinoconaclovorcimartluonomuenpa")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "pneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis", "pneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenp")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "aba", "aba")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "apneunmonoultramisclibaad", "apneunmonoultramisclibaadaabilcsimartluonomnuenpa")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "bc", "bcb")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "UBIzzabaazyzzz", "UBIzzabaazyzzzyzaabazzIBU")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abacabaaaabdabacc", "abacabaaaabdabaccabadbaaaabacaba")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcas", "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "add", "adda")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "mmpnababamicroscopicsilcicovolcanoconiosisP", "mmpnababamicroscopicsilcicovolcanoconiosisPsisoinoconaclovocicliscipocsorcimababanpmm")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "rabaabecrar", "rabaabecrarcebaabar")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "racabbar", "racabbarabbacar")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "rapneumonoacabadabaccababapicsilicovolcisr", "rapneumonoacabadabaccababapicsilicovolcisrsiclovociliscipababaccabadabacaonomuenpar")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "pneumonoacabadabaccababapicsiliecovolcanoconiosis", "pneumonoacabadabaccababapicsiliecovolcanoconiosisoinoconaclovoceiliscipababaccabadabacaonomuenp")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "rrar", "rrarr")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "mmmlicovolcanoconiosiabcaracabbars", "mmmlicovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocilmmm")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad", "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisabecar", "aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisabecaracebasisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenpbbacara")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaad", "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababilabcicovolcanoconiosisacecar", "rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbalibabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "raracecarcabaacabadabacabaecar", "raracecarcabaacabadabacabaecaraceabacabadabacaabacracecarar")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsailicovolcanoconiosis", "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsailicovolcanoconiosisoinoconaclovociliascsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "pneumonoultramicroscopicsilicovolcanoaosis", "pneumonoultramicroscopicsilicovolcanoaosisoaonaclovociliscipocsorcimartluonomuenp")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "abba", "abba")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "pnoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "pnoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomueonp")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "aaabababbaracababecarc", "aaabababbaracababecarcracebabacarabbababaaa")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "racababecaar", "racababecaaraacebabacar")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanobabbcconiosisacecar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "baabacabadabcabacaab", "baabacabadabcabacaabaacabacbadabacabaab")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "zzzabaacabbabdabazyzzz", "zzzabaacabbabdabazyzzzyzabadbabbacaabazzz")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "mmmlirababecrarcovolcanoconiosiabcaracabbars", "mmmlirababecrarcovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocrarcebabarilmmm")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "ammmlicovolcanoconiosiabcasb", "ammmlicovolcanoconiosiabcasbsacbaisoinoconaclovocilmmma")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "babba", "babbab")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "pneumonoultramiroscopicsilicovolcanoaosis", "pneumonoultramiroscopicsilicovolcanoaosisoaonaclovociliscipocsorimartluonomuenp")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "pneumonoultramirbadabaccababapicsilicovolcanoconiosiabcas", "pneumonoultramirbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabrimartluonomuenp")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "bbaracabaabacabadabcabacbaabaacabadabcabaccababcabaadaaabbabecarc", "bbaracabaabacabadabcabacbaabaacabadabcabaccababcabaadaaabbabecarcracebabbaaadaabacbabaccabacbadabacaabaabcabacbadabacabaabacarabb")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "raceacrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecardr", "raceacrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecardracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprcaecar")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "rababecraar", "rababecraarcebabar")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "canoconiosisnoconoiosisb", "canoconiosisnoconoiosisbsisoionoconsisoinoconac")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "abaaabacabadabacaba", "abaaabacabadabacabaaaba")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "mmpnababamicroscopicsilicovzzabaazyzzzolcanoconiosisP", "mmpnababamicroscopicsilicovzzabaazyzzzolcanoconiosisPsisoinoconaclozzzyzaabazzvociliscipocsorcimababanpmm")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "rabaecraar", "rabaecraarceabar")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanoconiosis", "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabpacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "pnevolcanocoabcaniobabbcabcadsi", "pnevolcanocoabcaniobabbcabcadsisdacbacbbaboinacbaoconaclovenp")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "abacabadaaabacaba", "abacabadaaabacabaaadabacaba")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "bbaracababebaabacabcacarc", "bbaracababebaabacabcacarcracacbacabaabebabacarabb")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "babbcbc", "babbcbcbbab")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconbaaadaabaccabadabacabaabacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "pppneumonoacabadabaccababapicsilicovolcanoconiocovolcanoconiosis", "pppneumonoacabadabaccababapicsilicovolcanoconiocovolcanoconiosisoinoconaclovocoinoconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "abaaabacabadabacaaba", "abaaabacabadabacaabaacabadabacabaaaba")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "pnev", "pnevenp")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "pneumonoultramicroscopicsilicovconiois", "pneumonoultramicroscopicsilicovconioisioinocvociliscipocsorcimartluonomuenp")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "yzzzabaacabadabacabaazyzzz", "yzzzabaacabadabacabaazyzzzyzaabacabadabacaabazzzy")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "mmmm", "mmmm")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "apneumonoultramicrpneumonoacabadabaccababapicsiliecovolcanoconiosisoscopicsilimmcovconiosis", "apneumonoultramicrpneumonoacabadabaccababapicsiliecovolcanoconiosisoscopicsilimmcovconiosisoinocvocmmiliscipocsosisoinoconaclovoceiliscipababaccabadabacaonomuenprcimartluonomuenpa")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "baabacabadabaccabaadaaaab", "baabacabadabaccabaadaaaabaaaadaabaccabadabacabaab")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaaaaioabacabaaaabdabaccsis", "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaaaaioabacabaaaabdabaccsisccabadbaaaabacabaoiaaaanoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "baabacabadabaccabaadaaaaab", "baabacabadabaccabaadaaaaabaaaaadaabaccabadabacabaab")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "abaca", "abacaba")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocon", "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "pneumonoultramicroscoasbacabadabaccababapicsilabcimcovolcanocon", "pneumonoultramicroscoasbacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabsaocsorcimartluonomuenp")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "mmpnababamicroscopicsilicovzzabzzolcanoconiosisP", "mmpnababamicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorcimababanpmm")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "baabba", "baabbaab")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosis", "rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "zzabaazabacacbadabacabazz", "zzabaazabacacbadabacabazzabacabadabcacabazaabazz")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb", "apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "pnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosis", "pnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisooconaclovocilisisoaonaclovociliscipocsorcimartluonomuenpscipocsababanp")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "pneumonoultramicroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas", "pneumonoultramicroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorcimartluonomuenp")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "abbaa", "abbaabba")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "zzzzz", "zzzzz")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "baacbacabadabaccabaadaaaab", "baacbacabadabaccabaadaaaabaaaadaabaccabadabacabcaab")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad", "apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonombsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpauenpa")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "IuyepBB", "IuyepBBpeyuI")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "aapneumonoultranmicroscopicasialicovolcanoconiosis", "aapneumonoultranmicroscopicasialicovolcanoconiosisoinoconaclovocilaisacipocsorcimnartluonomuenpaa")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "abaaabacabadabacabazzzazyzzz", "abaaabacabadabacabazzzazyzzzyzazzzabacabadabacabaaaba")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "amma", "amma")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "abacabadabaaccaba", "abacabadabaaccabaccaabadabacaba")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "baabaacabadabcabacbaabbacabab", "baabaacabadabcabacbaabbacababacabbaabcabacbadabacaabaab")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "UBUI", "UBUIUBU")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "zzzabaacabammpnababamicroscopicsilicovzzabzzolcanoconiosisPbdababaadazyzzz", "zzzabaacabammpnababamicroscopicsilicovzzabzzolcanoconiosisPbdababaadazyzzzyzadaababadbPsisoinoconaclozzbazzvociliscipocsorcimababanpmmabacaabazzz")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "zzzabaacabbabdabazabzyzzz", "zzzabaacabbabdabazabzyzzzyzbazabadbabbacaabazzz")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "abacabadabaaccacbaa", "abacabadabaaccacbaabcaccaabadabacaba")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "raddar", "raddar")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecarabaccababapicsilabcimcocanocon", "pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecarabaccababapicsilabcimcocanoconacocmicbaliscipababaccabaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenprdabacabsaocsorcimartluonomuenp")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "abacaa", "abacaacaba")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "pneevolcanoconiosi", "pneevolcanoconiosisoinoconacloveenp")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "pneuababadmonoultramicroscopicsilrababecaricovconiosis", "pneuababadmonoultramicroscopicsilrababecaricovconiosisoinocvociracebabarliscipocsorcimartluonomdababauenp")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "reabaecraarbaad", "reabaecraarbaadaabraarceabaer")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorncimartluonomuenp")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "pneumonoacabadacbaccababapicsiliecovolcanoconiosis", "pneumonoacabadacbaccababapicsiliecovolcanoconiosisoinoconaclovoceiliscipababaccabcadabacaonomuenp")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "pneumonoultramicroscoasbacabadabaccababapibcimcovolcanocon", "pneumonoultramicroscoasbacabadabaccababapibcimcovolcanoconaclovocmicbipababaccabadabacabsaocsorcimartluonomuenp")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilicovolaaacanoconiosis", "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilicovolaaacanoconiosisoinoconacaaalovociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "ddbaabacabadabcabacaab", "ddbaabacabadabcabacaabaacabacbadabacabaabdd")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "aaabababbaracabapneumonoultramicrpneumonoacaebadabaccababapicsiliecovolcanoconiosisoscopicsiblimmcovabaadconiosiscarc", "aaabababbaracabapneumonoultramicrpneumonoacaebadabaccababapicsiliecovolcanoconiosisoscopicsiblimmcovabaadconiosiscarcracsisoinocdaabavocmmilbiscipocsosisoinoconaclovoceiliscipababaccabadabeacaonomuenprcimartluonomuenpabacarabbababaaa")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "pnevoaapneumonoultranmicroscopicasialicovolcanoconiosiscanoconiosi", "pnevoaapneumonoultranmicroscopicasialicovolcanoconiosiscanoconiosisoinoconacsisoinoconaclovocilaisacipocsorcimnartluonomuenpaaovenp")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "baabacabbadabaccabaadaaaab", "baabacabbadabaccabaadaaaabaaaadaabaccabadabbacabaab")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "mmmlicovolcanoconiosiabccaracabbars", "mmmlicovolcanoconiosiabccaracabbarsrabbacaraccbaisoinoconaclovocilmmm")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "baadcbacabadabaccabaadaaaab", "baadcbacabadabaccabaadaaaabaaaadaabaccabadabacabcdaab")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "pnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosi", "pnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenp")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "rrababecrar", "rrababecrarcebabarr")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "abacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisba", "abacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbabsisoinoconaclovociliscipocsorcimnartluonomuenpaaaccabaadabacaba")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "mmpcnababamicroscopicsilicovzzabzzolcanoconiosisP", "mmpcnababamicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorcimababancpmm")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "RgxE", "RgxExgR")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "abaadracababecadrd", "abaadracababecadrdacebabacardaaba")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "abacacbadabacabcababaad", "abacacbadabacabcababaadaababacbacabadabcacaba")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcanocon", "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "abd", "abdba")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdar", "rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdaradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenpr")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadaaabacabaconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadaaabacabaconiosisoinocabacabaaadabacabaaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "bababacabca", "bababacabcacbacababab")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadbbabadaaabacabaconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadbbabadaaabacabaconiosisoinocabacabaaadababbdabacabaaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovoolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovoolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaaloovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "pneumonoultramicnroscoabacababadovolcanoconiosis", "pneumonoultramicnroscoabacababadovolcanoconiosisoinoconaclovodababacabaocsorncimartluonomuenp")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "pppneumonoacabadabaccababapicsilicovolcanocoiniosisneumonoacabadabaccababapicsilicovolcanoconiosis", "pppneumonoacabadabaccababapicsilicovolcanocoiniosisneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuensisoinioconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "rrmmmlicovolcanoconiosiabcaracabbarsababecrar", "rrmmmlicovolcanoconiosiabcaracabbarsababecrarcebabasrabbacaracbaisoinoconaclovocilmmmrr")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "aapneunmonoultramisclibaaddd", "aapneunmonoultramisclibaadddaabilcsimartluonomnuenpaa")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "aad", "aadaa")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "abacabadabacaa", "abacabadabacaacabadabacaba")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "pneumonoultramicroscoabioaacabadabaccababapicsilicovolcanoconmiosis", "pneumonoultramicroscoabioaacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaaoibaocsorcimartluonomuenp")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabca", "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "rpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecar", "rpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabsacabaocsorcimartluonomuenpr")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "abacabadabaaccrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "abacabadabaaccrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenprccaabadabacaba")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "pnn", "pnnp")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "canoconiosisnoconoiommmmsisb", "canoconiosisnoconoiommmmsisbsismmmmoionoconsisoinoconac")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecaracecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "bbarbabecarc", "bbarbabecarcracebabrabb")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "apneumonoultramicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb", "apneumonoultramicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabcracebabacarabbcimartluonomuenpa")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "raacababecar", "raacababecaracebabacaar")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "pneumonoultramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosis", "pneumonoultramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcaimartluonomuenp")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "abacabaaaabdazzabaazyzzzbacc", "abacabaaaabdazzabaazyzzzbaccabzzzyzaabazzadbaaaabacaba")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "UBIzzbabaazyzzz", "UBIzzbabaazyzzzyzaababzzIBU")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "pneumonoacabadabaccababapicsiliecovolcanoconiosais", "pneumonoacabadabaccababapicsiliecovolcanoconiosaisiasoinoconaclovoceiliscipababaccabadabacaonomuenp")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "zzabaazabacacbaadabacabazz", "zzabaazabacacbaadabacabazzabacabadaabcacabazaabazz")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnpneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoconiosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnpneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoconiosisbsisoinocosisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenpnsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "pneuababadmonoultramicrosis", "pneuababadmonoultramicrosisorcimartluonomdababauenp")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "mmpnababamiicroscopicsilicovzzabaazyzzzolcanoconiosisP", "mmpnababamiicroscopicsilicovzzabaazyzzzolcanoconiosisPsisoinoconaclozzzyzaabazzvociliscipocsorciimababanpmm")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "abacabadabcaccaba", "abacabadabcaccabaccacbadabacaba")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimcovolcanoconn", "pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimcovolcanoconnoconaclovocmicbaliscipababaccabadabzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzartluonomuenp")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "baabacabadabcabaccabaadaaabpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis", "baabacabadabcabaccabaadaaabpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpbaaadaabaccabacbadabacabaab")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosisz", "zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazz")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "rdracabbabecarar", "rdracabbabecararacebabbacardr")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "rpneumoncoultramicroscoabacabadabaccababapicsilabciacovolcanoconiosisacecar", "rpneumoncoultramicroscoabacabadabaccababapicsilabciacovolcanoconiosisacecaracecasisoinoconaclovocaicbaliscipababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "apneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacaba", "apneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenpa")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaczcababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabaddpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaczcababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabaddpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabadabacaonomuenponomuenpnoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpddabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaczcabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "ddbaabacabadabcabacaaab", "ddbaabacabadabcabacaaabaaacabacbadabacabaabdd")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "aceacar", "aceacaracaeca")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "abacabadabacaaabacabadaaabacaba", "abacabadabacaaabacabadaaabacabaaadabacabaaacabadabacaba")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "zzzaraddarabazabzyzzz", "zzzaraddarabazabzyzzzyzbazabaraddarazzz")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "abbacacbadabacabcababaad", "abbacacbadabacabcababaadaababacbacabadabcacabba")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniabaacabadabacabaosisb", "apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniabaacabadabacabaosisbsisoabacabadabacaabainnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "abacabadaaabaaaaaabzzabaazyzzzabcaba", "abacabadaaabaaaaaabzzabaazyzzzabcabacbazzzyzaabazzbaaaaaabaaadabacaba")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "pneumonoultramicroscoabacabadabaccababapicsilabcimcabdovolcanoconiosis", "pneumonoultramicroscoabacabadabaccababapicsilabcimcabdovolcanoconiosisoinoconaclovodbacmicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecarcanoconiosis", "mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecarcanoconiosisoinoconacracecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprlovocilmmm")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "pnnn", "pnnnp")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoco", "pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenp")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "pneumonoultrpneumonoultramiroscommpnababamracabaacabadabacabaecaricpnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamracabaacabadabacabaecaricpnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicovolcaanoconaaclovocipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorsisooconaclovocilisisoaonaclovociliscipocsorcimartluonomuenpscipocsababanpciraceabacabadabacaabacarmababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcas", "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasacbaissiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "abaabbadd", "abaabbaddabbaaba")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd", "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "apneunmonoultramismclibaad", "apneunmonoultramismclibaadaabilcmsimartluonomnuenpa")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "baabacabbaad", "baabacabbaadaabbacabaab")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "IuyepB", "IuyepBpeyuI")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "bbabaabcad", "bbabaabcadacbaababb")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "mmmmm", "mmmmm")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "pneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcas", "pneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenp")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "pneumonaaaaoacabadabaccababapicsilicobvolcis", "pneumonaaaaoacabadabaccababapicsilicobvolcisiclovbociliscipababaccabadabacaoaaaanomuenp")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "mmpnababamicroscsilicovolcanoconiosisP", "mmpnababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababanpmm")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "aaaabab", "aaaababaaaa")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "Pdbabzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiaaaabababcad", "PdbabzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiaaaabababcadacbababaaaaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzbabdP")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "pneumonoultramicroscoabracabbabecarioacabadabaccaabacacbadabacaababoabapipneumonoultramicroscopicsilicovconiosiscsilicovolcansoco", "pneumonoultramicroscoabracabbabecarioacabadabaccaabacacbadabacaababoabapipneumonoultramicroscopicsilicovconiosiscsilicovolcansocosnaclovociliscsisoinocvociliscipocsorcimartluonomuenpipabaobabaacabadabcacabaaccabadabacaoiracebabbacarbaocsorcimartluonomuenp")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "apneumonoultramicroscoabioacabadabaccababapicsiosisb", "apneumonoultramicroscoabioacabadabaccababapicsiosisbsisoiscipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "mmmlicovolcanocpneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocononpnevolcanoconiosiiosiabcaracabbars", "mmmlicovolcanocpneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocononpnevolcanoconiosiiosiabcaracabbarsrabbacaracbaisoiisoinoconaclovenpnonoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenpconaclovocilmmm")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "mmpcnababamiicroscopicsilicovzzabzzolcanoconiosisP", "mmpcnababamiicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorciimababancpmm")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "baabaacababacacbadabacabcababaadadabcabacbaabbacabab", "baabaacababacacbadabacabcababaadadabcabacbaabbacababacabbaabcabacbadadaababacbacabadabcacababacaabaab")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "zzzabzzz", "zzzabzzzbazzz")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoulbtramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdar", "rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoulbtramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdaradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartbluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenpr")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "abbacacbadabacabpnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosicababbbabaabcadaad", "abbacacbadabacabpnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosicababbbabaabcadaadacbaababbbabacisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenpbacabadabcacabba")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmiosis", "pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmiosisoimnoconaclovocibliscipababaccabadabacaaoibaocsorcimartluonomuenp")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "zzzabaacabbabdabazabzzzz", "zzzabaacabbabdabazabzzzzbazabadbabbacaabazzz")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "pppneumonoacabadabaccababapicsilicovolcanoconiosisneccababapicsilicovolcanoconiosis", "pppneumonoacabadabaccababapicsilicovolcanoconiosisneccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccensisoinoconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "apneumonoultramicroscoabioacabadabaccababapimcsilicovolcapnababamicroscopicsilicovolcanocbabadoniosisnoconiosisb", "apneumonoultramicroscoabioacabadabaccababapimcsilicovolcapnababamicroscopicsilicovolcanocbabadoniosisnoconiosisbsisoinoconsisoinodababconaclovociliscipocsorcimababanpaclovociliscmipababaccabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbar", "racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbarabbsisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpracar")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "yzzzabaacabadabacaybaazyzzz", "yzzzabaacabadabacaybaazyzzzyzaabyacabadabacaabazzzy")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "aaaaabzzaabaazyzzzaab", "aaaaabzzaabaazyzzzaabaazzzyzaabaazzbaaaaa")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "pneumonoultramicrosoconmiosis", "pneumonoultramicrosoconmiosisoimnocosorcimartluonomuenp")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioaacabadabaccababapicsilibad", "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioaacabadabaccababapicsilibadabiliscipababaccabadabacaaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "pneumonoultramicrapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadoscopicsilicovolcanoconiosi", "pneumonoultramicrapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadoscopicsilicovolcanoconiosisoinoconaclovociliscipocsodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenparcimartluonomuenp")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "pneumonoultramicrosconiosis", "pneumonoultramicrosconiosisoinocsorcimartluonomuenp")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "abammpnaaaaababamicroscsilicovolcanoconiosisP", "abammpnaaaaababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababaaaaanpmmaba")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "mpp", "mppm")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "aabaad", "aabaadaabaa")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "pneumonoultraddarosi", "pneumonoultraddarosisoraddartluonomuenp")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "pneumonoultramicrosilabcimcovolcanoconaaaaioabacabaaaabdabaccsis", "pneumonoultramicrosilabcimcovolcanoconaaaaioabacabaaaabdabaccsisccabadbaaaabacabaoiaaaanoconaclovocmicbalisorcimartluonomuenp")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoulpneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosistramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad", "apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoulpneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosistramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpluonombsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpauenpa")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimacovolcanoconn", "pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimacovolcanoconnoconaclovocamicbaliscipababaccabadabzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzartluonomuenp")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "aaazzzabzaacabbabdabazabzyzzza", "aaazzzabzaacabbabdabazabzyzzzazzzyzbazabadbabbacaazbazzzaaa")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "abpneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconabbadd", "abpneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconabbaddabbanoconaaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenpba")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "pnababapneumonoultramiroscopicsilicovolcanoaosisosis", "pnababapneumonoultramiroscopicsilicovolcanoaosisosisoaonaclovociliscipocsorimartluonomuenpababanp")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "pnzzzabaacabadabacabammmlicovolcanoconiosiabcasoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "pnzzzabaacabadabacabammmlicovolcanoconiosiabcasoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomueosacbaisoinoconaclovocilmmmabacabadabacaabazzznp")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisaceccar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisaceccaraccecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanocs", "pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanocsconaclovociliscipababaccabadabpacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "raaacababecar", "raaacababecaracebabacaaar")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc", "babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbab")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "raacaebabecar", "raacaebabecaracebabeacaar")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "abacabadaabacaba", "abacabadaabacabaadabacaba")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "mmmlirababecrarcovolcainoconiosiabcaracabbars", "mmmlirababecrarcovolcainoconiosiabcaracabbarsrabbacaracbaisoinoconiaclovocrarcebabarilmmm")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "pneumonoupneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisltramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosis", "pneumonoupneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisltramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcaimartlsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenpuonomuenp")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "gPHBVvlHnc", "gPHBVvlHncnHlvVBHPg")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "rababaecrmmmmmaar", "rababaecrmmmmmaaraammmmmrceababar")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "ammmlicovolcanoconiosiabcaracabbarscca", "ammmlicovolcanoconiosiabcaracabbarsccaccsrabbacaracbaisoinoconaclovocilmmma")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "bbaracababebaabacabcaca", "bbaracababebaabacabcacacbacabaabebabacarabb")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "pneumonoacabadabaccababapicsiliscovolcis", "pneumonoacabadabaccababapicsiliscovolcisiclovocsiliscipababaccabadabacaonomuenp")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "pabca", "pabcacbap")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosis", "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisoinoconociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconioabacabadaaabacabasis", "pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconioabacabadaaabacabasisabacabaaadabacabaoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "pneumonoultramicroscoabioacabadabaccababapicsilcanoconmiosis", "pneumonoultramicroscoabioacabadabaccababapicsilcanoconmiosisoimnoconacliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "abzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszd", "abzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszdzsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzba")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "rpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecar", "rpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecaracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "pnevamma", "pnevammavenp")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "zzzabaacabadabaccabammmlicovolcanoconiosiabcas", "zzzabaacabadabaccabammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabaccabadabacaabazzz")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "mmmlicovoloconiosis", "mmmlicovoloconiosisoinocolovocilmmm")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "pneumonoultramicroscoabacabadabaccabbapicsilicovolcanoconiosis", "pneumonoultramicroscoabacabadabaccabbapicsilicovolcanoconiosisoinoconaclovociliscipabbaccabadabacabaocsorcimartluonomuenp")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "rpneumonouddbaabacabadabcabacaaabltramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "rpneumonouddbaabacabadabcabacaaabltramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartlbaaacabacbadabacabaabdduonomuenpr")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "zzzazyzzzz", "zzzazyzzzzyzazzz")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "zzzabaacabadaapneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadbacabaazyzzz", "zzzabaacabadaapneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadbacabaazyzzzyzaabacabdabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpaadabacaabazzz")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "abadabacaba", "abadabacabadaba")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "VNPgo", "VNPgogPNV")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas", "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "abacacbadabd", "abacacbadabdbadabcacaba")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdabpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbar", "racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdabpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbarabbsisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbadsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaababaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpracar")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "bunqzNWMJ", "bunqzNWMJMWNzqnub")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "pneumonoultramirbabbbcbadabaccababapicsilicoivolcanoconiosiabcas", "pneumonoultramirbabbbcbadabaccababapicsilicoivolcanoconiosiabcasacbaisoinoconacloviociliscipababaccabadabcbbbabrimartluonomuenp")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacebaadcbacabadabaccabaadaaaabcarcanoconiosis", "mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacebaadcbacabadabaccabaadaaaabcarcanoconiosisoinoconacracbaaaadaabaccabadabacabcdaabecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprlovocilmmm")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "poniosis", "poniosisoinop")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "aazzzazyzzzzad", "aazzzazyzzzzadazzzzyzazzzaa")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultrneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanocsisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosis", "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultrneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanocsisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenrtluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "pmpp", "pmppmp")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "abacabacaba", "abacabacaba")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiorarsiabcas", "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiorarsiabcasacbaisraroinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "aaba", "aabaa")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "babbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc", "babbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimsartluonomuenprbbbab")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "abbcabpneumonoultramicroscoabiacabadabaccababapicsilicpneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasovolcanoconiosiscad", "abbcabpneumonoultramicroscoabiacabadabaccababapicsilicpneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasovolcanoconiosiscadacsisoinoconaclovosacbaisoinoconaclovociliscipababaccabadabracebabacaracaibaocsorcimartluonomuenpciliscipababaccabadabacaibaocsorcimartluonomuenpbacbba")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "pneumonoultramabacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbaicroscopicsilicovolcanoconiosis", "pneumonoultramabacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbaicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorciabsisoinoconaclovociliscipocsorcimnartluonomuenpaaaccabaadabacabamartluonomuenp")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanoconaaclovocmicbaliscipababasccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvolcanoconmiosisdar", "rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvolcanoconmiosisdaradsisoimnoconaclovclovociliscizzzyzaabacabadabacaocsorcimartluonomuenpr")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "apnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaad", "apnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomueraacebabacarnpa")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "pneumonoultramiroscopipneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscsilicovolcanoaosis", "pneumonoultramiroscopipneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscsilicovolcanoaosisoaonaclovociliscsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpipocsorimartluonomuenp")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "bunqzNWMJJ", "bunqzNWMJJMWNzqnub")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "racabar", "racabarabacar")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "ppneuzzzabzzzcababapicsilicovolcanoconiosis", "ppneuzzzabzzzcababapicsilicovolcanoconiosisoinoconaclovociliscipababaczzzbazzzuenpp")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "abbacacbadabacabpnevoaapneumonoultranmicroscopicasialivcovolcanoconioosiscanoconiosicababbbabaabcadaad", "abbacacbadabacabpnevoaapneumonoultranmicroscopicasialivcovolcanoconioosiscanoconiosicababbbabaabcadaadacbaababbbabacisoinoconacsisooinoconaclovocvilaisacipocsorcimnartluonomuenpaaovenpbacabadabcacabba")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconabacaiosiscsailicovolcanoconiosis", "pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconabacaiosiscsailicovolcanoconiosisoinoconaclovociliascsisoiacabanocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "pvamma", "pvammavp")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "pnnmmmlirababecrarcovolcanoconiosiabcaracabbars", "pnnmmmlirababecrarcovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocrarcebabarilmmmnnp")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "IpBB", "IpBBpI")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilciconoconiosis", "pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilciconoconiosisoinoconocicliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasolcanoconmiosisdar", "rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasolcanoconmiosisdaradsisoimnoconaclosacbaissiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzvclovociliscizzzyzaabacabadabacaocsorcimartluonomuenpr")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "pneumonoacaobadabaccabzzabaappneumonoacabadabaccababapicsilicovolcanoconiosiszabacacbadabacabayzpneumonoultramicroscoaabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis", "pneumonoacaobadabaccabzzabaappneumonoacabadabaccababapicsilicovolcanoconiosiszabacacbadabacabayzpneumonoultramicroscoaabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaaocsorcimartluonomuenpzyabacabadabcacabazsisoinoconaclovociliscipababaccabadabacaonomuenppaabazzbaccabadaboacaonomuenp")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "zzzzabaacabadbdababaadazyzzzapneumonoultramicroscopicsilicovconiosis", "zzzzabaacabadbdababaadazyzzzapneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenpazzzyzadaababadbdabacaabazzzz")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "pneumonoacadbadabaccababapicsiliscovolcis", "pneumonoacadbadabaccababapicsiliscovolcisiclovocsiliscipababaccabadabdacaonomuenp")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramiczyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramiczyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabadabacaonomuenponomuenpnoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "apneumonoultrapnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosimicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb", "apneumonoultrapnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosimicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabcracebabacarabbcimisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenpartluonomuenpa")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "zbgPHBVvlHnczNWMJzzabaacabbabdabazabzyzz", "zbgPHBVvlHnczNWMJzzabaacabbabdabazabzyzzyzbazabadbabbacaabazzJMWNzcnHlvVBHPgbz")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "RgxEE", "RgxEExgR")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "raaacababecammmlicovolcanoconiosiabcaracabbarsr", "raaacababecammmlicovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocilmmmacebabacaaar")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "babbcaa", "babbcaacbbab")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "apneumonoultramicroscoabioaocabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisb", "apneumonoultramicroscoabioaocabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacoaoibaocsorcimartluonomuenpa")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "abacabaabacabbadabaccabaadaaaab", "abacabaabacabbadabaccabaadaaaabaaaadaabaccabadabbacabaabacaba")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "pneumonoultramicroscbabbcoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "pneumonoultramicroscbabbcoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocbbabcsorcimartluonomuenp")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "zzzabaacabadabacabammmlicovolcanoconiosiabcacs", "zzzabaacabadabacabammmlicovolcanoconiosiabcacscacbaisoinoconaclovocilmmmabacabadabacaabazzz")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosiccababapiabacabadabacabacsilibaad", "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosiccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "pnrrababecrarlcanoconiosi", "pnrrababecrarlcanoconiosisoinoconaclrarcebabarrnp")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "racabbpneumonoultramicroscopicsilicovolcnanoconiosisabecar", "racabbpneumonoultramicroscopicsilicovolcnanoconiosisabecaracebasisoinoconanclovociliscipocsorcimartluonomuenpbbacar")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "am", "ama")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabaammadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd", "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabaammadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadammaabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "pnababascopicsapneumonoultramicroscoabioacabadabaccababapicsiosisbilicovolcanoconiosis", "pnababascopicsapneumonoultramicroscoabioacabadabaccababapicsiosisbilicovolcanoconiosisoinoconaclovocilibsisoiscipababaccabadabacaoibaocsorcimartluonomuenpascipocsababanp")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "azzaazypneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosiszzz", "azzaazypneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosiszzzsisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenpyzaazza")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosnisaceccar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosnisaceccaraccecasinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd", "abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "apneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacaba", "apneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpamuenpa")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "abacabadaaabacab", "abacabadaaabacabaaadabacaba")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "baabaacabadabpabcacabaccabab", "baabaacabadabpabcacabaccababaccabacacbapbadabacaabaab")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "baabacabadabaccabzzzabzzaadaaaaab", "baabacabadabaccabzzzabzzaadaaaaabaaaaadaazzbazzzbaccabadabacabaab")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "baacbcacabammmlicovolcanoconiosisdabaccabaadaaaab", "baacbcacabammmlicovolcanoconiosisdabaccabaadaaaabaaaadaabaccabadsisoinoconaclovocilmmmabacacbcaab")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "pabacabaaaabdazzabaazyzzzbaccnevammapneumonoultramicroscopicpneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon", "pabacabaaaabdazzabaazyzzzbaccnevammapneumonoultramicroscopicpneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenpcipocsorcimartluonomuenpammavenccabzzzyzaabazzadbaaaabacabap")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicrosbccoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc", "babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicrosbccoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaoccbsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbab")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisbbarbabrc", "pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisbbarbabrcrbabrabbsisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenp")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "aabcpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosis", "aabcpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpcbaa")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabacbababacaapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbbcacababapicsilibad", "apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabacbababacaapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbbcacababapicsilibadabiliscipababacacbbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpaacabababcabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "azzabaaazyzzz", "azzabaaazyzzzyzaaabazza")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclolvocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmliolcanoconiosiabca", "zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmliolcanoconiosiabcacbaisoinoconacloilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "pabaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapbicsilabcicovolcanoconiosisdnnn", "pabaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapbicsilabcicovolcanoconiosisdnnndsisoinoconaclovocicbaliscibpababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaabap")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "pneumonoacabadabaccababapicsiliecovolzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszcanoconiosis", "pneumonoacabadabaccababapicsiliecovolzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszcanoconiosisoinoconaczsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzlovoceiliscipababaccabadabacaonomuenp")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "pmppp", "pmpppmp")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "UBBBI", "UBBBIBBBU")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "raracUBUIecarcabaacabadabacabaecar", "raracUBUIecarcabaacabadabacabaecaraceabacabadabacaabacraceIUBUcarar")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "cpbabbc", "cpbabbcbbabpc")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "rnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "rnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpnr")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "pbpneumonoacabadabaccababapicsilicovolcanoconiosis", "pbpneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenpbp")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbaddabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas", "pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbaddabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabaddabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "aUBIzzbabaazyzzzbacacbadabacabcababaad", "aUBIzzbabaazyzzzbacacbadabacabcababaadaababacbacabadabcacabzzzyzaababzzIBUa")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "aapneumonoultranmicpneumonoultramicroscopicsilicovolcanoconiosiroscopconiosis", "aapneumonoultranmicpneumonoultramicroscopicsilicovolcanoconiosiroscopconiosisoinocpocsorisoinoconaclovociliscipocsorcimartluonomuenpcimnartluonomuenpaa")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "pneumonoultrpneumonoultramiroscommpnababamicbbaracababecarcroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanocon", "pneumonoultrpneumonoultramiroscommpnababamicbbaracababecarcroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanoconaaclovocmicbaliscipababasccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcracebabacarabbcimababanpmmocsorimartluonomuenprtluonomuenp")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "racababecaazzabaazabacacbadabacabazz", "racababecaazzabaazabacacbadabacabazzabacabadabcacabazaabazzaacebabacar")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "pneumonoultramicaroscoabioacabadabaccababapicsilicovolcanoconiosis", "pneumonoultramicaroscoabioacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaoibaocsoracimartluonomuenp")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "apneumonoultramicroscoabioacabadbabbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcabaccababapicsilicovolcanoconniabaacabadabacabaosisb", "apneumonoultramicroscoabioacabadbabbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcabaccababapicsilicovolcanoconniabaacabadabacabaosisbsisoabacabadabacaabainnoconaclovociliscipababaccabacradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbabdabacaoibaocsorcimartluonomuenpa")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "aapneumonoultranmicroscopicasiailicovolcanoconiosis", "aapneumonoultranmicroscopicasiailicovolcanoconiosisoinoconaclovociliaisacipocsorcimnartluonomuenpaa")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "pneumonoultramicroscopicsicnanoconiosis", "pneumonoultramicroscopicsicnanoconiosisoinoconanciscipocsorcimartluonomuenp")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsaapneumonoultranmicroscopicasiailicovolcanoconiosisilicovolcanoconiosisnoconiosisb", "apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsaapneumonoultranmicroscopicasiailicovolcanoconiosisilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovocilisisoinoconaclovociliaisacipocsorcimnartluonomuenpaascipocsorcimababanpaclovociliscipababaccaaaaaabadabacaoibaocsorcimartluonomuenpa")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "reabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcad", "reabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzabraaarceabaer")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "pzzabaazabacacbadabacabayzbabadpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisznnn", "pzzabaazabacacbadabacabayzbabadpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisznnnzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpdababzyabacabadabcacabazaabazzp")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "pnababamicroscopicsilaaazzzabzaacabbabdabazabzyzzzanoconiosis", "pnababamicroscopicsilaaazzzabzaacabbabdabazabzyzzzanoconiosisoinoconazzzyzbazabadbabbacaazbazzzaaaliscipocsorcimababanp")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "reabaecraarbaaad", "reabaecraarbaaadaaabraarceabaer")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsiliaapneumonoultranmicroscopicasiailicovolcanoconiosiscovconiosiscsilicovolcanoconiosisabecar", "aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsiliaapneumonoultranmicroscopicasiailicovolcanoconiosiscovconiosiscsilicovolcanoconiosisabecaracebasisoinoconaclovociliscsisoinocvocsisoinoconaclovociliaisacipocsorcimnartluonomuenpaailiscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenpbbacara")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "pneumonoultnramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis", "pneumonoultnramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimarntluonomuenp")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicRgxEovolcanoconiosisicovolcanoconmiosis", "pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicRgxEovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovoExgRcicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "zzzzazbzz", "zzzzazbzzbzazzzz")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "aaabababbaracababecarcrnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar", "aaabababbaracababecarcrnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpnrcracebabacarabbababaaa")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "apneumonoultramicroscobioacabadabaccababapicsilicovolcapnabaobamicroscopicsilicovolcanoconiosisnoconiosisb", "apneumonoultramicroscobioacabadabaccababapicsilicovolcapnabaobamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimaboabanpaclovociliscipababaccabadabacaoibocsorcimartluonomuenpa")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "RgxErpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecar", "RgxErpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabsacabaocsorcimartluonomuenprExgR")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "pneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartraccecasisoinsoconaclovocicbaliscipababaccasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenpbadabacabaocsorcimartluonomuenprluonomuenp")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "mmpinababamicroscsilicovolcanocooniosisP", "mmpinababamicroscsilicovolcanocooniosisPsisoinooconaclovociliscsorcimababanipmm")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "opneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis", "opneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorncimartluonomuenpo")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "abacaba", "abacaba")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabbbabaabcadaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabbbabaabcadaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclolvocicbaliscipababaccadacbaababbbasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "pnababascopicsapneumonoultramicroscoabioacabnadabaccababapicsiosisbilicovolcanoconiosis", "pnababascopicsapneumonoultramicroscoabioacabnadabaccababapicsiosisbilicovolcanoconiosisoinoconaclovocilibsisoiscipababaccabadanbacaoibaocsorcimartluonomuenpascipocsababanp")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "babarbabecarc", "babarbabecarcracebabrabab")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccaababapicsilabcicovolcanoconiosis", "pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccaababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaaccabasisoinoconbaaadaabaccabadabacabaabacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovbolcanoconiosis", "pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovbolcanoconiosisoinoconaclobvodababcicbaliscipababaccabadabacabaocsorncimartluonomuenp")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "rpneumonoultramicroscoabacabadabaccababapicsilabcicovcolcanocosniosisacecar", "rpneumonoultramicroscoabacabadabaccababapicsilabcicovcolcanocosniosisacecaracecasisoinsoconaclocvocicbaliscipababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "rrpneumonoultramicroscoabacabadabaccababapicsilabcicovoabacabadaaabacabalcanobabbcconiosisacecaracabIuyepBBabecaar", "rrpneumonoultramicroscoabacabadabaccababapicsilabcicovoabacabadaaabacabalcanobabbcconiosisacecaracabIuyepBBabecaaraacebaBBpeyuIbacaracecasisoinoccbbabonaclabacabaaadabacabaovocicbaliscipababaccabadabacabaocsorcimartluonomuenprr")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "pneumonoultramicroscoabacabadpneumocpnabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis", "pneumonoultramicroscoabacabadpneumocpnabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabanpcomuenpdabacabaocsorcimartluonomuenp")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "abaacabcadabacaba", "abaacabcadabacabadacbacaaba")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "zzzabaacabammpnababamicrobaabacabadabaccabaadaaabcovzzabzzolcanoconiosisPbdababaadazyzzz", "zzzabaacabammpnababamicrobaabacabadabaccabaadaaabcovzzabzzolcanoconiosisPbdababaadazyzzzyzadaababadbPsisoinoconaclozzbazzvocbaaadaabaccabadabacabaaborcimababanpmmabacaabazzz")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "abammpreabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadnaaaaababamicroscsilicovolcanoconiosisP", "abammpreabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadnaaaaababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababaaaaandacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzabraaarceabaerpmmaba")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "panebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosis", "panebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomubaaadaabaccabadabacabaabenap")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "pneumonoacabadabaccababapicsiliscaadovolcis", "pneumonoacabadabaccababapicsiliscaadovolcisiclovodaacsiliscipababaccabadabacaonomuenp")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "baabaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacabab", "baabaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacababacabbazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabcabacbadabacaabaab")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "pnevolcanocoabcaniobabbceabcadsi", "pnevolcanocoabcaniobabbceabcadsisdacbaecbbaboinacbaoconaclovenp")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "reabaecraaarbaad", "reabaecraaarbaadaabraaarceabaer")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "pnzzzabaacapneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadapneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabaabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscanoconiosis", "pnzzzabaacapneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadapneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabaabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscanoconiosisoinoconacsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabaabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpamuenpadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartraccecasisoinsoconaclovocicbaliscipababaccasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenpbadabacabaocsorcimartluonomuenprluonomuenpacaabazzznp")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "ddbaayzzzabaacabadabacabaazyzzzbacabadabcabacaaab", "ddbaayzzzabaacabadabacabaazyzzzbacabadabcabacaaabaaacabacbadabacabzzzyzaabacabadabacaabazzzyaabdd")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiospiccababapiabacabadabacabacsilibaad", "apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiospiccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccipsoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "rpneumonoultramicroscoabacabadabaccababappicsilabcicovcolcanocosniosisacecar", "rpneumonoultramicroscoabacabadabaccababappicsilabcicovcolcanocosniosisacecaracecasisoinsoconaclocvocicbaliscippababaccabadabacabaocsorcimartluonomuenpr")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "pneumonnoacabadabaccabapicsiliscaadovolcis", "pneumonnoacabadabaccabapicsiliscaadovolcisiclovodaacsiliscipabaccabadabacaonnomuenp")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "mmmlicovolrpneumonoultramicroscoabacabadabaccabocosniosisacecarcanoconiosis", "mmmlicovolrpneumonoultramicroscoabacabadabaccabocosniosisacecarcanoconiosisoinoconacracecasisoinsocobaccabadabacabaocsorcimartluonomuenprlovocilmmm")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "zzzabaacabbabdabazabzzz", "zzzabaacabbabdabazabzzzbazabadbabbacaabazzz")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "rpneumoncoultramicroscoabacabadabaccababappicsbaabaacabadabcaabaccababilabcicovolcanoconiosisacecar", "rpneumoncoultramicroscoabacabadabaccababappicsbaabaacabadabcaabaccababilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbalibabaccabaacbadabacaabaabscippababaccabadabacabaocsorcimartluocnomuenpr")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "baasbaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacabab", "baasbaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacababacabbazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabcabacbadabacaabsaab")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "opneumonoultramicnrobabbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcsilabcicbabadovolcanoconiosis", "opneumonoultramicnrobabbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimsartluonomuenprbbbaborncimartluonomuenpo")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabapneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisaccababapicsilabcimcocanocon", "pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabapneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisaccababapicsilabcimcocanoconacocmicbaliscipababaccasisoinoconociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpabacabaocsorcimartluocnomuenprdabacabsaocsorcimartluonomuenp")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "zzzabzaacababdabazyzzz", "zzzabzaacababdabazyzzzyzabadbabacaazbazzz")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "ddbaabacabadabcabacabab", "ddbaabacabadabcabacababacabacbadabacabaabdd")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "abadaapnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadbaababaabacabadabcabacaabcabadabacaacaba", "abadaapnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadbaababaabacabadabcabacaabcabadabacaacabadabacbaacabacbadabacabaababaabdaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomueraacebabacarnpaadaba")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "zzyzazyzzz", "zzyzazyzzzyzazyzz")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "pneumonoultramicroscopneumonoultramicrooscopicsicnanoconiosisabacabadabaccababapicsilabcimcovolcanocon", "pneumonoultramicroscopneumonoultramicrooscopicsicnanoconiosisabacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabasisoinoconanciscipocsoorcimartluonomuenpocsorcimartluonomuenp")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "baabacabadabacbcab", "baabacabadabacbcabadabacabaab")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "pneumonoultramsiroscopicsilicovolcanoaosis", "pneumonoultramsiroscopicsilicovolcanoaosisoaonaclovociliscipocsorismartluonomuenp")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "rraraapneumonoultranmicroscopicasiailicovolcanoconiosis", "rraraapneumonoultranmicroscopicasiailicovolcanoconiosisoinoconaclovociliaisacipocsorcimnartluonomuenpaararr")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "pneuababapdmonoultramicrosis", "pneuababapdmonoultramicrosisorcimartluonomdpababauenp")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmcanoconiosisnoconoiommmmsisbiosis", "pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmcanoconiosisnoconoiommmmsisbiosisoibsismmmmoionoconsisoinoconacmnoconaclovocibliscipababaccabadabacaaoibaocsorcimartluonomuenp")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "yyyy", "yyyy")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "ababbaba", "ababbaba")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "xyyyx", "xyyyx")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "A man, a plan, a canal, Panama!", "A man, a plan, a canal, Panama!amanaP ,lanac a ,nalp a ,nam A")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "aaaaaaaabac", "aaaaaaaabacabaaaaaaaa")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "abcdedcba", "abcdedcba")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "l4v4l4c4", "l4v4l4c4l4v4l")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "abacabadabacba", "abacabadabacbabcabadabacaba")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "zzzzazyzzz", "zzzzazyzzzyzazzzz")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "abacabadabacbaa", "abacabadabacbaabcabadabacaba")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "abababadabacabadabacba", "abababadabacabadabacbabcabadabacabadabababa")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "abacabadabacab", "abacabadabacaba")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "abacabadabacabaabc", "abacabadabacabaabcbaabacabadabacaba")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "abaabacabadabacabaaaaaaa", "abaabacabadabacabaaaaaaabacabadabacabaaba")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "ababaabacabadabacabaaaaaaaacabadabacaba", "ababaabacabadabacabaaaaaaaacabadabacabadabacaaaaaaaabacabadabacabaababa")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "zzzzazyz", "zzzzazyzazzzz")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "abacabadaaaaaabacba", "abacabadaaaaaabacbabcabaaaaaadabacaba")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "abacabadabacabacabadabacabaabcaba", "abacabadabacabacabadabacabaabcabacbaabacabadabacabacabadabacaba")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "bab", "bab")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "pnebabumonoultramicroscopicsilicovolcanoconiosis", "pnebabumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomubabenp")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "pneumonoultramicrosracecarcopicsilicovolcanoconiosis", "pneumonoultramicrosracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarsorcimartluonomuenp")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "abacaabadabacabaabc", "abacaabadabacabaabcbaabacabadabaacaba")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "babaabcd", "babaabcdcbaabab")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "racecaabacabadaaaaaabacbar", "racecaabacabadaaaaaabacbarabcabaaaaaadabacabaacecar")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "bbab", "bbabb")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "abacabzzzzazyzzbabadadaabacabaabc", "abacabzzzzazyzzbabadadaabacabaabcbaabacabaadadababzzyzazzzzbacaba")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "abacabadabacaabadabacabaabcaba", "abacabadabacaabadabacabaabcabacbaabacabadabaacabadabacaba")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "babb", "babbab")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "zzzazyabcz", "zzzazyabczcbayzazzz")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "abacaabadabacabaabac", "abacaabadabacabaabacabadabaacaba")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "bazzzzazyzzzbaaabcd", "bazzzzazyzzzbaaabcdcbaaabzzzyzazzzzab")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "abaaabacabadaacabaaaaaaa", "abaaabacabadaacabaaaaaaabacaadabacabaaaba")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "abababadabacabadabacbabacabadabacbaa", "abababadabacabadabacbabacabadabacbaabcabadabacababcabadabacabadabababa")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "zzzzazyzzzazyzzzz", "zzzzazyzzzazyzzzzyzazzzyzazzzz")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "abacabadabacbaabacabadabacabaa", "abacabadabacbaabacabadabacabaabcabadabacaba")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "abababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabc", "abababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababa")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "pneumonoultramicroscopicsilicovolcanocovniosis", "pneumonoultramicroscopicsilicovolcanocovniosisoinvoconaclovociliscipocsorcimartluonomuenp")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "bb", "bb")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "abbab", "abbabba")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "aaaaabb", "aaaaabbaaaaa")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "ababazzzazyzzzabadabacba", "ababazzzazyzzzabadabacbabcabadabazzzyzazzzababa")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "raabacaabadabacabaabcceca", "raabacaabadabacabaabccecaceccbaabacabadabaacabaar")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "racecaabacababdaaaaaabacbar", "racecaabacababdaaaaaabacbarabcabaaaaaadbabacabaacecar")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "abacabadabacabacabadabacabaabcabaaabab", "abacabadabacabacabadabacabaabcabaaababaaabacbaabacabadabacabacabadabacaba")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "baab", "baab")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "abb", "abba")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "abacaabadabacbaa", "abacaabadabacbaabcabadabaacaba")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "abababadabacabadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaa", "abababadabacabadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaabcabadabacababcabasisoinoconaclovociliscipocsorcimartluonomubabenpdabacabadabababa")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "pneumonoultramicrosracecarcoipicsilicovolcanoconiosis", "pneumonoultramicrosracecarcoipicsilicovolcanoconiosisoinoconaclovociliscipiocracecarsorcimartluonomuenp")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "abacaabaabacabadabacabadabacbaa", "abacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacaba")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "dbabaaabcd", "dbabaaabcdcbaaababd")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "aabacabadabacbaabacabadabacab", "aabacabadabacbaabacabadabacabaabcabadabacabaa")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "abababaabacabadabacabbbaaaaaaaacabadabacabaacabadabacabaabc", "abababaabacabadabacabbbaaaaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaaaaabbbacabadabacabaabababa")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "abacabadabaca", "abacabadabacaba")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsilicovolcanoconiosis", "pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarsorciaaaaaaabacaadabacabaaabamartluonomuenp")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "bbbad", "bbbadabbb")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "abaabacbbbadabadabacabaaaaaaa", "abaabacbbbadabadabacabaaaaaaabacabadabadabbbcabaaba")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "H", "H")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "ababaabacabadabacaabadabacabaabcababadabacabadabacba", "ababaabacabadabacaabadabacabaabcababadabacabadabacbabcabadabacabadababacbaabacabadabaacabadabacabaababa")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "zabacabadabacaabadabacabaabcabazz", "zabacabadabacaabadabacabaabcabazzabacbaabacabadabaacabadabacabaz")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "zzzzaabacabadabacabacabadabacabaabcabazyz", "zzzzaabacabadabacabacabadabacabaabcabazyzabacbaabacabadabacabacabadabacabaazzzz")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "bbabbab", "bbabbabb")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "ababb", "ababbaba")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "zzzzazracecaabacabadaaaaaabacbaryz", "zzzzazracecaabacabadaaaaaabacbaryzyrabcabaaaaaadabacabaacecarzazzzz")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "abaababazzzzazyzzzbaaabcdcabadabacabaaaaaaa", "abaababazzzzazyzzzbaaabcdcabadabacabaaaaaaabacabadabacdcbaaabzzzyzazzzzababaaba")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "abacaaabadabacbaa", "abacaaabadabacbaabcabadabaaacaba")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabc", "abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaabababa")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "abzzzzazyabacabadabacbaazzzazyzzzzbadabacba", "abzzzzazyabacabadabacbaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaabcabadabacabayzazzzzba")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "bbd", "bbdbb")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "bbaabacaabaabacabadabacabadabacbaa", "bbaabacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabaabb")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "babaad", "babaadaabab")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "FBaYOc", "FBaYOcOYaBF")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "abaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabc", "abaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabcbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaaba")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "abababadabacaabacabadabacabacabadabacabaabcabaaababbadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaa", "abababadabacaabacabadabacabacabadabacabaabcabaaababbadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaabcabadabacababcabasisoinoconaclovociliscipocsorcimartluonomubabenpdabbabaaabacbaabacabadabacabacabadabacabaacabadabababa")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "abacabzzzzazyzzbabadadaabacabadabacabaaabacabaabc", "abacabzzzzazyzzbabadadaabacabadabacabaaabacabaabcbaabacabaaabacabadabacabaadadababzzyzazzzzbacaba")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "abacabacaabadabacbaaacbaa", "abacabacaabadabacbaaacbaabcaaabcabadabaacabacaba")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "zzzzaabacabadabacabacabadabacabaabcbazyz", "zzzzaabacabadabacabacabadabacabaabcbazyzabcbaabacabadabacabacabadabacabaazzzz")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "zzzzazyzz", "zzzzazyzzyzazzzz")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "abacabadabacaabacaaabadabacbaa", "abacabadabacaabacaaabadabacbaabcabadabaaacabaacabadabacaba")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "abaabacbbbadabadabbdbacabaaaaaaa", "abaabacbbbadabadabbdbacabaaaaaaabacabdbbadabadabbbcabaaba")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "babracecaabacabadaaaaaabacbar", "babracecaabacabadaaaaaabacbarabcabaaaaaadabacabaacecarbab")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "abzzzzazyzzzazyzzzzacabadabacabacabadabacabaabcabaaabab", "abzzzzazyzzzazyzzzzacabadabacabacabadabacabaabcabaaababaaabacbaabacabadabacabacabadabacazzzzyzazzzyzazzzzba")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "abacaabbbadabacab", "abacaabbbadabacabadabbbaacaba")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "pneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosis", "pneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenp")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "raabacabadabacabacabadabacabaabcabaaababecar", "raabacabadabacabacabadabacabaabcabaaababecaracebabaaabacbaabacabadabacabacabadabacabaar")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaa", "bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabsisoinoconaclovociliscipocracecasisoinoconaclovociliscipocsorcimartluonomubabenprsorcimartluolnomuenpaabb")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "pneumonoultramicrosracecarcopiocsilicovolcanoconiosis", "pneumonoultramicrosracecarcopiocsilicovolcanoconiosisoinoconaclovociliscoipocracecarsorcimartluonomuenp")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "racecaabacababdaaabbabaaabacbar", "racecaabacababdaaabbabaaabacbarabcabaaababbaaadbabacabaacecar")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacaba", "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "zzzzazababaabacabadabacabaaaaaaaabaabacbbbadabadabacabaaaaaaaacabadabacabayzzz", "zzzzazababaabacabadabacabaaaaaaaabaabacbbbadabadabacabaaaaaaaacabadabacabayzzzyabacabadabacaaaaaaaabacabadabadabbbcabaabaaaaaaaabacabadabacabaababazazzzz")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "apneumonoultramicroscopicsilicovolcanocovniosisbab", "apneumonoultramicroscopicsilicovolcanocovniosisbabsisoinvoconaclovociliscipocsorcimartluonomuenpa")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "bbaabacaabaabacazzzazyzzzbadabacabadabacbaa", "bbaabacaabaabacazzzazyzzzbadabacabadabacbaabcabadabacabadabzzzyzazzzacabaabaacabaabb")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "raabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababcceca", "raabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaar")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "abacaabbbbadabacab", "abacaabbbbadabacabadabbbbaacaba")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "zzzzazyzzzazyzzabacabadabacbaabacabadabacabaazzz", "zzzzazyzzzazyzzabacabadabacbaabacabadabacabaazzzaabacabadabacabaabcabadabacabazzyzazzzyzazzzz")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "abaabacabadabacababaaaaaa", "abaabacabadabacababaaaaaababacabadabacabaaba")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "zzzzazzyzzzazyzzabacabadabacbaabacabadabacabaazzz", "zzzzazzyzzzazyzzabacabadabacbaabacabadabacabaazzzaabacabadabacabaabcabadabacabazzyzazzzyzzazzzz")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "abacaabadabacaba", "abacaabadabacabadabaacaba")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "bbbab", "bbbabbb")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "bazzzazyzzzbaaabcd", "bazzzazyzzzbaaabcdcbaaabzzzyzazzzab")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "aabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabc", "aabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabcbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaa")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "abzzzzazyzzzazyzzzzacabadaabacabacabadabacababacabadabacbaabacabadabacabaaaabcabaaabab", "abzzzzazyzzzazyzzzzacabadaabacabacabadabacababacabadabacbaabacabadabacabaaaabcabaaababaaabacbaaaabacabadabacabaabcabadabacababacabadabacabacabaadabacazzzzyzazzzyzazzzzba")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "bazzzazyzzzbaabacaabadabacbaaaabcd", "bazzzazyzzzbaabacaabadabacbaaaabcdcbaaaabcabadabaacabaabzzzyzazzzab")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "pneumonoultramicroscopicsilicovolcanniosis", "pneumonoultramicroscopicsilicovolcanniosisoinnaclovociliscipocsorcimartluonomuenp")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadaabacabaabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadaabacabaabcbaabacabaadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "bazzzzazyzzzbaaababaabacabadabacabaaaaaaaacabadabacabaabcd", "bazzzzazyzzzbaaababaabacabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabacabaababaaabzzzyzazzzzab")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "zzzzazababaabacabadabacabaaaaaaababaabacbbbadabadabacabaaaaaaaacabadabacabayzzz", "zzzzazababaabacabadabacabaaaaaaababaabacbbbadabadabacabaaaaaaaacabadabacabayzzzyabacabadabacaaaaaaaabacabadabadabbbcabaababaaaaaaabacabadabacabaababazazzzz")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisaababaabacabadabacaabadabacabaabcababadabacabadabacbacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaa", "bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisaababaabacabadabacaabadabacabaabcababadabacabadabacbacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabsisoinoconaclovociliscipocracecabcabadabacabadababacbaabacabadabaacabadabacabaababaasisoinoconaclovociliscipocsorcimartluonomubabenprsorcimartluolnomuenpaabb")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "abababaabacabadabacabaaaaaaaacabadabacabaacabaabacabadabacbaabacabadabacabaadabacabaabc", "abababaabacabadabacabaaaaaaaacabadabacabaacabaabacabadabacbaabacabadabacabaadabacabaabcbaabacabadaabacabadabacabaabcabadabacabaabacaabacabadabacaaaaaaaabacabadabacabaabababa")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "acabadabacaebacabadabacabaabcabaaababecar", "acabadabacaebacabadabacabaabcabaaababecaracebabaaabacbaabacabadabacabeacabadabaca")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "abacabacaabadabacbbabaadaaaa", "abacabacaabadabacbbabaadaaaadaababbcabadabaacabacaba")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacapneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisbadabacabaacabadabacabaabcbaabc", "abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacapneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisbadabacabaacabadabacabaabcbaabcbaabacabadabacaabacabadabsisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaabababa")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "aaaaabbb", "aaaaabbbaaaaa")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "zzzzaabacabadabazzzzazyzzacabaabcabazyz", "zzzzaabacabadabazzzzazyzzacabaabcabazyzabacbaabacazzyzazzzzabadabacabaazzzz")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "abacabacaabaadabacbaaacbaa", "abacabacaabaadabacbaaacbaabcaaabcabadaabaacabacaba")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "bbbaa", "bbbaabbb")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "abacabbbacaabacaaabadabacbaa", "abacabbbacaabacaaabadabacbaabcabadabaaacabaacabbbacaba")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "babbabaadzzzazyzabacabadabacaabadabacabaabcabazzbaaabcd", "babbabaadzzzazyzabacabadabacaabadabacabaabcabazzbaaabcdcbaaabzzabacbaabacabadabaacabadabacabazyzazzzdaababbab")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "zzzzazz", "zzzzazzzz")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadababababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcBaYOcabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadababababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcBaYOcabcbacOYaBcbaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaababababadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "abaabacabadabacababaabacabadabacaabadabacabaabcabaaaaaa", "abaabacabadabacababaabacabadabacaabadabacabaabcabaaaaaabacbaabacabadabaacabadabacabaababacabadabacabaaba")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "bazzzzazyzzzbaaababaabacbbdabadabacabaaaaaaaacabadabacabaabcd", "bazzzzazyzzzbaaababaabacbbdabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabadbbcabaababaaabzzzyzazzzzab")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "abbaab", "abbaabba")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "babababcd", "babababcdcbababab")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "bbbb", "bbbb")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "ababaabacabadabacaabadabacaabaabcababadabacabadabacba", "ababaabacabadabacaabadabacaabaabcababadabacabadabacbabcabadabacabadababacbaabaacabadabaacabadabacabaababa")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "zzzzazracecaabacabadaaaaaabacbarabacabadabacabayz", "zzzzazracecaabacabadaaaaaabacbarabacabadabacabayzyabacabadabacabarabcabaaaaaadabacabaacecarzazzzz")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "racecaabacabbabdaaaaaabacbar", "racecaabacabbabdaaaaaabacbarabcabaaaaaadbabbacabaacecar")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "abacbaababacaabadabacbbabaadaaaa", "abacbaababacaabadabacbbabaadaaaadaababbcabadabaacababaabcaba")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "bazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcd", "bazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabadbbcabaababaazabzzzyzazzzzab")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "apneumonouisbab", "apneumonouisbabsiuonomuenpa")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "abacabadabbacba", "abacabadabbacbabcabbadabacaba")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "abacaabbbadpnebabumonoultramicroscopicsilnicovolcanoconiosisbacab", "abacaabbbadpnebabumonoultramicroscopicsilnicovolcanoconiosisbacabsisoinoconaclovocinliscipocsorcimartluonomubabenpdabbbaacaba")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "bazzzaaaacabadabacabaabcd", "bazzzaaaacabadabacabaabcdcbaabacabadabacaaaazzzab")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "aaaraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaaabbb", "aaaraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaaabbbaaaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaaraaa")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "zabzzabababadabacabadabacbabacabadabacbaazzazyabacabadabacbaazzzazyzzzzbadabacba", "zabzzabababadabacabadabacbabacabadabacbaazzazyabacabadabacbaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaabcabadabacabayzazzaabcabadabacababcabadabacabadabababazzbaz")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "abababaabacabadabadbabaaabcdcabaaababaabcdaaaaacabadabacabaacabadaabacabaabc", "abababaabacabadabadbabaaabcdcabaaababaabcdaaaaacabadabacabaacabadaabacabaabcbaabacabaadabacaabacabadabacaaaaadcbaababaaabacdcbaaababdabadabacabaabababa")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "ababazzzazyzzzabadabacbaab", "ababazzzazyzzzabadabacbaabcabadabazzzyzazzzababa")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacpneumonoultramicroscopicsilicovolcanniosisabaabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacpneumonoultramicroscopicsilicovolcanniosisabaabcbaabasisoinnaclovociliscipocsorcimartluonomuenpcabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "ababaabacabadabaabaabababadabacababacabaabccabaaaaaaaacabadabacaba", "ababaabacabadabaabaabababadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabababaabaabadabacabaababa")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "racecaabacabadaaaaaaabaacbar", "racecaabacabadaaaaaaabaacbarabcaabaaaaaaadabacabaacecar")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "dabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabc", "dabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabad")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "zzzz", "zzzz")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "abacabadabacabacabadababcabaabcaba", "abacabadabacabacabadababcabaabcabacbaabacbabadabacabacabadabacaba")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "racecaabacabababaababazzzzazyzzzbaaabcdcabadabacabaaaaaaadaaaaaabacbar", "racecaabacabababaababazzzzazyzzzbaaabcdcabadabacabaaaaaaadaaaaaabacbarabcabaaaaaadaaaaaaabacabadabacdcbaaabzzzyzazzzzababaabababacabaacecar")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "racecaabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicisaaadaaaaaabacbar", "racecaabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicisaaadaaaaaabacbarabcabaaaaaadaaasiciliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpbaacecar")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "ababadbabaaabcdbadabacabadabacbabacabadabacbaa", "ababadbabaaabcdbadabacabadabacbabacabadabacbaabcabadabacababcabadabacabadabdcbaaababdababa")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "racecaabcacab", "racecaabcacabacacbaacecar")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "ababazzzazyzzzabadabaa", "ababazzzazyzzzabadabaabadabazzzyzazzzababa")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "ababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcba", "ababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadacabaababa")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "ababazzzzzzabadabaa", "ababazzzzzzabadabaabadabazzzzzzababa")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "zzzzaabzacabadabacabacabadabacabaabcbazabacabacaabadabacbaaacbaayz", "zzzzaabzacabadabacabacabadabacabaabcbazabacabacaabadabacbaaacbaayzyaabcaaabcabadabaacabacabazabcbaabacabadabacabacabadabacazbaazzzz")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "racecaabacabadaaaaaabacbarabb", "racecaabacabadaaaaaabacbarabbarabcabaaaaaadabacabaacecar")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "abacabadaabacbaabababacabadaaaaaabacbaacaabadabacbbabaadaaaabacbaa", "abacabadaabacbaabababacabadaaaaaabacbaacaabadabacbbabaadaaaabacbaabcabaaaadaababbcabadabaacaabcabaaaaaadabacabababaabcabaadabacaba")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "abababaabacabadabacabbbaaaaaaaacabadabacaabaacabadabacabaabc", "abababaabacabadabacabbbaaaaaaaacabadabacaabaacabadabacabaabcbaabacabadabacaabaacabadabacaaaaaaaabbbacabadabacabaabababa")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "zzzzzazyz", "zzzzzazyzazzzzz")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "bbaab", "bbaabb")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "bazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd", "bazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazzzzab")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "abacaabaabacabadabacabadaabacbaa", "abacaabaabacabadabacabadaabacbaabcabaadabacabadabacabaabaacaba")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "aaaaabbabaaabacabadaacabaaaaaaab", "aaaaabbabaaabacabadaacabaaaaaaabacaadabacabaaababbaaaaa")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "zzzzazyzzzazyzzabacabadabacbabaababazzzzazyzzzbaaabcdcabadabacabaaaaaaaaabacabadabacabaazzz", "zzzzazyzzzazyzzabacabadabacbabaababazzzzazyzzzbaaabcdcabadabacabaaaaaaaaabacabadabacabaazzzaabacabadabacabaaaaaaaaabacabadabacdcbaaabzzzyzazzzzababaababcabadabacabazzyzazzzyzazzzz")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "bazzzdzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd", "bazzzdzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazdzzzab")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacaba", "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabadabacaaaaaaaaacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "abbapneumonoultramicroscopicsilicovolcanniosis", "abbapneumonoultramicroscopicsilicovolcanniosisoinnaclovociliscipocsorcimartluonomuenpabba")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "abbaaracecaabacababdaaabbabaaabacbarb", "abbaaracecaabacababdaaabbabaaabacbarbrabcabaaababbaaadbabacabaacecaraabba")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "ababaabacabadabaabaababaabacabadabacababaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacaba", "ababaabacabadabaabaababaabacabadabacababaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabacaaaaadcbaababaababacabadabacabaababaabaabadabacabaababa")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "bazzzazyzzzbaabacaabadabacbaaaabacabadabacbaabcd", "bazzzazyzzzbaabacaabadabacbaaaabacabadabacbaabcdcbaabcabadabacabaaaabcabadabaacabaabzzzyzazzzab")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "bazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd", "bazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabbzzzyzazdzzzab")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "pabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcneumoanniosis", "pabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcneumoanniosisoinnaomuencbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababap")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabracecaabacababdaaabbabaaabacbaraabc", "abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabracecaabacababdaaabbabaaabacbaraabcbaarabcabaaababbaaadbabacabaacecarbacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "abacabacaabaadabacbaaacbaabacabadabacabaabca", "abacabacaabaadabacbaaacbaabacabadabacabaabcaaabcabadaabaacabacaba")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "racecaabacabaar", "racecaabacabaaraabacabaacecar")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "ababazzzazyzzzbaababazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcaabadabacbaaaabcdaabc", "ababazzzazyzzzbaababazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcaabadabacbaaaabcdaabcbaadcbaaaabcabadabaacdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazzzzababaabzzzyzazzzababa")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "ababaabacabadabacabaaaaaaaacabadabaababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacabaabacaaaaaaaaacabadabacabacaba", "ababaabacabadabacabaaaaaaaacabadabaababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacabaabacaaaaaaaaacabadabacabacabadabacaaaaaaaaacabaabacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababaabadabacaaaaaaaabacabadabacabaababa")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "abzzzzazyabacabadabacbaaazzzazyzzzzbadabacba", "abzzzzazyabacabadabacbaaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaaabcabadabacabayzazzzzba")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "abraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaacaabadabacabaabacbbaabacaabaabacabadabcacabadabacbaa", "abraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaacaabadabacabaabacbbaabacaabaabacabadabcacabadabacbaabcabadabacacbadabacabaabaacabaabbcabaabacabadabaacaaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaarba")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "raabacaabadabacabaabccecca", "raabacaabadabacabaabcceccacceccbaabacabadabaacabaar")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "baabazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdb", "baabazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdbdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabbzzzyzazdzzzabaab")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "ababaabacabadabacaabadabacaabaabcababadabacaabadabacba", "ababaabacabadabacaabadabacaabaabcababadabacaabadabacbabcabadabaacabadababacbaabaacabadabaacabadabacabaababa")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "abacaababazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcddabacbaa", "abacaababazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcddabacbaabcabaddcbaabacabadabacaaaaaaaabacabadabadbbcabaababaazabzzzyzazzzzababaacaba")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "racecaaabababadabacabadabacbabacabadabacbaabcacab", "racecaaabababadabacabadabacbabacabadabacbaabcacabacacbaabcabadabacababcabadabacabadabababaaacecar")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "abacaabbbbadabaababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacab", "abacaabbbbadabaababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadacabaababaabadabbbbaacaba")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabaa", "ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabaabacabadabacaaaaaaaaacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "abacabadabacaabcadabacabaabcaba", "abacabadabacaabcadabacabaabcabacbaabacabadacbaacabadabacaba")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "abacabadabacabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosis", "abacabadabacabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpbacabadabacaba")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsuilicovolcanoconiosis", "pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsuilicovolcanoconiosisoinoconaclovociliuscipocracecarsorciaaaaaaabacaadabacabaaabamartluonomuenp")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "aabaababaabacabadabacabaaababaabbcdaaaaacabadabacababacabaaabc", "aabaababaabacabadabacabaaababaabbcdaaaaacabadabacababacabaaabcbaaabacababacabadabacaaaaadcbbaababaaabacabadabacabaababaabaa")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "oQbCC", "oQbCCbQo")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "abacaababazzzzazyzzzbazaababaabacbabdabadabacabaaaaaaaacabadabacabaabcddabacbaa", "abacaababazzzzazyzzzbazaababaabacbabdabadabacabaaaaaaaacabadabacabaabcddabacbaabcabaddcbaabacabadabacaaaaaaaabacabadabadbabcabaababaazabzzzyzazzzzababaacaba")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "ababaabacabadabacaabadabacaabzzzzazyabacabadabacbaazzzazyzzzzbadabacbaabadabacaabadabacba", "ababaabacabadabacaabadabacaabzzzzazyabacabadabacbaazzzazyzzzzbadabacbaabadabacaabadabacbabcabadabaacabadabaabcabadabzzzzyzazzzaabcabadabacabayzazzzzbaacabadabaacabadabacabaababa")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "zzzazabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcyzzz", "zzzazabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcyzzzycbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababazazzz")
    puts "ok 783 HEP_OK_TOKEN"
  end
end
