require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, strings, prefix, expected)
    got = filter_by_prefix(strings, prefix)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [], "john", [])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"], "xxx", ["xxx", "xxxAAA", "xxx"])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, [], "", [])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["abc", "abcd", "abcde"], "abc", ["abc", "abcd", "abcde"])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["xyz", "efg", "hij"], "a", [])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["cat", "dog", "bat"], "elephant", [])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ["apple", "banana", "orange", "apricot", "kiwi"], "ap", ["apple", "apricot"])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, ["a", "ab", "abc", "ba", "bb", "bc"], "a", ["a", "ab", "abc"])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["zzz", "zzz", "zzz"], "z", ["zzz", "zzz", "zzz"])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, ["hello", "world", "house"], "h", ["hello", "house"])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["apple", "orange", "banana"], "b", ["banana"])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["python", "java", "javascript", "c++"], "java", ["java", "javascript"])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["hello", "world", "heworldlo", "house"], "h", ["hello", "heworldlo", "house"])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["cat", "dog"], "apricot", [])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["hello", "world", "heworldlo", "house"], "hh", [])
    puts "ok 14 HEP_OK_TOKEN"
    check(16, ["world", "heworldlo", "house"], "h", ["heworldlo", "house"])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["apple", "banana", "orange", "apricot", "kiwi"], "a", ["apple", "apricot"])
    puts "ok 17 HEP_OK_TOKEN"
    check(22, ["hello", "world", "house"], "", ["hello", "world", "house"])
    puts "ok 22 HEP_OK_TOKEN"
    check(24, ["hello", "world"], "", ["hello", "world"])
    puts "ok 24 HEP_OK_TOKEN"
    check(27, ["hello", "world", "house"], "hh", [])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["apple", "orange", "hello"], "bananab", [])
    puts "ok 28 HEP_OK_TOKEN"
    check(32, ["xyz", "efg", "hij", "hij"], "aaaajavascript", [])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["apple", "orange", "banana"], "heworldlo", [])
    puts "ok 33 HEP_OK_TOKEN"
    check(37, ["a", "ab", "abc", "ba", "bb", "bc"], "banana", [])
    puts "ok 37 HEP_OK_TOKEN"
    check(43, ["apple", "orange", "baanana"], "z", [])
    puts "ok 43 HEP_OK_TOKEN"
    check(47, ["world", "hello", "world", "house"], "", ["world", "hello", "world", "house"])
    puts "ok 47 HEP_OK_TOKEN"
    check(49, ["world", "hello", "world"], "", ["world", "hello", "world"])
    puts "ok 49 HEP_OK_TOKEN"
    check(50, ["a", "ab", "abc", "ba", "bb", "aa", "bc"], "banana", [])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["hello", "heworldlo", "house"], "h", ["hello", "heworldlo", "house"])
    puts "ok 51 HEP_OK_TOKEN"
    check(53, ["python", "java", "javascript", "c++"], "javakiwwi", [])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["world", "house"], "h", ["house"])
    puts "ok 54 HEP_OK_TOKEN"
    check(58, ["hello", "worlwd", "worldwd", "world"], "orange", [])
    puts "ok 58 HEP_OK_TOKEN"
    check(63, ["boaprictotbb", "a", "ab", "abc", "ba", "bb", "aa", "bc"], "banana", [])
    puts "ok 63 HEP_OK_TOKEN"
    check(65, ["hello", "world"], "apriccot", [])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["hello", "bc", "world"], "", ["hello", "bc", "world"])
    puts "ok 66 HEP_OK_TOKEN"
    check(68, ["hello", "aworlwdbcdworld"], "apriccot", [])
    puts "ok 68 HEP_OK_TOKEN"
    check(70, ["apple", "orange", "aboapricot", "banana"], "", ["apple", "orange", "aboapricot", "banana"])
    puts "ok 70 HEP_OK_TOKEN"
    check(76, ["hello", "wdorld", "house"], "", ["hello", "wdorld", "house"])
    puts "ok 76 HEP_OK_TOKEN"
    check(92, ["hello", "world", "heworldlo"], "h", ["hello", "heworldlo"])
    puts "ok 92 HEP_OK_TOKEN"
    check(100, ["amy", "apple", "pams", "alligator", "maple", "mops"], "a", ["amy", "apple", "alligator"])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["batman"], "superman", [])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "\u{7535}", ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}"])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"], "bu", ["butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"], "fi", ["filter", "fiduciary", "fidelity", "film"])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "a", ["abc", "ab1c", "abc_", "abc1"])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["", " ", "\n", "\t", "a", "ab", "abc", "abcde"], "", ["", " ", "\n", "\t", "a", "ab", "abc", "abcde"])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"], "e", ["elderberry"])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "c", ["coffee", "cocoa"])
    puts "ok 109 HEP_OK_TOKEN"
    check(112, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog"], "buu", [])
    puts "ok 112 HEP_OK_TOKEN"
  end

  def test_0001
    check(113, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "", ["water", "wine", "coffee", "tea", "beer", "cocoa"])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["123", "abc", "ABC", "ab1c", "_abc", "alphabet", "abc1", "1abc"], "a", ["abc", "ab1c", "alphabet", "abc1"])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["", " ", "\n", "\t", "ab", "abc", "abcde"], "", ["", " ", "\n", "\t", "ab", "abc", "abcde"])
    puts "ok 115 HEP_OK_TOKEN"
    check(117, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon"], "e", ["elderberry"])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "\u{7535}"], "a", ["abc", "ab1c", "abc_", "abc1"])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}", "\u{7535}\u{5f71}"], "\u{7535}", ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{7535}\u{5f71}"])
    puts "ok 119 HEP_OK_TOKEN"
    check(121, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "cfidelity", [])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"], "a", ["abc", "ab1c", "abc_", "abc1", "abc_"])
    puts "ok 122 HEP_OK_TOKEN"
    check(124, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "burdock", "\u{7535}\u{5f71}"], "", ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "burdock", "\u{7535}\u{5f71}"])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "a", ["abc", "ab1c", "abc_", "abc1"])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, ["apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon", "durian"], "e", ["elderberry"])
    puts "ok 126 HEP_OK_TOKEN"
    check(128, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "bu", ["butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 128 HEP_OK_TOKEN"
    check(130, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "ASDFGH", ["ASDFGH"])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "bu", ["butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["", "\n", "\t", "a", "ab", "abc", "abcde"], "ampABCersand", [])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter"], "bu", ["butter", "budget", "buds", "bureaucracy", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "butter"])
    puts "ok 133 HEP_OK_TOKEN"
    check(136, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "apple", [])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"], "faceless", [])
    puts "ok 137 HEP_OK_TOKEN"
    check(140, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "aa", [])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde"], "", ["", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde"])
    puts "ok 141 HEP_OK_TOKEN"
    check(144, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog", "burdock"], "buu", [])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "ABC", [])
    puts "ok 146 HEP_OK_TOKEN"
    check(150, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "cfacetious", [])
    puts "ok 150 HEP_OK_TOKEN"
    check(153, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}", "abc_"], "aa", [])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "aa", [])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter"], "cfidelity", [])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"], "a", ["amy", "apple", "applQWERTYUIOPe", "alligator"])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"], "a", ["abc", "ab1c", "abc_", "abc1", "abc_"])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["", " ", "\n", "\t", "ab", "abc", "abcde", " "], "", ["", " ", "\n", "\t", "ab", "abc", "abcde", " "])
    puts "ok 158 HEP_OK_TOKEN"
    check(160, ["", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t"], "", ["", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t"])
    puts "ok 160 HEP_OK_TOKEN"
    check(168, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}", "budget", "abc_"], "facade", [])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "AASDFGH", [])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["", "\n", "\t", "a", "ab", "abc", "abcde"], "buds", [])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc", "ab1c"], "QWERTYUIOP", [])
    puts "ok 171 HEP_OK_TOKEN"
    check(173, ["123", "aabc1", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "a", ["aabc1", "abc", "ab1c", "abc_", "abc1"])
    puts "ok 173 HEP_OK_TOKEN"
    check(175, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "teea", "\u{7535}"], "a", ["abc", "ab1c", "abc_", "abc1"])
    puts "ok 175 HEP_OK_TOKEN"
    check(179, ["abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"], "aa", [])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c"], "QWERTYUIOflabbergastedP", [])
    puts "ok 180 HEP_OK_TOKEN"
    check(182, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh"], "ASDFGH", ["ASDFGH"])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ["", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde"], "a\u{7535}\u{7535}\u{8bdd}mpABCersand", [])
    puts "ok 183 HEP_OK_TOKEN"
    check(185, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"], "f", ["fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"])
    puts "ok 185 HEP_OK_TOKEN"
    check(191, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"], "f", ["fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, ["amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"], "", ["amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "amy", [])
    puts "ok 193 HEP_OK_TOKEN"
    check(201, ["", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", "abbatman"], "a\u{7535}\u{7535}\u{8bdd}mpABCersand", [])
    puts "ok 201 HEP_OK_TOKEN"
    check(203, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "qwefacetious", [])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ["123", "abc", "ABC", "application123", "amaze", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "aa", [])
    puts "ok 204 HEP_OK_TOKEN"
    check(208, ["water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa"], "film", [])
    puts "ok 208 HEP_OK_TOKEN"
    check(211, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c"], "QWERTYUIOflabberrgastedP", [])
    puts "ok 211 HEP_OK_TOKEN"
  end

  def test_0002
    check(214, ["", " ", "\nelderberry", "a", "ab", "abc", "abcde"], "s fgh", [])
    puts "ok 214 HEP_OK_TOKEN"
    check(221, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC"], "amazoamputeen", [])
    puts "ok 221 HEP_OK_TOKEN"
    check(225, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "b", ["butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 225 HEP_OK_TOKEN"
    check(227, ["123", "abc", "ABC", "application123", "amaze", "ab1c", "_amaple_bc", "filmabc_", "abc1", "tea"], "aabuu", [])
    puts "ok 227 HEP_OK_TOKEN"
    check(231, ["qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty"], "AASDFGH", [])
    puts "ok 231 HEP_OK_TOKEN"
    check(236, ["", " ", "\n", "\t", "ab", "abc", "abcde"], "ampoule", [])
    puts "ok 236 HEP_OK_TOKEN"
    check(239, ["abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "abc1", "1abc", "abc_"], "aa", [])
    puts "ok 239 HEP_OK_TOKEN"
    check(242, ["Joyride", "batman"], "superman", [])
    puts "ok 242 HEP_OK_TOKEN"
    check(246, ["water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa"], "fillm", [])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ["qwerty", "QwertY", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "qwe", ["qwerty"])
    puts "ok 247 HEP_OK_TOKEN"
    check(249, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC", "ABC"], "aa", [])
    puts "ok 249 HEP_OK_TOKEN"
    check(258, ["123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "aaa", [])
    puts "ok 258 HEP_OK_TOKEN"
    check(261, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, ["123", "abc", "ab1c", "_a_bc", "abc_", "abc1", "\u{7535}"], "a", ["abc", "ab1c", "abc_", "abc1"])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ["amy", "apple", "pams", "alligator", "foot\t\thiills", "mops"], "a", ["amy", "apple", "alligator"])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "jinx", [])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"], "", ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"])
    puts "ok 265 HEP_OK_TOKEN"
    check(274, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "burgcherryher", [])
    puts "ok 274 HEP_OK_TOKEN"
    check(278, ["water", "tea", "beer", "wwine", "cocoa", "cocoa", "wwine"], "fillm", [])
    puts "ok 278 HEP_OK_TOKEN"
    check(280, ["", "\n", "\t", "a", "abbatman", "ab", "foolish", "abc", "abcde"], "a\u{7535}\u{7535}\u{8bdd}mprABCersand", [])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, ["water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa"], "fillm", [])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build"], "bfootf\t\thiills", [])
    puts "ok 282 HEP_OK_TOKEN"
    check(286, ["abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"], "foothills", [])
    puts "ok 286 HEP_OK_TOKEN"
    check(292, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "\n", "ASD FGH", "ASD FGH"], "qwefacetious", [])
    puts "ok 292 HEP_OK_TOKEN"
    check(294, ["batman", "batman"], "superman", [])
    puts "ok 294 HEP_OK_TOKEN"
    check(297, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u{7535}", "abc_"], "aa", [])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "buttter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "buforgive", [])
    puts "ok 298 HEP_OK_TOKEN"
    check(300, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u{7535}", "1cabc"], "aa", [])
    puts "ok 300 HEP_OK_TOKEN"
    check(302, ["qwerty", "QwertY", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH"], "qwwe", [])
    puts "ok 302 HEP_OK_TOKEN"
    check(304, ["amy", "apple", "pams", "alligator", "1bcabc", "mops"], "", ["amy", "apple", "pams", "alligator", "1bcabc", "mops"])
    puts "ok 304 HEP_OK_TOKEN"
    check(306, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "bu", ["butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 306 HEP_OK_TOKEN"
    check(325, ["water", "wine", "coffee", "tea", "beer", "cocoa", "coffee"], "cfidelity", [])
    puts "ok 325 HEP_OK_TOKEN"
    check(329, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "1cabc", "abc", "ab1c"], "QWERTYUIOflabbergastedP", [])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, ["qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH"], "b", [])
    puts "ok 330 HEP_OK_TOKEN"
    check(334, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"], "qwqe", [])
    puts "ok 334 HEP_OK_TOKEN"
    check(340, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "ffaceless", "bulge", "bulb", "bulldog", "burdock"], "bu", ["butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"])
    puts "ok 340 HEP_OK_TOKEN"
    check(346, ["amy", "apple", "pams", "1bcabc", "mops"], "ccocoa", [])
    puts "ok 346 HEP_OK_TOKEN"
    check(349, ["A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"], "faceleamazess", [])
    puts "ok 349 HEP_OK_TOKEN"
    check(352, ["", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a"], "a\u{7535}\u{7535}\u{8bdd}mpABCersand", [])
    puts "ok 352 HEP_OK_TOKEN"
    check(355, ["", " ", "\nelderberry", "a", "ab", "abc", "abcde", "a"], "s fgh", [])
    puts "ok 355 HEP_OK_TOKEN"
    check(357, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog"], "amazoamputeen", [])
    puts "ok 357 HEP_OK_TOKEN"
    check(364, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "burdock", "\u{7535}\u{5f71}"], "fabric", [])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "ASDFGebeerH", [])
    puts "ok 365 HEP_OK_TOKEN"
    check(368, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, ["water", "wine", "coffee", "tea", "beer", "cocoa"], "facadee", [])
    puts "ok 369 HEP_OK_TOKEN"
    check(372, ["", "\n", "\t", "a", "ab", "abc", "abcde", "\t"], "ampABCersand", [])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, ["", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", ""], "a\u{7535}\u{7535}\u{8bdd}mpABCersand", [])
    puts "ok 373 HEP_OK_TOKEN"
    check(380, ["", "\n", "\t", "a", "ab", "abc", "abcde", "\n"], "ampABCersafaand", [])
    puts "ok 380 HEP_OK_TOKEN"
    check(392, ["qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH"], "bubu", [])
    puts "ok 392 HEP_OK_TOKEN"
    check(398, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build"], "bfootf\t\thiills", [])
    puts "ok 398 HEP_OK_TOKEN"
  end

  def test_0003
    check(408, ["amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple"], "a", ["amy", "apple", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe"])
    puts "ok 408 HEP_OK_TOKEN"
    check(411, ["", " ", "\n", "\t", "a", "ab", "abc", "abcde"], "fgrKilofmkwieterh", [])
    puts "ok 411 HEP_OK_TOKEN"
    check(415, ["abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "A", "abc1", "1abc", "abc_"], "aa", [])
    puts "ok 415 HEP_OK_TOKEN"
    check(420, ["water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa"], "qwwqe", [])
    puts "ok 420 HEP_OK_TOKEN"
    check(426, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"], "", ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"])
    puts "ok 426 HEP_OK_TOKEN"
    check(442, ["water", "wine", "coffee", "tea", "beer", "cocoa", "cocoa"], "coffee", ["coffee"])
    puts "ok 442 HEP_OK_TOKEN"
    check(453, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "", ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"])
    puts "ok 453 HEP_OK_TOKEN"
    check(455, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"], "fiduciary", [])
    puts "ok 455 HEP_OK_TOKEN"
    check(457, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "abc"], "aa", [])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, ["123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abcab", "abc1", "tea", "\u{7535}"], "aa", [])
    puts "ok 458 HEP_OK_TOKEN"
    check(463, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "m", "\u{7535}", "abc_"], "akiwi", [])
    puts "ok 463 HEP_OK_TOKEN"
    check(468, ["water", "wine", "coffee", "tea", "beer", "cocoa", "coffee"], "abcfidelityc1", [])
    puts "ok 468 HEP_OK_TOKEN"
    check(483, ["apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "ABC", "kiwi", "lemon", "durian"], "fantajinxsy", [])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"], "ff", [])
    puts "ok 484 HEP_OK_TOKEN"
    check(487, ["123", "abc", "ABC", "ab1c", "_abc", "abc__", "1cabc", "abc", "ab1c", "abc", "ABC"], "QWERTYUIOflabbergastedP", [])
    puts "ok 487 HEP_OK_TOKEN"
    check(491, ["qforwardwwe", "abc", "ABC", "ab1c", "_abc", "abc_", "bbullby", "1abc", "abc_", "abc_"], "aa", [])
    puts "ok 491 HEP_OK_TOKEN"
    check(497, ["123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u{7535}"], "ampAaBCersand", [])
    puts "ok 497 HEP_OK_TOKEN"
    check(508, ["qwerty", "QwertY", "qwertyuiop", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, ["amy", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple"], "a", ["amy", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe"])
    puts "ok 509 HEP_OK_TOKEN"
    check(523, ["123", "aabc1", "abc", "ab1c", "_abc", "abc_", "abc1", "1abc", "aabc1"], "qeaabcab", [])
    puts "ok 523 HEP_OK_TOKEN"
    check(527, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "ffacelessb", [])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, ["apple", "buforgivecherry", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"], "e", ["elderberry"])
    puts "ok 528 HEP_OK_TOKEN"
    check(532, ["fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"], "ABC", [])
    puts "ok 532 HEP_OK_TOKEN"
    check(536, ["", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a"], "ebeer", [])
    puts "ok 536 HEP_OK_TOKEN"
    check(547, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"], "b\nelderberry", [])
    puts "ok 547 HEP_OK_TOKEN"
    check(550, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"], "abuuu", [])
    puts "ok 550 HEP_OK_TOKEN"
    check(552, ["water", "wine", "coffee", "tea", "beer"], "facadee", [])
    puts "ok 552 HEP_OK_TOKEN"
    check(567, ["water", "wine", "ccoffee", "tea", "beer", "cocoa"], "cfidelity", [])
    puts "ok 567 HEP_OK_TOKEN"
    check(586, ["water", "wine", "coffee", "tea", "beer", "tea"], "facadee", [])
    puts "ok 586 HEP_OK_TOKEN"
    check(593, ["A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH", "ASDFGH"], "fmazes", [])
    puts "ok 593 HEP_OK_TOKEN"
    check(599, ["", " ", "\nelderberry", "a", "ab", "abc", "abcde", ""], "s fgh", [])
    puts "ok 599 HEP_OK_TOKEN"
    check(603, [""], "a", [])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [], "xyz", [])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, ["a", "ab", "abc"], "", ["a", "ab", "abc"])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, ["", "", ""], "", ["", "", ""])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, ["asdf", "b", "04", "as df", "as-df"], "-", [])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, ["", "21", "abc", "", "", "asdf"], " ", [])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [], "a", [])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ["a", "aa", "ab", "abc", "aba"], "a", ["a", "aa", "ab", "abc", "aba"])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, ["bcdef", "efgh", "hijk"], "a", [])
    puts "ok 611 HEP_OK_TOKEN"
    check(613, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"], "e", ["elderberry"])
    puts "ok 613 HEP_OK_TOKEN"
    check(616, ["\u{7535}\u{5f71}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "\u{7535}superman", [])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "", ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"])
    puts "ok 617 HEP_OK_TOKEN"
    check(621, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"], "a", ["abc", "ab1c", "abc_", "ab1"])
    puts "ok 621 HEP_OK_TOKEN"
    check(634, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"], "", ["apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"])
    puts "ok 634 HEP_OK_TOKEN"
    check(636, ["abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"], "a", ["abc", "ab1c", "abc_", "ab1"])
    puts "ok 636 HEP_OK_TOKEN"
    check(641, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "forward", [])
    puts "ok 641 HEP_OK_TOKEN"
    check(649, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "fanfare", [])
    puts "ok 649 HEP_OK_TOKEN"
    check(651, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{90ae}kiwi\u{4ef6}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "forward", [])
    puts "ok 651 HEP_OK_TOKEN"
    check(654, ["fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "", ["fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"])
    puts "ok 654 HEP_OK_TOKEN"
  end

  def test_0004
    check(655, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"], "aa", [])
    puts "ok 655 HEP_OK_TOKEN"
    check(657, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{7535}\u{7535}\u{5b50}", "\u{90ae}\u{4ef6}"], "\u{7535}", ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{7535}\u{7535}\u{5b50}"])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, ["123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "\u{7535}\u{8bdd}a", [])
    puts "ok 658 HEP_OK_TOKEN"
    check(666, ["\u{7535}\u{5f71}", "\u{7535}\u{8bdd}"], "\u{7535}superman", [])
    puts "ok 666 HEP_OK_TOKEN"
    check(668, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "QwertY"], "qwwe", [])
    puts "ok 668 HEP_OK_TOKEN"
    check(677, ["fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "qwwe\u{7535}", [])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, ["123", "abc", "ab1c", "_abc", "abc_", "ab1", "1abc"], "aqwecherry", [])
    puts "ok 678 HEP_OK_TOKEN"
    check(683, ["apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"], "e", ["elderberry"])
    puts "ok 683 HEP_OK_TOKEN"
    check(689, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"], "honeydewburgher", [])
    puts "ok 689 HEP_OK_TOKEN"
    check(704, ["123", "abc", "ABC", "ab1c", "_abc", "durian", "abc_", "1abc"], "amorous", [])
    puts "ok 704 HEP_OK_TOKEN"
    check(712, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}", "\u{7535}\u{5b50}"], "hqwertyuioponeydew", [])
    puts "ok 712 HEP_OK_TOKEN"
    check(722, ["\n"], "superman", [])
    puts "ok 722 HEP_OK_TOKEN"
    check(728, ["amy", "apple", "pams", "amputee", "maple", "mops", "apple"], "a", ["amy", "apple", "amputee", "apple"])
    puts "ok 728 HEP_OK_TOKEN"
    check(742, ["123", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc"], "fanfare", [])
    puts "ok 742 HEP_OK_TOKEN"
    check(758, ["\u{7535}\u{5f71}", "\u{7535}\u{8bdd}"], "\u{7535}supesrman", [])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{90ae}kiwi\u{4ef6}", "\u{7535}\u{8bdd}"], "forward", [])
    puts "ok 759 HEP_OK_TOKEN"
    check(763, ["\u{7535}\u{5f71}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "\u{7535}", ["\u{7535}\u{5f71}", "\u{7535}\u{8bdd}"])
    puts "ok 763 HEP_OK_TOKEN"
    check(773, ["qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 773 HEP_OK_TOKEN"
    check(780, ["bman"], "superman", [])
    puts "ok 780 HEP_OK_TOKEN"
    check(782, ["apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"], "bbu", [])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, ["bman"], "suhowneydewpefhghrman", [])
    puts "ok 783 HEP_OK_TOKEN"
    check(790, ["apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"], "ambulance", [])
    puts "ok 790 HEP_OK_TOKEN"
    check(798, ["apple", "banana", "cherry", "durian", "elderberry", "fig", "kiapplicationwi", "honeydew", "jujube", "kiwi", "lemon"], "honeydewburgher", [])
    puts "ok 798 HEP_OK_TOKEN"
    check(816, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}", "\u{7535}\u{5b50}"], "amperabeldberrberryand", [])
    puts "ok 816 HEP_OK_TOKEN"
    check(824, ["qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"], "qwe", ["qwerty", "qwertyuiop"])
    puts "ok 824 HEP_OK_TOKEN"
    check(828, ["123", "ab", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc", "abc_"], "lemon", [])
    puts "ok 828 HEP_OK_TOKEN"
    check(833, ["qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH"], "qbatmanwne", [])
    puts "ok 833 HEP_OK_TOKEN"
    check(842, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{7535}\u{8bdd}", "\u{90ae}\u{4ef6}"], "\u{7535}\u{7535}", [])
    puts "ok 842 HEP_OK_TOKEN"
    check(844, ["appple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"], "bbu", [])
    puts "ok 844 HEP_OK_TOKEN"
    check(846, ["fii", "123", "abc", "ABC", "ab1c", "bbulb", "abc_", "abc1", "1abc"], "qwwe\u{7535}", [])
    puts "ok 846 HEP_OK_TOKEN"
    check(876, ["\u{7535}coffee\u{5f71}", "\u{7535}\u{8bdd}"], "\u{7535}supesrman", [])
    puts "ok 876 HEP_OK_TOKEN"
    check(913, ["fii", "123", "aabc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"], "qwwe\u{7535}", [])
    puts "ok 913 HEP_OK_TOKEN"
    check(917, ["\u{7535}\u{5f71}", "\u{7535}\u{5b50}", "\u{90ae}kiwi\u{4ef6}", "\u{7535}\u{8bdd}"], "forwardburGigabytedocodkfgh", [])
    puts "ok 917 HEP_OK_TOKEN"
    check(921, ["appple", "application", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"], "bbu", [])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, ["maplp"], "suhowneydewpefhghrman", [])
    puts "ok 922 HEP_OK_TOKEN"
    check(977, ["apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "cocofghh", "lemon"], "ambulance", [])
    puts "ok 977 HEP_OK_TOKEN"
    check(987, ["qwerty", "asdfgh", "\u{7535}a\u{8bdd}a", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH"], "qbatmanwne", [])
    puts "ok 987 HEP_OK_TOKEN"
    check(997, ["123", "fabric", "ab1c", "_abc", "abc_", "ab1", "1abc"], "aqwecherry", [])
    puts "ok 997 HEP_OK_TOKEN"
  end
end
