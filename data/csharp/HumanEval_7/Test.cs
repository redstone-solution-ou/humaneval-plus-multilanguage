public static class Test
{
        static string Show(List<string> items)
        {
            return items is null
                ? "null"
                : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
        }

        public static void Check(int c, List<string> strings, string substring, List<string> expected)
        {
            List<string> result = Solution.FilterBySubstring(strings, substring);
            if (result is null || !result.SequenceEqual(expected, StringComparer.Ordinal))
            {
                throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
            }
        }

    static class Chunk0000
    {
        public static void Run()
        {
            Test.Check(0, new List<string>(), "john", new List<string>());
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Test.Check(1, new List<string> { "xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx" }, "xxx", new List<string> { "xxx", "xxxAAA", "xxx" });
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Test.Check(2, new List<string> { "xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx" }, "xx", new List<string> { "xxx", "aaaxxy", "xxxAAA", "xxx" });
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Test.Check(3, new List<string> { "grunt", "trumpet", "prune", "gruesome" }, "run", new List<string> { "grunt", "prune" });
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Test.Check(4, new List<string> { "banana", "apple", "kiwi", "peach" }, "a", new List<string> { "banana", "apple", "peach" });
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Test.Check(5, new List<string> { "hello", "world", "python", "numpy", "pandas" }, "py", new List<string> { "python", "numpy" });
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Test.Check(6, new List<string>(), "", new List<string>());
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Test.Check(7, new List<string> { "abc", "bcd", "cbd", "dbc", "cda" }, "bc", new List<string> { "abc", "bcd", "dbc" });
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Test.Check(8, new List<string> { "a", "ab", "abc", "abcd", "abcde", "bcde", "cde" }, "cd", new List<string> { "abcd", "abcde", "bcde", "cde" });
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Test.Check(9, new List<string> { "123", "456", "789", "101112" }, "12", new List<string> { "123", "101112" });
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Test.Check(10, new List<string> { "cat", "dog", "elephant", "rhinoceros", "seagull" }, "e", new List<string> { "elephant", "rhinoceros", "seagull" });
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Test.Check(11, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification" });
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Test.Check(12, new List<string> { "moon", "stars", "sun", "planets" }, "s", new List<string> { "stars", "sun", "planets" });
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Test.Check(13, new List<string> { "earth", "mars", "jupiter", "saturn", "uranus" }, "s", new List<string> { "mars", "saturn", "uranus" });
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Test.Check(14, new List<string> { "hello", "world", "python", "numpy", "pandas", "numpy" }, "py", new List<string> { "python", "numpy", "numpy" });
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Test.Check(15, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion" });
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Test.Check(16, new List<string> { "hello", "world", "python", "numpy", "pandas" }, "antidisestablishmentarianismpy", new List<string>());
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Test.Check(17, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion" }, "ili12", new List<string>());
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Test.Check(18, new List<string> { "supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion" });
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Test.Check(19, new List<string> { "supercalifragilisticexpialidocious", "sun", "floccinaucinihilipilificatioearthn" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilificatioearthn" });
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Test.Check(20, new List<string> { "123", "456", "789", "101112" }, "122", new List<string>());
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Test.Check(21, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification" });
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Test.Check(22, new List<string> { "abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda" }, "bc", new List<string> { "abc", "bcd", "dbc" });
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Test.Check(23, new List<string> { "earth", "mars", "jupiter", "saturn", "uranus" }, "numpuranusys", new List<string>());
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Test.Check(24, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification", "supercalifragilisticexpialidocious" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification", "supercalifragilisticexpialidocious" });
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Test.Check(25, new List<string> { "hello", "world", "python", "numpy", "pandas" }, "antidisestablishmentariasaturnnismpy", new List<string>());
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Test.Check(26, new List<string> { "supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation" }, "ili", new List<string> { "supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation" });
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Test.Check(27, new List<string> { "supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion" }, "floccinaucinihilipilificatioearthn", new List<string>());
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Test.Check(28, new List<string> { "hello", "world", "python", "numpy", "s" }, "antidisestablishmentariasaturnnismpy", new List<string>());
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Test.Check(29, new List<string> { "hello", "world", "python", "numpy" }, "antidisestablishmentarianismpy", new List<string>());
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Test.Check(30, new List<string> { "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion" }, "ili", new List<string> { "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion" });
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Test.Check(31, new List<string> { "hello", "world", "python", "numpy", "pandas", "numpy" }, "antidisestablishmentarianismpy", new List<string>());
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Test.Check(32, new List<string> { "abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd" }, "bbc", new List<string>());
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Test.Check(33, new List<string> { "abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd", "cfloaccinaucinihilipilificatilinionda" }, "bbc", new List<string>());
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Test.Check(34, new List<string> { "123", "456", "789", "101112", "456" }, "12", new List<string> { "123", "101112" });
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Test.Check(35, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "an", new List<string> { "San Francisco" });
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Test.Check(36, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "ox", new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs" });
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Test.Check(37, new List<string> { "The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish" }, "fish", new List<string> { "One fish two fish", "Red fish blue fish" });
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Test.Check(38, new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump" }, "he", new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Test.Check(39, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "equal.", new List<string> { "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." });
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Test.Check(40, new List<string> { "abcdefg" }, "", new List<string> { "abcdefg" });
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Test.Check(41, new List<string> { "abc(d)e", "ba%cd", "cde", "array", "12345" }, "(d)", new List<string> { "abc(d)e" });
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Test.Check(42, new List<string> { "wsrefgtrh", "zxyvtru", "asxwaqzx", "kjbncxz" }, "tr", new List<string> { "wsrefgtrh", "zxyvtru" });
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Test.Check(43, new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump" }, " ", new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump" });
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Test.Check(44, new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     " }, " ", new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     " });
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Test.Check(45, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "an", new List<string> { "San Francisco" });
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Test.Check(46, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "York", new List<string> { "New York City" });
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Test.Check(47, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstitutionx", new List<string>());
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Test.Check(48, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "created", new List<string>());
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Test.Check(49, new List<string> { "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "creeated", new List<string>());
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Test.Check(50, new List<string> { "abcdefg" }, "universally", new List<string>());
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Test.Check(51, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "creataed", new List<string>());
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Test.Check(52, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"" }, "equal.", new List<string> { "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"" });
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Test.Check(53, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "ordain", new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America." });
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Test.Check(54, new List<string> { "abcdefg", "abcdefg" }, "universally", new List<string>());
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Test.Check(55, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nan", new List<string>());
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Test.Check(56, new List<string> { "Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nan", new List<string>());
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Test.Check(57, new List<string> { "Washington", "The cat in the hat", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nation,", new List<string>());
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Test.Check(58, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Test.Check(59, new List<string> { "abcdeits" }, "universally", new List<string>());
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Test.Check(60, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "equ", new List<string> { "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." });
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Test.Check(61, new List<string> { "abcdefg", "abcdefg" }, "upromoteniversally", new List<string>());
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Test.Check(62, new List<string> { "The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish" }, "ffis", new List<string>());
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Test.Check(63, new List<string> { "Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Test.Check(64, new List<string> { "abcdefg", "abcdefg", "abcdefg" }, "universally", new List<string>());
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
            Test.Check(65, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstituti", new List<string>());
            System.Console.WriteLine("ok 65 HEP_OK_TOKEN");
            Test.Check(66, new List<string> { "Washington", "New York Ciity", "The cat in the hat", "New York City", "Boston", "Los Angeles", "Miami", "Washington" }, "nation,", new List<string>());
            System.Console.WriteLine("ok 66 HEP_OK_TOKEN");
            Test.Check(67, new List<string> { "Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "created", new List<string>());
            System.Console.WriteLine("ok 67 HEP_OK_TOKEN");
            Test.Check(68, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "want", new List<string>());
            System.Console.WriteLine("ok 68 HEP_OK_TOKEN");
            Test.Check(69, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "ox", new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs" });
            System.Console.WriteLine("ok 69 HEP_OK_TOKEN");
            Test.Check(70, new List<string> { "The q uick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstitutionx", new List<string>());
            System.Console.WriteLine("ok 70 HEP_OK_TOKEN");
            Test.Check(71, new List<string> { "The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstitutionx", new List<string>());
            System.Console.WriteLine("ok 71 HEP_OK_TOKEN");
            Test.Check(72, new List<string>(), "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", new List<string>());
            System.Console.WriteLine("ok 72 HEP_OK_TOKEN");
            Test.Check(73, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "forth", "Jackdaws love my big sphinx of quartz" }, "ox", new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs" });
            System.Console.WriteLine("ok 73 HEP_OK_TOKEN");
            Test.Check(74, new List<string> { "Washington", "New York City", "Los Angeles", "San Francisco", "zebras", "Washington" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 74 HEP_OK_TOKEN");
            Test.Check(75, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"" }, "eaqual.", new List<string>());
            System.Console.WriteLine("ok 75 HEP_OK_TOKEN");
            Test.Check(76, new List<string>(), "universally", new List<string>());
            System.Console.WriteLine("ok 76 HEP_OK_TOKEN");
            Test.Check(77, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami" }, "want", new List<string>());
            System.Console.WriteLine("ok 77 HEP_OK_TOKEN");
            Test.Check(78, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "New York Citywant", new List<string>());
            System.Console.WriteLine("ok 78 HEP_OK_TOKEN");
            Test.Check(79, new List<string>(), "Star", new List<string>());
            System.Console.WriteLine("ok 79 HEP_OK_TOKEN");
            Test.Check(80, new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "universally" }, "he", new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 80 HEP_OK_TOKEN");
            Test.Check(81, new List<string> { "Washington", "cRedemptionread", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nation,", new List<string>());
            System.Console.WriteLine("ok 81 HEP_OK_TOKEN");
            Test.Check(82, new List<string> { "abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg" }, "universally", new List<string>());
            System.Console.WriteLine("ok 82 HEP_OK_TOKEN");
            Test.Check(83, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "New York Citywan", new List<string>());
            System.Console.WriteLine("ok 83 HEP_OK_TOKEN");
            Test.Check(84, new List<string> { "Washington", "New York City", "nWashington", "Los Angeles", "San Francisco", "zebras", "Washington" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 84 HEP_OK_TOKEN");
            Test.Check(85, new List<string> { "abcdeits" }, "fortune,", new List<string>());
            System.Console.WriteLine("ok 85 HEP_OK_TOKEN");
            Test.Check(86, new List<string> { "B\"Weoston", "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "York", new List<string> { "New York City" });
            System.Console.WriteLine("ok 86 HEP_OK_TOKEN");
            Test.Check(87, new List<string> { "abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg" }, "box", new List<string>());
            System.Console.WriteLine("ok 87 HEP_OK_TOKEN");
            Test.Check(88, new List<string> { "peoplbige", "abcdefg", "abcdefg" }, "universally", new List<string>());
            System.Console.WriteLine("ok 88 HEP_OK_TOKEN");
            Test.Check(89, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "for", new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." });
            System.Console.WriteLine("ok 89 HEP_OK_TOKEN");
            Test.Check(90, new List<string> { "Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Jackdaws love my big sphinx of quartz" }, "createdd", new List<string>());
            System.Console.WriteLine("ok 90 HEP_OK_TOKEN");
            Test.Check(91, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "Citywan", new List<string>());
            System.Console.WriteLine("ok 91 HEP_OK_TOKEN");
            Test.Check(92, new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump" }, "nation", new List<string>());
            System.Console.WriteLine("ok 92 HEP_OK_TOKEN");
            Test.Check(93, new List<string> { "Washington", "DC", "New York City", "ton", "Boston", "Los Angeles", "San Francisco", "Miami" }, "York", new List<string> { "New York City" });
            System.Console.WriteLine("ok 93 HEP_OK_TOKEN");
            Test.Check(94, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "tthese", new List<string>());
            System.Console.WriteLine("ok 94 HEP_OK_TOKEN");
            Test.Check(95, new List<string> { "The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstitStar Warsutionx", new List<string>());
            System.Console.WriteLine("ok 95 HEP_OK_TOKEN");
            Test.Check(96, new List<string> { "Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nab(((The Dark Knightdthese)cc(d)e", new List<string>());
            System.Console.WriteLine("ok 96 HEP_OK_TOKEN");
            Test.Check(97, new List<string> { "Washington", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 97 HEP_OK_TOKEN");
            Test.Check(98, new List<string> { "Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty" }, "nabc(d)e", new List<string>());
            System.Console.WriteLine("ok 98 HEP_OK_TOKEN");
            Test.Check(99, new List<string> { "an", "abcdeits" }, "universally", new List<string>());
            System.Console.WriteLine("ok 99 HEP_OK_TOKEN");
        }
    }

    static class Chunk0002
    {
        public static void Run()
        {
            Test.Check(100, new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump" }, " l.", new List<string>());
            System.Console.WriteLine("ok 100 HEP_OK_TOKEN");
            Test.Check(101, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "City", new List<string>());
            System.Console.WriteLine("ok 101 HEP_OK_TOKEN");
            Test.Check(102, new List<string> { "th" }, "(((The Dark Knightdtmeaninghese)", new List<string>());
            System.Console.WriteLine("ok 102 HEP_OK_TOKEN");
            Test.Check(103, new List<string> { "abcdefg", "abcdefg", "abcdefg" }, "univerhavely", new List<string>());
            System.Console.WriteLine("ok 103 HEP_OK_TOKEN");
            Test.Check(104, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"" }, "Star Wars", new List<string>());
            System.Console.WriteLine("ok 104 HEP_OK_TOKEN");
            Test.Check(105, new List<string> { "daft", "UEZ", "(((The Dark Knightdthese)", "of", "New York Ciitypcerfefct" }, "RRed fish blue fish", new List<string>());
            System.Console.WriteLine("ok 105 HEP_OK_TOKEN");
            Test.Check(106, new List<string> { "Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "The quick b over the lazy dog", new List<string>());
            System.Console.WriteLine("ok 106 HEP_OK_TOKEN");
            Test.Check(107, new List<string> { "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog" }, "oxx", new List<string>());
            System.Console.WriteLine("ok 107 HEP_OK_TOKEN");
            Test.Check(108, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "To be or not to be, that is the question." }, "ordain", new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America." });
            System.Console.WriteLine("ok 108 HEP_OK_TOKEN");
            Test.Check(109, new List<string> { "Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami" }, "daft", new List<string>());
            System.Console.WriteLine("ok 109 HEP_OK_TOKEN");
            Test.Check(110, new List<string> { "Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Redemption" }, "created", new List<string>());
            System.Console.WriteLine("ok 110 HEP_OK_TOKEN");
            Test.Check(111, new List<string> { "Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington" }, "nann", new List<string>());
            System.Console.WriteLine("ok 111 HEP_OK_TOKEN");
            Test.Check(112, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Pack my box with five dozen liquor jugs" }, "createt", new List<string>());
            System.Console.WriteLine("ok 112 HEP_OK_TOKEN");
            Test.Check(113, new List<string> { "Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty" }, "nabc)e", new List<string>());
            System.Console.WriteLine("ok 113 HEP_OK_TOKEN");
            Test.Check(114, new List<string> { "The Shawshank Redemption", "The Godfather", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump" }, "he", new List<string> { "The Shawshank Redemption", "The Godfather", "The Lord of the Rings" });
            System.Console.WriteLine("ok 114 HEP_OK_TOKEN");
            Test.Check(115, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "quiickox", new List<string>());
            System.Console.WriteLine("ok 115 HEP_OK_TOKEN");
            Test.Check(116, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz" }, "propmtr", new List<string>());
            System.Console.WriteLine("ok 116 HEP_OK_TOKEN");
            Test.Check(117, new List<string> { "The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "oConstittutionx", new List<string>());
            System.Console.WriteLine("ok 117 HEP_OK_TOKEN");
            Test.Check(118, new List<string> { "Thee quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog" }, "oxxNew York Citywan", new List<string>());
            System.Console.WriteLine("ok 118 HEP_OK_TOKEN");
            Test.Check(119, new List<string>(), "abc", new List<string>());
            System.Console.WriteLine("ok 119 HEP_OK_TOKEN");
            Test.Check(120, new List<string>(), "substring", new List<string>());
            System.Console.WriteLine("ok 120 HEP_OK_TOKEN");
            Test.Check(121, new List<string> { "", "", "" }, "substring", new List<string>());
            System.Console.WriteLine("ok 121 HEP_OK_TOKEN");
            Test.Check(122, new List<string> { "substring", "substring", "substring" }, "substring", new List<string> { "substring", "substring", "substring" });
            System.Console.WriteLine("ok 122 HEP_OK_TOKEN");
            Test.Check(123, new List<string> { "string", "bingo", "frost", "parka" }, "substring", new List<string>());
            System.Console.WriteLine("ok 123 HEP_OK_TOKEN");
            Test.Check(124, new List<string> { "", "", "" }, "", new List<string> { "", "", "" });
            System.Console.WriteLine("ok 124 HEP_OK_TOKEN");
            Test.Check(125, new List<string> { "", "a", "", "b" }, "", new List<string> { "", "a", "", "b" });
            System.Console.WriteLine("ok 125 HEP_OK_TOKEN");
            Test.Check(126, new List<string> { "" }, "", new List<string> { "" });
            System.Console.WriteLine("ok 126 HEP_OK_TOKEN");
            Test.Check(127, new List<string> { "abc", "bcd", "cde", "def" }, "a", new List<string> { "abc" });
            System.Console.WriteLine("ok 127 HEP_OK_TOKEN");
            Test.Check(128, new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump" }, "he", new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 128 HEP_OK_TOKEN");
            Test.Check(129, new List<string> { "abcdefg" }, "form", new List<string>());
            System.Console.WriteLine("ok 129 HEP_OK_TOKEN");
            Test.Check(130, new List<string>(), "Green", new List<string>());
            System.Console.WriteLine("ok 130 HEP_OK_TOKEN");
            Test.Check(131, new List<string> { "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz" }, "tranquility,ox", new List<string>());
            System.Console.WriteLine("ok 131 HEP_OK_TOKEN");
            Test.Check(132, new List<string> { "abcdefg" }, "fom", new List<string>());
            System.Console.WriteLine("ok 132 HEP_OK_TOKEN");
            Test.Check(133, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "liberty", new List<string>());
            System.Console.WriteLine("ok 133 HEP_OK_TOKEN");
            Test.Check(134, new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union," }, "h", new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 134 HEP_OK_TOKEN");
            Test.Check(135, new List<string> { "abcdefg", "abcdefg" }, "m", new List<string>());
            System.Console.WriteLine("ok 135 HEP_OK_TOKEN");
            Test.Check(136, new List<string> { "fom", "abcdefg" }, "fom", new List<string> { "fom" });
            System.Console.WriteLine("ok 136 HEP_OK_TOKEN");
            Test.Check(137, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "eqal.", new List<string>());
            System.Console.WriteLine("ok 137 HEP_OK_TOKEN");
            Test.Check(138, new List<string> { "abcdbefg" }, "form", new List<string>());
            System.Console.WriteLine("ok 138 HEP_OK_TOKEN");
            Test.Check(139, new List<string> { "abbcdefg", "fom", "abcdefg" }, "fom", new List<string> { "fom" });
            System.Console.WriteLine("ok 139 HEP_OK_TOKEN");
            Test.Check(140, new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump" }, "he", new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight" });
            System.Console.WriteLine("ok 140 HEP_OK_TOKEN");
            Test.Check(141, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "libertequal.y", new List<string>());
            System.Console.WriteLine("ok 141 HEP_OK_TOKEN");
            Test.Check(142, new List<string> { "The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump" }, "Angeles", new List<string>());
            System.Console.WriteLine("ok 142 HEP_OK_TOKEN");
            Test.Check(143, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City" }, "an", new List<string> { "San Francisco" });
            System.Console.WriteLine("ok 143 HEP_OK_TOKEN");
            Test.Check(144, new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump" }, "h", new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 144 HEP_OK_TOKEN");
            Test.Check(145, new List<string> { "Washington", "DC", "New York City", "Boston", "San Francisco", "Miami" }, "libertequal.y", new List<string>());
            System.Console.WriteLine("ok 145 HEP_OK_TOKEN");
            Test.Check(146, new List<string> { "abcdefg" }, "fofm", new List<string>());
            System.Console.WriteLine("ok 146 HEP_OK_TOKEN");
            Test.Check(147, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City" }, "aan", new List<string>());
            System.Console.WriteLine("ok 147 HEP_OK_TOKEN");
            Test.Check(148, new List<string> { "The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump" }, "hhe", new List<string>());
            System.Console.WriteLine("ok 148 HEP_OK_TOKEN");
            Test.Check(149, new List<string> { "abbcdefg", "fom", "abcdefg", "abbcdefg" }, "fom", new List<string> { "fom" });
            System.Console.WriteLine("ok 149 HEP_OK_TOKEN");
        }
    }

    static class Chunk0003
    {
        public static void Run()
        {
            Test.Check(150, new List<string> { "abcdefg", "abcdefg" }, "To be or not to be, that is the question.", new List<string>());
            System.Console.WriteLine("ok 150 HEP_OK_TOKEN");
            Test.Check(151, new List<string> { "The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union," }, "h", new List<string> { "The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 151 HEP_OK_TOKEN");
            Test.Check(152, new List<string> { "osafortune,cknowlledged,p", "abcdefg", "abcdefg" }, "fom", new List<string>());
            System.Console.WriteLine("ok 152 HEP_OK_TOKEN");
            Test.Check(153, new List<string> { "The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump" }, "he", new List<string> { "The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 153 HEP_OK_TOKEN");
            Test.Check(154, new List<string> { "abc(d)e", "ba%cd", "cde", "array", "12345" }, "dozen", new List<string>());
            System.Console.WriteLine("ok 154 HEP_OK_TOKEN");
            Test.Check(155, new List<string> { "The Godfather", "The Dark Knight", "DCt", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union," }, "h", new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 155 HEP_OK_TOKEN");
            Test.Check(156, new List<string> { "osafortune,cknowlledged,p", "abcdefg" }, "fom", new List<string>());
            System.Console.WriteLine("ok 156 HEP_OK_TOKEN");
            Test.Check(157, new List<string> { "wsrefgtrh", "zxyvtru", "asxwaqzx", "zxyvtConstitutionru", "kjbncxz" }, "tr", new List<string> { "wsrefgtrh", "zxyvtru" });
            System.Console.WriteLine("ok 157 HEP_OK_TOKEN");
            Test.Check(158, new List<string> { "kQEHdzw", "for", "asxwaqzx", "  The Lord of the Rings   ", "Mi", "its", "kZWuN" }, "Green", new List<string>());
            System.Console.WriteLine("ok 158 HEP_OK_TOKEN");
            Test.Check(159, new List<string> { "abc(d)e", "ba%cd", "cde", "array", "12345", "12345" }, "Saabc(d)en", new List<string>());
            System.Console.WriteLine("ok 159 HEP_OK_TOKEN");
            Test.Check(160, new List<string> { "abc(d)e", "ba%cd", "cde", "array", "dog" }, "doquartuzzen", new List<string>());
            System.Console.WriteLine("ok 160 HEP_OK_TOKEN");
            Test.Check(161, new List<string> { "The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump" }, "hhate", new List<string>());
            System.Console.WriteLine("ok 161 HEP_OK_TOKEN");
            Test.Check(162, new List<string> { "Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City" }, "an", new List<string> { "San Francisco" });
            System.Console.WriteLine("ok 162 HEP_OK_TOKEN");
            Test.Check(163, new List<string> { "abcdefg" }, "rtr", new List<string>());
            System.Console.WriteLine("ok 163 HEP_OK_TOKEN");
            Test.Check(164, new List<string> { "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union," }, "h", new List<string> { "The Dark Knight", "The Lord of the Rings" });
            System.Console.WriteLine("ok 164 HEP_OK_TOKEN");
            Test.Check(165, new List<string> { "The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union," }, "ourselvesh", new List<string>());
            System.Console.WriteLine("ok 165 HEP_OK_TOKEN");
            Test.Check(166, new List<string> { "Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City" }, "aan", new List<string>());
            System.Console.WriteLine("ok 166 HEP_OK_TOKEN");
            Test.Check(167, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "eqal.osacknsowlledged,phinxx", new List<string>());
            System.Console.WriteLine("ok 167 HEP_OK_TOKEN");
            Test.Check(168, new List<string> { "Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City" }, "an", new List<string> { "San Francisco" });
            System.Console.WriteLine("ok 168 HEP_OK_TOKEN");
            Test.Check(169, new List<string> { "fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om", "abcdefg" }, "fom", new List<string>());
            System.Console.WriteLine("ok 169 HEP_OK_TOKEN");
            Test.Check(170, new List<string> { "We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal." }, "eqal.", new List<string>());
            System.Console.WriteLine("ok 170 HEP_OK_TOKEN");
            Test.Check(171, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "nan", new List<string>());
            System.Console.WriteLine("ok 171 HEP_OK_TOKEN");
            Test.Check(172, new List<string> { "Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City" }, "Guoxxplibertequal.yan", new List<string>());
            System.Console.WriteLine("ok 172 HEP_OK_TOKEN");
            Test.Check(173, new List<string>(), "form", new List<string>());
            System.Console.WriteLine("ok 173 HEP_OK_TOKEN");
            Test.Check(174, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "tranquility,oxunion,doquartuzzen", new List<string>());
            System.Console.WriteLine("ok 174 HEP_OK_TOKEN");
            Test.Check(175, new List<string> { "Washington", "DC", "New York CitYy", "Boston", "Los Angeles", "San Francisco", "Miami" }, "liberty", new List<string>());
            System.Console.WriteLine("ok 175 HEP_OK_TOKEN");
            Test.Check(176, new List<string> { "abcdefg", "abcdefg" }, "To be or not to be,  that is the question.", new List<string>());
            System.Console.WriteLine("ok 176 HEP_OK_TOKEN");
            Test.Check(177, new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "pyeathesersrity,", "Forrest Gump", "union," }, "h", new List<string> { "The Godfather", "The Dark Knight", "The Lord of the Rings", "pyeathesersrity," });
            System.Console.WriteLine("ok 177 HEP_OK_TOKEN");
            Test.Check(178, new List<string> { "The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump" }, "hhatethThe", new List<string>());
            System.Console.WriteLine("ok 178 HEP_OK_TOKEN");
            Test.Check(179, new List<string> { "The Shawshank Redemption", "To be or not to be, that is the quesetion. Godfather", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump" }, "hhatetmyhThe", new List<string>());
            System.Console.WriteLine("ok 179 HEP_OK_TOKEN");
            Test.Check(180, new List<string> { "osafortune,cknowlledged,p", "abcdefg", "orm", "abcdefg" }, "fom", new List<string>());
            System.Console.WriteLine("ok 180 HEP_OK_TOKEN");
            Test.Check(181, new List<string> { "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami" }, "tranquility,oxunion,doquartuzLoszen", new List<string>());
            System.Console.WriteLine("ok 181 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Chunk0002.Run();
        Chunk0003.Run();
        Console.WriteLine("OK");
    }
}
