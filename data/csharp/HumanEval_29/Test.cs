public static class Test
{
    static void Check(int c, List<string> strings, string prefix, List<string> expected)
    {
        List<string> result = Solution.FilterByPrefix(strings, prefix);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }

    static string Show(List<string> items)
    {
        return items is null
            ? "null"
            : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
    }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, new List<string>(), "john", new List<string>());
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, new List<string> { "xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx" }, "xxx", new List<string> { "xxx", "xxxAAA", "xxx" });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, new List<string>(), "", new List<string>());
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, new List<string> { "abc", "abcd", "abcde" }, "abc", new List<string> { "abc", "abcd", "abcde" });
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, new List<string> { "xyz", "efg", "hij" }, "a", new List<string>());
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, new List<string> { "cat", "dog", "bat" }, "elephant", new List<string>());
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, new List<string> { "apple", "banana", "orange", "apricot", "kiwi" }, "ap", new List<string> { "apple", "apricot" });
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, new List<string> { "a", "ab", "abc", "ba", "bb", "bc" }, "a", new List<string> { "a", "ab", "abc" });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, new List<string> { "zzz", "zzz", "zzz" }, "z", new List<string> { "zzz", "zzz", "zzz" });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, new List<string> { "hello", "world", "house" }, "h", new List<string> { "hello", "house" });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, new List<string> { "apple", "orange", "banana" }, "b", new List<string> { "banana" });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, new List<string> { "python", "java", "javascript", "c++" }, "java", new List<string> { "java", "javascript" });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, new List<string> { "hello", "world", "heworldlo", "house" }, "h", new List<string> { "hello", "heworldlo", "house" });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, new List<string> { "cat", "dog" }, "apricot", new List<string>());
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, new List<string> { "hello", "world", "heworldlo", "house" }, "hh", new List<string>());
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(16, new List<string> { "world", "heworldlo", "house" }, "h", new List<string> { "heworldlo", "house" });
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, new List<string> { "apple", "banana", "orange", "apricot", "kiwi" }, "a", new List<string> { "apple", "apricot" });
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(22, new List<string> { "hello", "world", "house" }, "", new List<string> { "hello", "world", "house" });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(24, new List<string> { "hello", "world" }, "", new List<string> { "hello", "world" });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(27, new List<string> { "hello", "world", "house" }, "hh", new List<string>());
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, new List<string> { "apple", "orange", "hello" }, "bananab", new List<string>());
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(32, new List<string> { "xyz", "efg", "hij", "hij" }, "aaaajavascript", new List<string>());
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, new List<string> { "apple", "orange", "banana" }, "heworldlo", new List<string>());
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(37, new List<string> { "a", "ab", "abc", "ba", "bb", "bc" }, "banana", new List<string>());
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(43, new List<string> { "apple", "orange", "baanana" }, "z", new List<string>());
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(47, new List<string> { "world", "hello", "world", "house" }, "", new List<string> { "world", "hello", "world", "house" });
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Check(49, new List<string> { "world", "hello", "world" }, "", new List<string> { "world", "hello", "world" });
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
            Check(50, new List<string> { "a", "ab", "abc", "ba", "bb", "aa", "bc" }, "banana", new List<string>());
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Check(51, new List<string> { "hello", "heworldlo", "house" }, "h", new List<string> { "hello", "heworldlo", "house" });
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Check(53, new List<string> { "python", "java", "javascript", "c++" }, "javakiwwi", new List<string>());
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Check(54, new List<string> { "world", "house" }, "h", new List<string> { "house" });
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Check(58, new List<string> { "hello", "worlwd", "worldwd", "world" }, "orange", new List<string>());
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Check(63, new List<string> { "boaprictotbb", "a", "ab", "abc", "ba", "bb", "aa", "bc" }, "banana", new List<string>());
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Check(65, new List<string> { "hello", "world" }, "apriccot", new List<string>());
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Check(66, new List<string> { "hello", "bc", "world" }, "", new List<string> { "hello", "bc", "world" });
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Check(68, new List<string> { "hello", "aworlwdbcdworld" }, "apriccot", new List<string>());
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Check(70, new List<string> { "apple", "orange", "aboapricot", "banana" }, "", new List<string> { "apple", "orange", "aboapricot", "banana" });
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Check(76, new List<string> { "hello", "wdorld", "house" }, "", new List<string> { "hello", "wdorld", "house" });
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Check(92, new List<string> { "hello", "world", "heworldlo" }, "h", new List<string> { "hello", "heworldlo" });
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Check(100, new List<string> { "amy", "apple", "pams", "alligator", "maple", "mops" }, "a", new List<string> { "amy", "apple", "alligator" });
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Check(101, new List<string> { "batman" }, "superman", new List<string>());
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Check(102, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6" }, "\u7535", new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd" });
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Check(103, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Check(104, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" }, "bu", new List<string> { "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Check(105, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage" }, "fi", new List<string> { "filter", "fiduciary", "fidelity", "film" });
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Check(106, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Check(107, new List<string> { "", " ", "\n", "\t", "a", "ab", "abc", "abcde" }, "", new List<string> { "", " ", "\n", "\t", "a", "ab", "abc", "abcde" });
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Check(108, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Check(109, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "c", new List<string> { "coffee", "cocoa" });
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Check(112, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog" }, "buu", new List<string>());
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Check(113, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "", new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" });
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Check(114, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "alphabet", "abc1", "1abc" }, "a", new List<string> { "abc", "ab1c", "alphabet", "abc1" });
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Check(115, new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde" }, "", new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde" });
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Check(117, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Check(118, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "\u7535" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Check(119, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5f71" }, "\u7535", new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u5f71" });
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Check(121, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "cfidelity", new List<string>());
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Check(122, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1", "abc_" });
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Check(124, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71" }, "", new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71" });
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Check(125, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Check(126, new List<string> { "apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon", "durian" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Check(128, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "bu", new List<string> { "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Check(130, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "ASDFGH", new List<string> { "ASDFGH" });
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Check(131, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "bu", new List<string> { "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Check(132, new List<string> { "", "\n", "\t", "a", "ab", "abc", "abcde" }, "ampABCersand", new List<string>());
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Check(133, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter" }, "bu", new List<string> { "butter", "budget", "buds", "bureaucracy", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "butter" });
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Check(136, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "apple", new List<string>());
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Check(137, new List<string> { "A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH" }, "faceless", new List<string>());
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Check(140, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "aa", new List<string>());
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Check(141, new List<string> { "", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde" }, "", new List<string> { "", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde" });
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Check(144, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog", "burdock" }, "buu", new List<string>());
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Check(145, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Check(146, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "ABC", new List<string>());
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Check(150, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "cfacetious", new List<string>());
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Check(153, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Check(154, new List<string> { "123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "aa", new List<string>());
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Check(155, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter" }, "cfidelity", new List<string>());
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Check(156, new List<string> { "amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops" }, "a", new List<string> { "amy", "apple", "applQWERTYUIOPe", "alligator" });
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Check(157, new List<string> { "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1", "abc_" });
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Check(158, new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde", " " }, "", new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde", " " });
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Check(160, new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t" }, "", new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t" });
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Check(168, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535", "budget", "abc_" }, "facade", new List<string>());
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Check(169, new List<string> { "qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "AASDFGH", new List<string>());
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Check(170, new List<string> { "", "\n", "\t", "a", "ab", "abc", "abcde" }, "buds", new List<string>());
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Check(171, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc", "ab1c" }, "QWERTYUIOP", new List<string>());
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Check(173, new List<string> { "123", "aabc1", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "a", new List<string> { "aabc1", "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Check(175, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "teea", "\u7535" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Check(179, new List<string> { "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Check(180, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c" }, "QWERTYUIOflabbergastedP", new List<string>());
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Check(182, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh" }, "ASDFGH", new List<string> { "ASDFGH" });
            System.Console.WriteLine("ok 182 HEP_OK_TOKEN");
            Check(183, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde" }, "a\u7535\u7535\u8bddmpABCersand", new List<string>());
            System.Console.WriteLine("ok 183 HEP_OK_TOKEN");
            Check(185, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage" }, "f", new List<string> { "fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage" });
            System.Console.WriteLine("ok 185 HEP_OK_TOKEN");
            Check(191, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills" }, "f", new List<string> { "fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills" });
            System.Console.WriteLine("ok 191 HEP_OK_TOKEN");
            Check(192, new List<string> { "amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops" }, "", new List<string> { "amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops" });
            System.Console.WriteLine("ok 192 HEP_OK_TOKEN");
            Check(193, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "amy", new List<string>());
            System.Console.WriteLine("ok 193 HEP_OK_TOKEN");
            Check(201, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", "abbatman" }, "a\u7535\u7535\u8bddmpABCersand", new List<string>());
            System.Console.WriteLine("ok 201 HEP_OK_TOKEN");
            Check(203, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "qwefacetious", new List<string>());
            System.Console.WriteLine("ok 203 HEP_OK_TOKEN");
            Check(204, new List<string> { "123", "abc", "ABC", "application123", "amaze", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "aa", new List<string>());
            System.Console.WriteLine("ok 204 HEP_OK_TOKEN");
            Check(208, new List<string> { "water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa" }, "film", new List<string>());
            System.Console.WriteLine("ok 208 HEP_OK_TOKEN");
            Check(211, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c" }, "QWERTYUIOflabberrgastedP", new List<string>());
            System.Console.WriteLine("ok 211 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Check(214, new List<string> { "", " ", "\nelderberry", "a", "ab", "abc", "abcde" }, "s fgh", new List<string>());
            System.Console.WriteLine("ok 214 HEP_OK_TOKEN");
            Check(221, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC" }, "amazoamputeen", new List<string>());
            System.Console.WriteLine("ok 221 HEP_OK_TOKEN");
            Check(225, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "b", new List<string> { "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 225 HEP_OK_TOKEN");
            Check(227, new List<string> { "123", "abc", "ABC", "application123", "amaze", "ab1c", "_amaple_bc", "filmabc_", "abc1", "tea" }, "aabuu", new List<string>());
            System.Console.WriteLine("ok 227 HEP_OK_TOKEN");
            Check(231, new List<string> { "qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty" }, "AASDFGH", new List<string>());
            System.Console.WriteLine("ok 231 HEP_OK_TOKEN");
            Check(236, new List<string> { "", " ", "\n", "\t", "ab", "abc", "abcde" }, "ampoule", new List<string>());
            System.Console.WriteLine("ok 236 HEP_OK_TOKEN");
            Check(239, new List<string> { "abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "abc1", "1abc", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 239 HEP_OK_TOKEN");
            Check(242, new List<string> { "Joyride", "batman" }, "superman", new List<string>());
            System.Console.WriteLine("ok 242 HEP_OK_TOKEN");
            Check(246, new List<string> { "water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa" }, "fillm", new List<string>());
            System.Console.WriteLine("ok 246 HEP_OK_TOKEN");
            Check(247, new List<string> { "qwerty", "QwertY", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "qwe", new List<string> { "qwerty" });
            System.Console.WriteLine("ok 247 HEP_OK_TOKEN");
            Check(249, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC", "ABC" }, "aa", new List<string>());
            System.Console.WriteLine("ok 249 HEP_OK_TOKEN");
            Check(258, new List<string> { "123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "aaa", new List<string>());
            System.Console.WriteLine("ok 258 HEP_OK_TOKEN");
            Check(261, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 261 HEP_OK_TOKEN");
            Check(262, new List<string> { "123", "abc", "ab1c", "_a_bc", "abc_", "abc1", "\u7535" }, "a", new List<string> { "abc", "ab1c", "abc_", "abc1" });
            System.Console.WriteLine("ok 262 HEP_OK_TOKEN");
            Check(263, new List<string> { "amy", "apple", "pams", "alligator", "foot\t\thiills", "mops" }, "a", new List<string> { "amy", "apple", "alligator" });
            System.Console.WriteLine("ok 263 HEP_OK_TOKEN");
            Check(264, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "jinx", new List<string>());
            System.Console.WriteLine("ok 264 HEP_OK_TOKEN");
            Check(265, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless" }, "", new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless" });
            System.Console.WriteLine("ok 265 HEP_OK_TOKEN");
            Check(274, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "burgcherryher", new List<string>());
            System.Console.WriteLine("ok 274 HEP_OK_TOKEN");
            Check(278, new List<string> { "water", "tea", "beer", "wwine", "cocoa", "cocoa", "wwine" }, "fillm", new List<string>());
            System.Console.WriteLine("ok 278 HEP_OK_TOKEN");
            Check(280, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "foolish", "abc", "abcde" }, "a\u7535\u7535\u8bddmprABCersand", new List<string>());
            System.Console.WriteLine("ok 280 HEP_OK_TOKEN");
            Check(281, new List<string> { "water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa" }, "fillm", new List<string>());
            System.Console.WriteLine("ok 281 HEP_OK_TOKEN");
            Check(282, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build" }, "bfootf\t\thiills", new List<string>());
            System.Console.WriteLine("ok 282 HEP_OK_TOKEN");
            Check(286, new List<string> { "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_" }, "foothills", new List<string>());
            System.Console.WriteLine("ok 286 HEP_OK_TOKEN");
            Check(292, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "\n", "ASD FGH", "ASD FGH" }, "qwefacetious", new List<string>());
            System.Console.WriteLine("ok 292 HEP_OK_TOKEN");
            Check(294, new List<string> { "batman", "batman" }, "superman", new List<string>());
            System.Console.WriteLine("ok 294 HEP_OK_TOKEN");
            Check(297, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u7535", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 297 HEP_OK_TOKEN");
            Check(298, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "buttter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "buforgive", new List<string>());
            System.Console.WriteLine("ok 298 HEP_OK_TOKEN");
            Check(300, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u7535", "1cabc" }, "aa", new List<string>());
            System.Console.WriteLine("ok 300 HEP_OK_TOKEN");
            Check(302, new List<string> { "qwerty", "QwertY", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH" }, "qwwe", new List<string>());
            System.Console.WriteLine("ok 302 HEP_OK_TOKEN");
            Check(304, new List<string> { "amy", "apple", "pams", "alligator", "1bcabc", "mops" }, "", new List<string> { "amy", "apple", "pams", "alligator", "1bcabc", "mops" });
            System.Console.WriteLine("ok 304 HEP_OK_TOKEN");
            Check(306, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "bu", new List<string> { "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 306 HEP_OK_TOKEN");
            Check(325, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa", "coffee" }, "cfidelity", new List<string>());
            System.Console.WriteLine("ok 325 HEP_OK_TOKEN");
            Check(329, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "1cabc", "abc", "ab1c" }, "QWERTYUIOflabbergastedP", new List<string>());
            System.Console.WriteLine("ok 329 HEP_OK_TOKEN");
            Check(330, new List<string> { "qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH" }, "b", new List<string>());
            System.Console.WriteLine("ok 330 HEP_OK_TOKEN");
            Check(334, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH" }, "qwqe", new List<string>());
            System.Console.WriteLine("ok 334 HEP_OK_TOKEN");
            Check(340, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "ffaceless", "bulge", "bulb", "bulldog", "burdock" }, "bu", new List<string> { "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" });
            System.Console.WriteLine("ok 340 HEP_OK_TOKEN");
            Check(346, new List<string> { "amy", "apple", "pams", "1bcabc", "mops" }, "ccocoa", new List<string>());
            System.Console.WriteLine("ok 346 HEP_OK_TOKEN");
            Check(349, new List<string> { "A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH" }, "faceleamazess", new List<string>());
            System.Console.WriteLine("ok 349 HEP_OK_TOKEN");
            Check(352, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a" }, "a\u7535\u7535\u8bddmpABCersand", new List<string>());
            System.Console.WriteLine("ok 352 HEP_OK_TOKEN");
            Check(355, new List<string> { "", " ", "\nelderberry", "a", "ab", "abc", "abcde", "a" }, "s fgh", new List<string>());
            System.Console.WriteLine("ok 355 HEP_OK_TOKEN");
            Check(357, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog" }, "amazoamputeen", new List<string>());
            System.Console.WriteLine("ok 357 HEP_OK_TOKEN");
            Check(364, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71" }, "fabric", new List<string>());
            System.Console.WriteLine("ok 364 HEP_OK_TOKEN");
            Check(365, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "ASDFGebeerH", new List<string>());
            System.Console.WriteLine("ok 365 HEP_OK_TOKEN");
            Check(368, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 368 HEP_OK_TOKEN");
            Check(369, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa" }, "facadee", new List<string>());
            System.Console.WriteLine("ok 369 HEP_OK_TOKEN");
            Check(372, new List<string> { "", "\n", "\t", "a", "ab", "abc", "abcde", "\t" }, "ampABCersand", new List<string>());
            System.Console.WriteLine("ok 372 HEP_OK_TOKEN");
            Check(373, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", "" }, "a\u7535\u7535\u8bddmpABCersand", new List<string>());
            System.Console.WriteLine("ok 373 HEP_OK_TOKEN");
            Check(380, new List<string> { "", "\n", "\t", "a", "ab", "abc", "abcde", "\n" }, "ampABCersafaand", new List<string>());
            System.Console.WriteLine("ok 380 HEP_OK_TOKEN");
            Check(392, new List<string> { "qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH" }, "bubu", new List<string>());
            System.Console.WriteLine("ok 392 HEP_OK_TOKEN");
            Check(398, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build" }, "bfootf\t\thiills", new List<string>());
            System.Console.WriteLine("ok 398 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Check(408, new List<string> { "amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple" }, "a", new List<string> { "amy", "apple", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe" });
            System.Console.WriteLine("ok 408 HEP_OK_TOKEN");
            Check(411, new List<string> { "", " ", "\n", "\t", "a", "ab", "abc", "abcde" }, "fgrKilofmkwieterh", new List<string>());
            System.Console.WriteLine("ok 411 HEP_OK_TOKEN");
            Check(415, new List<string> { "abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "A", "abc1", "1abc", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 415 HEP_OK_TOKEN");
            Check(420, new List<string> { "water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa" }, "qwwqe", new List<string>());
            System.Console.WriteLine("ok 420 HEP_OK_TOKEN");
            Check(426, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless" }, "", new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless" });
            System.Console.WriteLine("ok 426 HEP_OK_TOKEN");
            Check(442, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa", "cocoa" }, "coffee", new List<string> { "coffee" });
            System.Console.WriteLine("ok 442 HEP_OK_TOKEN");
            Check(453, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "", new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" });
            System.Console.WriteLine("ok 453 HEP_OK_TOKEN");
            Check(455, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH" }, "fiduciary", new List<string>());
            System.Console.WriteLine("ok 455 HEP_OK_TOKEN");
            Check(457, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "abc" }, "aa", new List<string>());
            System.Console.WriteLine("ok 457 HEP_OK_TOKEN");
            Check(458, new List<string> { "123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abcab", "abc1", "tea", "\u7535" }, "aa", new List<string>());
            System.Console.WriteLine("ok 458 HEP_OK_TOKEN");
            Check(463, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "m", "\u7535", "abc_" }, "akiwi", new List<string>());
            System.Console.WriteLine("ok 463 HEP_OK_TOKEN");
            Check(468, new List<string> { "water", "wine", "coffee", "tea", "beer", "cocoa", "coffee" }, "abcfidelityc1", new List<string>());
            System.Console.WriteLine("ok 468 HEP_OK_TOKEN");
            Check(483, new List<string> { "apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "ABC", "kiwi", "lemon", "durian" }, "fantajinxsy", new List<string>());
            System.Console.WriteLine("ok 483 HEP_OK_TOKEN");
            Check(484, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills" }, "ff", new List<string>());
            System.Console.WriteLine("ok 484 HEP_OK_TOKEN");
            Check(487, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc__", "1cabc", "abc", "ab1c", "abc", "ABC" }, "QWERTYUIOflabbergastedP", new List<string>());
            System.Console.WriteLine("ok 487 HEP_OK_TOKEN");
            Check(491, new List<string> { "qforwardwwe", "abc", "ABC", "ab1c", "_abc", "abc_", "bbullby", "1abc", "abc_", "abc_" }, "aa", new List<string>());
            System.Console.WriteLine("ok 491 HEP_OK_TOKEN");
            Check(497, new List<string> { "123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535" }, "ampAaBCersand", new List<string>());
            System.Console.WriteLine("ok 497 HEP_OK_TOKEN");
            Check(508, new List<string> { "qwerty", "QwertY", "qwertyuiop", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 508 HEP_OK_TOKEN");
            Check(509, new List<string> { "amy", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple" }, "a", new List<string> { "amy", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe" });
            System.Console.WriteLine("ok 509 HEP_OK_TOKEN");
            Check(523, new List<string> { "123", "aabc1", "abc", "ab1c", "_abc", "abc_", "abc1", "1abc", "aabc1" }, "qeaabcab", new List<string>());
            System.Console.WriteLine("ok 523 HEP_OK_TOKEN");
            Check(527, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "ffacelessb", new List<string>());
            System.Console.WriteLine("ok 527 HEP_OK_TOKEN");
            Check(528, new List<string> { "apple", "buforgivecherry", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 528 HEP_OK_TOKEN");
            Check(532, new List<string> { "fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills" }, "ABC", new List<string>());
            System.Console.WriteLine("ok 532 HEP_OK_TOKEN");
            Check(536, new List<string> { "", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a" }, "ebeer", new List<string>());
            System.Console.WriteLine("ok 536 HEP_OK_TOKEN");
            Check(547, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock" }, "b\nelderberry", new List<string>());
            System.Console.WriteLine("ok 547 HEP_OK_TOKEN");
            Check(550, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_" }, "abuuu", new List<string>());
            System.Console.WriteLine("ok 550 HEP_OK_TOKEN");
            Check(552, new List<string> { "water", "wine", "coffee", "tea", "beer" }, "facadee", new List<string>());
            System.Console.WriteLine("ok 552 HEP_OK_TOKEN");
            Check(567, new List<string> { "water", "wine", "ccoffee", "tea", "beer", "cocoa" }, "cfidelity", new List<string>());
            System.Console.WriteLine("ok 567 HEP_OK_TOKEN");
            Check(586, new List<string> { "water", "wine", "coffee", "tea", "beer", "tea" }, "facadee", new List<string>());
            System.Console.WriteLine("ok 586 HEP_OK_TOKEN");
            Check(593, new List<string> { "A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH", "ASDFGH" }, "fmazes", new List<string>());
            System.Console.WriteLine("ok 593 HEP_OK_TOKEN");
            Check(599, new List<string> { "", " ", "\nelderberry", "a", "ab", "abc", "abcde", "" }, "s fgh", new List<string>());
            System.Console.WriteLine("ok 599 HEP_OK_TOKEN");
            Check(603, new List<string> { "" }, "a", new List<string>());
            System.Console.WriteLine("ok 603 HEP_OK_TOKEN");
            Check(604, new List<string>(), "xyz", new List<string>());
            System.Console.WriteLine("ok 604 HEP_OK_TOKEN");
            Check(605, new List<string> { "a", "ab", "abc" }, "", new List<string> { "a", "ab", "abc" });
            System.Console.WriteLine("ok 605 HEP_OK_TOKEN");
            Check(606, new List<string> { "", "", "" }, "", new List<string> { "", "", "" });
            System.Console.WriteLine("ok 606 HEP_OK_TOKEN");
            Check(607, new List<string> { "asdf", "b", "04", "as df", "as-df" }, "-", new List<string>());
            System.Console.WriteLine("ok 607 HEP_OK_TOKEN");
            Check(608, new List<string> { "", "21", "abc", "", "", "asdf" }, " ", new List<string>());
            System.Console.WriteLine("ok 608 HEP_OK_TOKEN");
            Check(609, new List<string>(), "a", new List<string>());
            System.Console.WriteLine("ok 609 HEP_OK_TOKEN");
            Check(610, new List<string> { "a", "aa", "ab", "abc", "aba" }, "a", new List<string> { "a", "aa", "ab", "abc", "aba" });
            System.Console.WriteLine("ok 610 HEP_OK_TOKEN");
            Check(611, new List<string> { "bcdef", "efgh", "hijk" }, "a", new List<string>());
            System.Console.WriteLine("ok 611 HEP_OK_TOKEN");
            Check(613, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 613 HEP_OK_TOKEN");
            Check(616, new List<string> { "\u7535\u5f71", "\u7535\u8bdd", "\u90ae\u4ef6" }, "\u7535superman", new List<string>());
            System.Console.WriteLine("ok 616 HEP_OK_TOKEN");
            Check(617, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "", new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" });
            System.Console.WriteLine("ok 617 HEP_OK_TOKEN");
            Check(621, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc" }, "a", new List<string> { "abc", "ab1c", "abc_", "ab1" });
            System.Console.WriteLine("ok 621 HEP_OK_TOKEN");
            Check(634, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon" }, "", new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon" });
            System.Console.WriteLine("ok 634 HEP_OK_TOKEN");
            Check(636, new List<string> { "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc" }, "a", new List<string> { "abc", "ab1c", "abc_", "ab1" });
            System.Console.WriteLine("ok 636 HEP_OK_TOKEN");
            Check(641, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6" }, "forward", new List<string>());
            System.Console.WriteLine("ok 641 HEP_OK_TOKEN");
            Check(649, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "fanfare", new List<string>());
            System.Console.WriteLine("ok 649 HEP_OK_TOKEN");
            Check(651, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd", "\u90ae\u4ef6" }, "forward", new List<string>());
            System.Console.WriteLine("ok 651 HEP_OK_TOKEN");
            Check(654, new List<string> { "fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "", new List<string> { "fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" });
            System.Console.WriteLine("ok 654 HEP_OK_TOKEN");
        }
    }

    static class Chunk0004
    {
        public static void Run()
        {
            Check(655, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc" }, "aa", new List<string>());
            System.Console.WriteLine("ok 655 HEP_OK_TOKEN");
            Check(657, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u7535\u5b50", "\u90ae\u4ef6" }, "\u7535", new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u7535\u5b50" });
            System.Console.WriteLine("ok 657 HEP_OK_TOKEN");
            Check(658, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "\u7535\u8bdda", new List<string>());
            System.Console.WriteLine("ok 658 HEP_OK_TOKEN");
            Check(666, new List<string> { "\u7535\u5f71", "\u7535\u8bdd" }, "\u7535superman", new List<string>());
            System.Console.WriteLine("ok 666 HEP_OK_TOKEN");
            Check(668, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "QwertY" }, "qwwe", new List<string>());
            System.Console.WriteLine("ok 668 HEP_OK_TOKEN");
            Check(677, new List<string> { "fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "qwwe\u7535", new List<string>());
            System.Console.WriteLine("ok 677 HEP_OK_TOKEN");
            Check(678, new List<string> { "123", "abc", "ab1c", "_abc", "abc_", "ab1", "1abc" }, "aqwecherry", new List<string>());
            System.Console.WriteLine("ok 678 HEP_OK_TOKEN");
            Check(683, new List<string> { "apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon" }, "e", new List<string> { "elderberry" });
            System.Console.WriteLine("ok 683 HEP_OK_TOKEN");
            Check(689, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon" }, "honeydewburgher", new List<string>());
            System.Console.WriteLine("ok 689 HEP_OK_TOKEN");
            Check(704, new List<string> { "123", "abc", "ABC", "ab1c", "_abc", "durian", "abc_", "1abc" }, "amorous", new List<string>());
            System.Console.WriteLine("ok 704 HEP_OK_TOKEN");
            Check(712, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5b50" }, "hqwertyuioponeydew", new List<string>());
            System.Console.WriteLine("ok 712 HEP_OK_TOKEN");
            Check(722, new List<string> { "\n" }, "superman", new List<string>());
            System.Console.WriteLine("ok 722 HEP_OK_TOKEN");
            Check(728, new List<string> { "amy", "apple", "pams", "amputee", "maple", "mops", "apple" }, "a", new List<string> { "amy", "apple", "amputee", "apple" });
            System.Console.WriteLine("ok 728 HEP_OK_TOKEN");
            Check(742, new List<string> { "123", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc" }, "fanfare", new List<string>());
            System.Console.WriteLine("ok 742 HEP_OK_TOKEN");
            Check(758, new List<string> { "\u7535\u5f71", "\u7535\u8bdd" }, "\u7535supesrman", new List<string>());
            System.Console.WriteLine("ok 758 HEP_OK_TOKEN");
            Check(759, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd" }, "forward", new List<string>());
            System.Console.WriteLine("ok 759 HEP_OK_TOKEN");
            Check(763, new List<string> { "\u7535\u5f71", "\u7535\u8bdd", "\u90ae\u4ef6" }, "\u7535", new List<string> { "\u7535\u5f71", "\u7535\u8bdd" });
            System.Console.WriteLine("ok 763 HEP_OK_TOKEN");
            Check(773, new List<string> { "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 773 HEP_OK_TOKEN");
            Check(780, new List<string> { "bman" }, "superman", new List<string>());
            System.Console.WriteLine("ok 780 HEP_OK_TOKEN");
            Check(782, new List<string> { "apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" }, "bbu", new List<string>());
            System.Console.WriteLine("ok 782 HEP_OK_TOKEN");
            Check(783, new List<string> { "bman" }, "suhowneydewpefhghrman", new List<string>());
            System.Console.WriteLine("ok 783 HEP_OK_TOKEN");
            Check(790, new List<string> { "apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon" }, "ambulance", new List<string>());
            System.Console.WriteLine("ok 790 HEP_OK_TOKEN");
            Check(798, new List<string> { "apple", "banana", "cherry", "durian", "elderberry", "fig", "kiapplicationwi", "honeydew", "jujube", "kiwi", "lemon" }, "honeydewburgher", new List<string>());
            System.Console.WriteLine("ok 798 HEP_OK_TOKEN");
            Check(816, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5b50" }, "amperabeldberrberryand", new List<string>());
            System.Console.WriteLine("ok 816 HEP_OK_TOKEN");
            Check(824, new List<string> { "qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH" }, "qwe", new List<string> { "qwerty", "qwertyuiop" });
            System.Console.WriteLine("ok 824 HEP_OK_TOKEN");
            Check(828, new List<string> { "123", "ab", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc", "abc_" }, "lemon", new List<string>());
            System.Console.WriteLine("ok 828 HEP_OK_TOKEN");
            Check(833, new List<string> { "qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH" }, "qbatmanwne", new List<string>());
            System.Console.WriteLine("ok 833 HEP_OK_TOKEN");
            Check(842, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6" }, "\u7535\u7535", new List<string>());
            System.Console.WriteLine("ok 842 HEP_OK_TOKEN");
            Check(844, new List<string> { "appple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" }, "bbu", new List<string>());
            System.Console.WriteLine("ok 844 HEP_OK_TOKEN");
            Check(846, new List<string> { "fii", "123", "abc", "ABC", "ab1c", "bbulb", "abc_", "abc1", "1abc" }, "qwwe\u7535", new List<string>());
            System.Console.WriteLine("ok 846 HEP_OK_TOKEN");
            Check(876, new List<string> { "\u7535coffee\u5f71", "\u7535\u8bdd" }, "\u7535supesrman", new List<string>());
            System.Console.WriteLine("ok 876 HEP_OK_TOKEN");
            Check(913, new List<string> { "fii", "123", "aabc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc" }, "qwwe\u7535", new List<string>());
            System.Console.WriteLine("ok 913 HEP_OK_TOKEN");
            Check(917, new List<string> { "\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd" }, "forwardburGigabytedocodkfgh", new List<string>());
            System.Console.WriteLine("ok 917 HEP_OK_TOKEN");
            Check(921, new List<string> { "appple", "application", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock" }, "bbu", new List<string>());
            System.Console.WriteLine("ok 921 HEP_OK_TOKEN");
            Check(922, new List<string> { "maplp" }, "suhowneydewpefhghrman", new List<string>());
            System.Console.WriteLine("ok 922 HEP_OK_TOKEN");
            Check(977, new List<string> { "apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "cocofghh", "lemon" }, "ambulance", new List<string>());
            System.Console.WriteLine("ok 977 HEP_OK_TOKEN");
            Check(987, new List<string> { "qwerty", "asdfgh", "\u7535a\u8bdda", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH" }, "qbatmanwne", new List<string>());
            System.Console.WriteLine("ok 987 HEP_OK_TOKEN");
            Check(997, new List<string> { "123", "fabric", "ab1c", "_abc", "abc_", "ab1", "1abc" }, "aqwecherry", new List<string>());
            System.Console.WriteLine("ok 997 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Chunk0003.Run();
        Chunk0004.Run();
        Console.WriteLine("OK");
    }
}
