require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, strings, substring, expected)
    got = filter_by_substring(strings, substring)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [], "john", [])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"], "xxx", ["xxx", "xxxAAA", "xxx"])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, ["xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx"], "xx", ["xxx", "aaaxxy", "xxxAAA", "xxx"])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["grunt", "trumpet", "prune", "gruesome"], "run", ["grunt", "prune"])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["banana", "apple", "kiwi", "peach"], "a", ["banana", "apple", "peach"])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["hello", "world", "python", "numpy", "pandas"], "py", ["python", "numpy"])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, [], "", [])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, ["abc", "bcd", "cbd", "dbc", "cda"], "bc", ["abc", "bcd", "dbc"])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["a", "ab", "abc", "abcd", "abcde", "bcde", "cde"], "cd", ["abcd", "abcde", "bcde", "cde"])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, ["123", "456", "789", "101112"], "12", ["123", "101112"])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["cat", "dog", "elephant", "rhinoceros", "seagull"], "e", ["elephant", "rhinoceros", "seagull"])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification"])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["moon", "stars", "sun", "planets"], "s", ["stars", "sun", "planets"])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["earth", "mars", "jupiter", "saturn", "uranus"], "s", ["mars", "saturn", "uranus"])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["hello", "world", "python", "numpy", "pandas", "numpy"], "py", ["python", "numpy", "numpy"])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, ["hello", "world", "python", "numpy", "pandas"], "antidisestablishmentarianismpy", [])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"], "ili12", [])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, ["supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, ["supercalifragilisticexpialidocious", "sun", "floccinaucinihilipilificatioearthn"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilificatioearthn"])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, ["123", "456", "789", "101112"], "122", [])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, ["supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification"])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda"], "bc", ["abc", "bcd", "dbc"])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, ["earth", "mars", "jupiter", "saturn", "uranus"], "numpuranusys", [])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ["supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, ["hello", "world", "python", "numpy", "pandas"], "antidisestablishmentariasaturnnismpy", [])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, ["supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"], "ili", ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"], "floccinaucinihilipilificatioearthn", [])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["hello", "world", "python", "numpy", "s"], "antidisestablishmentariasaturnnismpy", [])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, ["hello", "world", "python", "numpy"], "antidisestablishmentarianismpy", [])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, ["antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"], "ili", ["floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ["hello", "world", "python", "numpy", "pandas", "numpy"], "antidisestablishmentarianismpy", [])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd"], "bbc", [])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd", "cfloaccinaucinihilipilificatilinionda"], "bbc", [])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, ["123", "456", "789", "101112", "456"], "12", ["123", "101112"])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "an", ["San Francisco"])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "ox", ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs"])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ["The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"], "fish", ["One fish two fish", "Red fish blue fish"])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"], "he", ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "equal.", ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ["abcdefg"], "", ["abcdefg"])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ["abc(d)e", "ba%cd", "cde", "array", "12345"], "(d)", ["abc(d)e"])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ["wsrefgtrh", "zxyvtru", "asxwaqzx", "kjbncxz"], "tr", ["wsrefgtrh", "zxyvtru"])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"], " ", ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "], " ", ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "an", ["San Francisco"])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "York", ["New York City"])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstitutionx", [])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "created", [])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, ["Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "creeated", [])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, ["abcdefg"], "universally", [])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "creataed", [])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""], "equal.", ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "ordain", ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["abcdefg", "abcdefg"], "universally", [])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nan", [])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ["Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nan", [])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, ["Washington", "The cat in the hat", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nation,", [])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nabc(d)e", [])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ["abcdeits"], "universally", [])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "equ", ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ["abcdefg", "abcdefg"], "upromoteniversally", [])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, ["The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"], "ffis", [])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, ["Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"], "nabc(d)e", [])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ["abcdefg", "abcdefg", "abcdefg"], "universally", [])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstituti", [])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["Washington", "New York Ciity", "The cat in the hat", "New York City", "Boston", "Los Angeles", "Miami", "Washington"], "nation,", [])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, ["Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "created", [])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "want", [])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "ox", ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ["The q uick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstitutionx", [])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, ["The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstitutionx", [])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, [], "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", [])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "forth", "Jackdaws love my big sphinx of quartz"], "ox", ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ["Washington", "New York City", "Los Angeles", "San Francisco", "zebras", "Washington"], "nabc(d)e", [])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""], "eaqual.", [])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, [], "universally", [])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"], "want", [])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "New York Citywant", [])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, [], "Star", [])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "universally"], "he", ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, ["Washington", "cRedemptionread", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nation,", [])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, ["abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"], "universally", [])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "New York Citywan", [])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ["Washington", "New York City", "nWashington", "Los Angeles", "San Francisco", "zebras", "Washington"], "nabc(d)e", [])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ["abcdeits"], "fortune,", [])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, ["B\"Weoston", "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "York", ["New York City"])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ["abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"], "box", [])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ["peoplbige", "abcdefg", "abcdefg"], "universally", [])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "for", ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, ["Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Jackdaws love my big sphinx of quartz"], "createdd", [])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "Citywan", [])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"], "nation", [])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, ["Washington", "DC", "New York City", "ton", "Boston", "Los Angeles", "San Francisco", "Miami"], "York", ["New York City"])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "tthese", [])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, ["The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstitStar Warsutionx", [])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ["Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"], "nab(((The Dark Knightdthese)cc(d)e", [])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ["Washington", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"], "nabc(d)e", [])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ["Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"], "nabc(d)e", [])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, ["an", "abcdeits"], "universally", [])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"], " l.", [])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "City", [])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["th"], "(((The Dark Knightdtmeaninghese)", [])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["abcdefg", "abcdefg", "abcdefg"], "univerhavely", [])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""], "Star Wars", [])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["daft", "UEZ", "(((The Dark Knightdthese)", "of", "New York Ciitypcerfefct"], "RRed fish blue fish", [])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "The quick b over the lazy dog", [])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"], "oxx", [])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "To be or not to be, that is the question."], "ordain", ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"], "daft", [])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ["Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Redemption"], "created", [])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ["Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"], "nann", [])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Pack my box with five dozen liquor jugs"], "createt", [])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, ["Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"], "nabc)e", [])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["The Shawshank Redemption", "The Godfather", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"], "he", ["The Shawshank Redemption", "The Godfather", "The Lord of the Rings"])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "quiickox", [])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"], "propmtr", [])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ["The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "oConstittutionx", [])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["Thee quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"], "oxxNew York Citywan", [])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, [], "abc", [])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, [], "substring", [])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ["", "", ""], "substring", [])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["substring", "substring", "substring"], "substring", ["substring", "substring", "substring"])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ["string", "bingo", "frost", "parka"], "substring", [])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ["", "", ""], "", ["", "", ""])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["", "a", "", "b"], "", ["", "a", "", "b"])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, [""], "", [""])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, ["abc", "bcd", "cde", "def"], "a", ["abc"])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ["The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"], "he", ["The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, ["abcdefg"], "form", [])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, [], "Green", [])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"], "tranquility,ox", [])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["abcdefg"], "fom", [])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "liberty", [])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, ["The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"], "h", ["The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, ["abcdefg", "abcdefg"], "m", [])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, ["fom", "abcdefg"], "fom", ["fom"])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "eqal.", [])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, ["abcdbefg"], "form", [])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, ["abbcdefg", "fom", "abcdefg"], "fom", ["fom"])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"], "he", ["The Shawshank Redemption", "The Godfather", "The Dark Knight"])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "libertequal.y", [])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"], "Angeles", [])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"], "an", ["San Francisco"])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, ["The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"], "h", ["The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["Washington", "DC", "New York City", "Boston", "San Francisco", "Miami"], "libertequal.y", [])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["abcdefg"], "fofm", [])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"], "aan", [])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"], "hhe", [])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, ["abbcdefg", "fom", "abcdefg", "abbcdefg"], "fom", ["fom"])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, ["abcdefg", "abcdefg"], "To be or not to be, that is the question.", [])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"], "h", ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, ["osafortune,cknowlledged,p", "abcdefg", "abcdefg"], "fom", [])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"], "he", ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings"])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["abc(d)e", "ba%cd", "cde", "array", "12345"], "dozen", [])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, ["The Godfather", "The Dark Knight", "DCt", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"], "h", ["The Godfather", "The Dark Knight", "The Lord of the Rings"])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["osafortune,cknowlledged,p", "abcdefg"], "fom", [])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["wsrefgtrh", "zxyvtru", "asxwaqzx", "zxyvtConstitutionru", "kjbncxz"], "tr", ["wsrefgtrh", "zxyvtru"])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["kQEHdzw", "for", "asxwaqzx", "  The Lord of the Rings   ", "Mi", "its", "kZWuN"], "Green", [])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, ["abc(d)e", "ba%cd", "cde", "array", "12345", "12345"], "Saabc(d)en", [])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, ["abc(d)e", "ba%cd", "cde", "array", "dog"], "doquartuzzen", [])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"], "hhate", [])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"], "an", ["San Francisco"])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, ["abcdefg"], "rtr", [])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, ["The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"], "h", ["The Dark Knight", "The Lord of the Rings"])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"], "ourselvesh", [])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"], "aan", [])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "eqal.osacknsowlledged,phinxx", [])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"], "an", ["San Francisco"])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om", "abcdefg"], "fom", [])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."], "eqal.", [])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "nan", [])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"], "Guoxxplibertequal.yan", [])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, [], "form", [])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "tranquility,oxunion,doquartuzzen", [])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, ["Washington", "DC", "New York CitYy", "Boston", "Los Angeles", "San Francisco", "Miami"], "liberty", [])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, ["abcdefg", "abcdefg"], "To be or not to be,  that is the question.", [])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, ["The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "pyeathesersrity,", "Forrest Gump", "union,"], "h", ["The Godfather", "The Dark Knight", "The Lord of the Rings", "pyeathesersrity,"])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"], "hhatethThe", [])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, ["The Shawshank Redemption", "To be or not to be, that is the quesetion. Godfather", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"], "hhatetmyhThe", [])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["osafortune,cknowlledged,p", "abcdefg", "orm", "abcdefg"], "fom", [])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"], "tranquility,oxunion,doquartuzLoszen", [])
    puts "ok 181 HEP_OK_TOKEN"
  end
end
