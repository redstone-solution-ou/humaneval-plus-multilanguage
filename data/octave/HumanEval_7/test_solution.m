function test_solution()
  chunk_0000();
  chunk_0001();
  chunk_0002();
  chunk_0003();
  disp('OK');
end

function chunk_0000()
  check(0, cell(1, 0), 'john', cell(1, 0));
  printf("ok 0 HEP_OK_TOKEN\n");
  check(1, {'xxx', 'asd', 'xxy', 'john doe', 'xxxAAA', 'xxx'}, 'xxx', {'xxx', 'xxxAAA', 'xxx'});
  printf("ok 1 HEP_OK_TOKEN\n");
  check(2, {'xxx', 'asd', 'aaaxxy', 'john doe', 'xxxAAA', 'xxx'}, 'xx', {'xxx', 'aaaxxy', 'xxxAAA', 'xxx'});
  printf("ok 2 HEP_OK_TOKEN\n");
  check(3, {'grunt', 'trumpet', 'prune', 'gruesome'}, 'run', {'grunt', 'prune'});
  printf("ok 3 HEP_OK_TOKEN\n");
  check(4, {'banana', 'apple', 'kiwi', 'peach'}, 'a', {'banana', 'apple', 'peach'});
  printf("ok 4 HEP_OK_TOKEN\n");
  check(5, {'hello', 'world', 'python', 'numpy', 'pandas'}, 'py', {'python', 'numpy'});
  printf("ok 5 HEP_OK_TOKEN\n");
  check(6, cell(1, 0), '', cell(1, 0));
  printf("ok 6 HEP_OK_TOKEN\n");
  check(7, {'abc', 'bcd', 'cbd', 'dbc', 'cda'}, 'bc', {'abc', 'bcd', 'dbc'});
  printf("ok 7 HEP_OK_TOKEN\n");
  check(8, {'a', 'ab', 'abc', 'abcd', 'abcde', 'bcde', 'cde'}, 'cd', {'abcd', 'abcde', 'bcde', 'cde'});
  printf("ok 8 HEP_OK_TOKEN\n");
  check(9, {'123', '456', '789', '101112'}, '12', {'123', '101112'});
  printf("ok 9 HEP_OK_TOKEN\n");
  check(10, {'cat', 'dog', 'elephant', 'rhinoceros', 'seagull'}, 'e', {'elephant', 'rhinoceros', 'seagull'});
  printf("ok 10 HEP_OK_TOKEN\n");
  check(11, {'supercalifragilisticexpialidocious', 'antidisestablishmentarianism', 'floccinaucinihilipilification'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification'});
  printf("ok 11 HEP_OK_TOKEN\n");
  check(12, {'moon', 'stars', 'sun', 'planets'}, 's', {'stars', 'sun', 'planets'});
  printf("ok 12 HEP_OK_TOKEN\n");
  check(13, {'earth', 'mars', 'jupiter', 'saturn', 'uranus'}, 's', {'mars', 'saturn', 'uranus'});
  printf("ok 13 HEP_OK_TOKEN\n");
  check(14, {'hello', 'world', 'python', 'numpy', 'pandas', 'numpy'}, 'py', {'python', 'numpy', 'numpy'});
  printf("ok 14 HEP_OK_TOKEN\n");
  check(15, {'supercalifragilisticexpialidocious', 'antidisestablishmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion'});
  printf("ok 15 HEP_OK_TOKEN\n");
  check(16, {'hello', 'world', 'python', 'numpy', 'pandas'}, 'antidisestablishmentarianismpy', cell(1, 0));
  printf("ok 16 HEP_OK_TOKEN\n");
  check(17, {'supercalifragilisticexpialidocious', 'antidisestablishmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion'}, 'ili12', cell(1, 0));
  printf("ok 17 HEP_OK_TOKEN\n");
  check(18, {'supercalifragilisticexpialidocious', 'antidisesshmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion'});
  printf("ok 18 HEP_OK_TOKEN\n");
  check(19, {'supercalifragilisticexpialidocious', 'sun', 'floccinaucinihilipilificatioearthn'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilificatioearthn'});
  printf("ok 19 HEP_OK_TOKEN\n");
  check(20, {'123', '456', '789', '101112'}, '122', cell(1, 0));
  printf("ok 20 HEP_OK_TOKEN\n");
  check(21, {'supercalifragilisticexpialidocious', 'antidisestablishementarianism', 'floccinaucinihilipilification'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification'});
  printf("ok 21 HEP_OK_TOKEN\n");
  check(22, {'abc', 'bcd', 'cbd', 'dbc', 'cda', 'cfloccinaucinihilipilificatilinionda'}, 'bc', {'abc', 'bcd', 'dbc'});
  printf("ok 22 HEP_OK_TOKEN\n");
  check(23, {'earth', 'mars', 'jupiter', 'saturn', 'uranus'}, 'numpuranusys', cell(1, 0));
  printf("ok 23 HEP_OK_TOKEN\n");
  check(24, {'supercalifragilisticexpialidocious', 'antidisestablishementarianism', 'floccinaucinihilipilification', 'supercalifragilisticexpialidocious'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification', 'supercalifragilisticexpialidocious'});
  printf("ok 24 HEP_OK_TOKEN\n");
  check(25, {'hello', 'world', 'python', 'numpy', 'pandas'}, 'antidisestablishmentariasaturnnismpy', cell(1, 0));
  printf("ok 25 HEP_OK_TOKEN\n");
  check(26, {'supercalifragilisticexpialidocious', 'antidisesshmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion', 'floccinaucinihilipilifi101112cation'}, 'ili', {'supercalifragilisticexpialidocious', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion', 'floccinaucinihilipilifi101112cation'});
  printf("ok 26 HEP_OK_TOKEN\n");
  check(27, {'supercalifragilisticexpialidocious', 'antidisestablishmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion'}, 'floccinaucinihilipilificatioearthn', cell(1, 0));
  printf("ok 27 HEP_OK_TOKEN\n");
  check(28, {'hello', 'world', 'python', 'numpy', 's'}, 'antidisestablishmentariasaturnnismpy', cell(1, 0));
  printf("ok 28 HEP_OK_TOKEN\n");
  check(29, {'hello', 'world', 'python', 'numpy'}, 'antidisestablishmentarianismpy', cell(1, 0));
  printf("ok 29 HEP_OK_TOKEN\n");
  check(30, {'antidisesshmentarianism', 'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion'}, 'ili', {'floccinaucinihilipilification', 'floccinaucinihilipilificatnion', 'floccinaucinihilipilificatilinion'});
  printf("ok 30 HEP_OK_TOKEN\n");
  check(31, {'hello', 'world', 'python', 'numpy', 'pandas', 'numpy'}, 'antidisestablishmentarianismpy', cell(1, 0));
  printf("ok 31 HEP_OK_TOKEN\n");
  check(32, {'abc', 'bcd', 'cbd', 'dbc', 'cda', 'cfloccinaucinihilipilificatilinionda', 'dcbd'}, 'bbc', cell(1, 0));
  printf("ok 32 HEP_OK_TOKEN\n");
  check(33, {'abc', 'bcd', 'cbd', 'dbc', 'cda', 'cfloccinaucinihilipilificatilinionda', 'dcbd', 'cfloaccinaucinihilipilificatilinionda'}, 'bbc', cell(1, 0));
  printf("ok 33 HEP_OK_TOKEN\n");
  check(34, {'123', '456', '789', '101112', '456'}, '12', {'123', '101112'});
  printf("ok 34 HEP_OK_TOKEN\n");
  check(35, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'an', {'San Francisco'});
  printf("ok 35 HEP_OK_TOKEN\n");
  check(36, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'ox', {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs'});
  printf("ok 36 HEP_OK_TOKEN\n");
  check(37, {'The cat in the hat', 'Green eggs and ham', 'One fish two fish', 'Red fish blue fish'}, 'fish', {'One fish two fish', 'Red fish blue fish'});
  printf("ok 37 HEP_OK_TOKEN\n");
  check(38, {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'Star Wars', 'Inception', 'Forrest Gump'}, 'he', {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 38 HEP_OK_TOKEN\n");
  check(39, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'equal.', {'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'});
  printf("ok 39 HEP_OK_TOKEN\n");
  check(40, {'abcdefg'}, '', {'abcdefg'});
  printf("ok 40 HEP_OK_TOKEN\n");
  check(41, {'abc(d)e', 'ba%cd', 'cde', 'array', '12345'}, '(d)', {'abc(d)e'});
  printf("ok 41 HEP_OK_TOKEN\n");
  check(42, {'wsrefgtrh', 'zxyvtru', 'asxwaqzx', 'kjbncxz'}, 'tr', {'wsrefgtrh', 'zxyvtru'});
  printf("ok 42 HEP_OK_TOKEN\n");
  check(43, {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump'}, ' ', {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump'});
  printf("ok 43 HEP_OK_TOKEN\n");
  check(44, {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump', ' Inception     '}, ' ', {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump', ' Inception     '});
  printf("ok 44 HEP_OK_TOKEN\n");
  check(45, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'an', {'San Francisco'});
  printf("ok 45 HEP_OK_TOKEN\n");
  check(46, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'York', {'New York City'});
  printf("ok 46 HEP_OK_TOKEN\n");
  check(47, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstitutionx', cell(1, 0));
  printf("ok 47 HEP_OK_TOKEN\n");
  check(48, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'created', cell(1, 0));
  printf("ok 48 HEP_OK_TOKEN\n");
  check(49, {'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'creeated', cell(1, 0));
  printf("ok 49 HEP_OK_TOKEN\n");
end

function chunk_0001()
  check(50, {'abcdefg'}, 'universally', cell(1, 0));
  printf("ok 50 HEP_OK_TOKEN\n");
  check(51, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'creataed', cell(1, 0));
  printf("ok 51 HEP_OK_TOKEN\n");
  check(52, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'}, 'equal.', {'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'});
  printf("ok 52 HEP_OK_TOKEN\n");
  check(53, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'ordain', {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.'});
  printf("ok 53 HEP_OK_TOKEN\n");
  check(54, {'abcdefg', 'abcdefg'}, 'universally', cell(1, 0));
  printf("ok 54 HEP_OK_TOKEN\n");
  check(55, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nan', cell(1, 0));
  printf("ok 55 HEP_OK_TOKEN\n");
  check(56, {'Washington', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nan', cell(1, 0));
  printf("ok 56 HEP_OK_TOKEN\n");
  check(57, {'Washington', 'The cat in the hat', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nation,', cell(1, 0));
  printf("ok 57 HEP_OK_TOKEN\n");
  check(58, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nabc(d)e', cell(1, 0));
  printf("ok 58 HEP_OK_TOKEN\n");
  check(59, {'abcdeits'}, 'universally', cell(1, 0));
  printf("ok 59 HEP_OK_TOKEN\n");
  check(60, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'equ', {'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'});
  printf("ok 60 HEP_OK_TOKEN\n");
  check(61, {'abcdefg', 'abcdefg'}, 'upromoteniversally', cell(1, 0));
  printf("ok 61 HEP_OK_TOKEN\n");
  check(62, {'The cat in the hat', 'Green eggs and ham', 'One fish two fish', 'Red fish blue fish'}, 'ffis', cell(1, 0));
  printf("ok 62 HEP_OK_TOKEN\n");
  check(63, {'Washington', 'New York City', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nabc(d)e', cell(1, 0));
  printf("ok 63 HEP_OK_TOKEN\n");
  check(64, {'abcdefg', 'abcdefg', 'abcdefg'}, 'universally', cell(1, 0));
  printf("ok 64 HEP_OK_TOKEN\n");
  check(65, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstituti', cell(1, 0));
  printf("ok 65 HEP_OK_TOKEN\n");
  check(66, {'Washington', 'New York Ciity', 'The cat in the hat', 'New York City', 'Boston', 'Los Angeles', 'Miami', 'Washington'}, 'nation,', cell(1, 0));
  printf("ok 66 HEP_OK_TOKEN\n");
  check(67, {'Pack my box with five dozen liqugor jugs', 'The quick brown fox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'created', cell(1, 0));
  printf("ok 67 HEP_OK_TOKEN\n");
  check(68, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'want', cell(1, 0));
  printf("ok 68 HEP_OK_TOKEN\n");
  check(69, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Pack my box with five dozen lisevenquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'ox', {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Pack my box with five dozen lisevenquor jugs'});
  printf("ok 69 HEP_OK_TOKEN\n");
  check(70, {'The q uick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstitutionx', cell(1, 0));
  printf("ok 70 HEP_OK_TOKEN\n");
  check(71, {'The quick brown fox jumps over the lazy dog', 'San Francisco', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstitutionx', cell(1, 0));
  printf("ok 71 HEP_OK_TOKEN\n");
  check(72, cell(1, 0), 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', cell(1, 0));
  printf("ok 72 HEP_OK_TOKEN\n");
  check(73, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Pack my box with five dozen lisevenquor jugs', 'forth', 'Jackdaws love my big sphinx of quartz'}, 'ox', {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Pack my box with five dozen lisevenquor jugs'});
  printf("ok 73 HEP_OK_TOKEN\n");
  check(74, {'Washington', 'New York City', 'Los Angeles', 'San Francisco', 'zebras', 'Washington'}, 'nabc(d)e', cell(1, 0));
  printf("ok 74 HEP_OK_TOKEN\n");
  check(75, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'}, 'eaqual.', cell(1, 0));
  printf("ok 75 HEP_OK_TOKEN\n");
  check(76, cell(1, 0), 'universally', cell(1, 0));
  printf("ok 76 HEP_OK_TOKEN\n");
  check(77, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington', 'Miami'}, 'want', cell(1, 0));
  printf("ok 77 HEP_OK_TOKEN\n");
  check(78, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'New York Citywant', cell(1, 0));
  printf("ok 78 HEP_OK_TOKEN\n");
  check(79, cell(1, 0), 'Star', cell(1, 0));
  printf("ok 79 HEP_OK_TOKEN\n");
  check(80, {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'Star Wars', 'Inception', 'universally'}, 'he', {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 80 HEP_OK_TOKEN\n");
  check(81, {'Washington', 'cRedemptionread', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nation,', cell(1, 0));
  printf("ok 81 HEP_OK_TOKEN\n");
  check(82, {'abcgdefg', 'aasxwaqzxbcdefg', 'want', 'abcdefg', 'abcdefg', 'abcdefg'}, 'universally', cell(1, 0));
  printf("ok 82 HEP_OK_TOKEN\n");
  check(83, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'New York Citywan', cell(1, 0));
  printf("ok 83 HEP_OK_TOKEN\n");
  check(84, {'Washington', 'New York City', 'nWashington', 'Los Angeles', 'San Francisco', 'zebras', 'Washington'}, 'nabc(d)e', cell(1, 0));
  printf("ok 84 HEP_OK_TOKEN\n");
  check(85, {'abcdeits'}, 'fortune,', cell(1, 0));
  printf("ok 85 HEP_OK_TOKEN\n");
  check(86, {'B"Weoston', 'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'York', {'New York City'});
  printf("ok 86 HEP_OK_TOKEN\n");
  check(87, {'abcgdefg', 'aasxwaqzxbcdefg', 'want', 'abcdefg', 'abcdefg', 'abcdefg'}, 'box', cell(1, 0));
  printf("ok 87 HEP_OK_TOKEN\n");
  check(88, {'peoplbige', 'abcdefg', 'abcdefg'}, 'universally', cell(1, 0));
  printf("ok 88 HEP_OK_TOKEN\n");
  check(89, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'for', {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'});
  printf("ok 89 HEP_OK_TOKEN\n");
  check(90, {'Pack my box with five dozen liqugor jugs', 'The quick brown fkjbncxzox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz', 'Jackdaws love my big sphinx of quartz'}, 'createdd', cell(1, 0));
  printf("ok 90 HEP_OK_TOKEN\n");
  check(91, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'Citywan', cell(1, 0));
  printf("ok 91 HEP_OK_TOKEN\n");
  check(92, {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump'}, 'nation', cell(1, 0));
  printf("ok 92 HEP_OK_TOKEN\n");
  check(93, {'Washington', 'DC', 'New York City', 'ton', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'York', {'New York City'});
  printf("ok 93 HEP_OK_TOKEN\n");
  check(94, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'tthese', cell(1, 0));
  printf("ok 94 HEP_OK_TOKEN\n");
  check(95, {'The quick brown fox jumps over the lazy dog', 'San Francisco', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstitStar Warsutionx', cell(1, 0));
  printf("ok 95 HEP_OK_TOKEN\n");
  check(96, {'Washington', 'New York City', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nab(((The Dark Knightdthese)cc(d)e', cell(1, 0));
  printf("ok 96 HEP_OK_TOKEN\n");
  check(97, {'Washington', 'New York City', 'San Francisco', 'Miami', 'New York Cicreateddty', 'Washington', 'New York Cicreateddty'}, 'nabc(d)e', cell(1, 0));
  printf("ok 97 HEP_OK_TOKEN\n");
  check(98, {'Washington', 'MMiami', 'New York City', 'San Francisco', 'Miami', 'New York Cicreateddty', 'Washington', 'New York Cicreateddty'}, 'nabc(d)e', cell(1, 0));
  printf("ok 98 HEP_OK_TOKEN\n");
  check(99, {'an', 'abcdeits'}, 'universally', cell(1, 0));
  printf("ok 99 HEP_OK_TOKEN\n");
end

function chunk_0002()
  check(100, {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump'}, ' l.', cell(1, 0));
  printf("ok 100 HEP_OK_TOKEN\n");
  check(101, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'City', cell(1, 0));
  printf("ok 101 HEP_OK_TOKEN\n");
  check(102, {'th'}, '(((The Dark Knightdtmeaninghese)', cell(1, 0));
  printf("ok 102 HEP_OK_TOKEN\n");
  check(103, {'abcdefg', 'abcdefg', 'abcdefg'}, 'univerhavely', cell(1, 0));
  printf("ok 103 HEP_OK_TOKEN\n");
  check(104, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'}, 'Star Wars', cell(1, 0));
  printf("ok 104 HEP_OK_TOKEN\n");
  check(105, {'daft', 'UEZ', '(((The Dark Knightdthese)', 'of', 'New York Ciitypcerfefct'}, 'RRed fish blue fish', cell(1, 0));
  printf("ok 105 HEP_OK_TOKEN\n");
  check(106, {'Pack my box with five dozen liqugor jugs', 'The quick brown fkjbncxzox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'The quick b over the lazy dog', cell(1, 0));
  printf("ok 106 HEP_OK_TOKEN\n");
  check(107, {'The quick brown fox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz', 'The quick brown fox jumps ove  zy dog'}, 'oxx', cell(1, 0));
  printf("ok 107 HEP_OK_TOKEN\n");
  check(108, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.', 'To be or not to be, that is the question.'}, 'ordain', {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.'});
  printf("ok 108 HEP_OK_TOKEN\n");
  check(109, {'Washington', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington', 'Miami'}, 'daft', cell(1, 0));
  printf("ok 109 HEP_OK_TOKEN\n");
  check(110, {'Pack my box with five dozen liqugor jugs', 'The quick brown fox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Redemption'}, 'created', cell(1, 0));
  printf("ok 110 HEP_OK_TOKEN\n");
  check(111, {'Washington', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'Washington'}, 'nann', cell(1, 0));
  printf("ok 111 HEP_OK_TOKEN\n");
  check(112, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz', 'Pack my box with five dozen liquor jugs'}, 'createt', cell(1, 0));
  printf("ok 112 HEP_OK_TOKEN\n");
  check(113, {'Washington', 'MMiami', 'New York City', 'San Francisco', 'Miami', 'New York Cicreateddty', 'Washington', 'New York Cicreateddty'}, 'nabc)e', cell(1, 0));
  printf("ok 113 HEP_OK_TOKEN\n");
  check(114, {'The Shawshank Redemption', 'The Godfather', 'The Lord of the Rings', 'Star Wars', 'Inception', 'Forrest Gump'}, 'he', {'The Shawshank Redemption', 'The Godfather', 'The Lord of the Rings'});
  printf("ok 114 HEP_OK_TOKEN\n");
  check(115, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Pack my box with five dozen lisevenquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'quiickox', cell(1, 0));
  printf("ok 115 HEP_OK_TOKEN\n");
  check(116, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz'}, 'propmtr', cell(1, 0));
  printf("ok 116 HEP_OK_TOKEN\n");
  check(117, {'The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog', 'San Francisco', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'oConstittutionx', cell(1, 0));
  printf("ok 117 HEP_OK_TOKEN\n");
  check(118, {'Thee quick brown fox jumps ove  zy dog', 'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'Jackdaws love my big sphinx of quartz', 'The quick brown fox jumps ove  zy dog'}, 'oxxNew York Citywan', cell(1, 0));
  printf("ok 118 HEP_OK_TOKEN\n");
  check(119, cell(1, 0), 'abc', cell(1, 0));
  printf("ok 119 HEP_OK_TOKEN\n");
  check(120, cell(1, 0), 'substring', cell(1, 0));
  printf("ok 120 HEP_OK_TOKEN\n");
  check(121, {'', '', ''}, 'substring', cell(1, 0));
  printf("ok 121 HEP_OK_TOKEN\n");
  check(122, {'substring', 'substring', 'substring'}, 'substring', {'substring', 'substring', 'substring'});
  printf("ok 122 HEP_OK_TOKEN\n");
  check(123, {'string', 'bingo', 'frost', 'parka'}, 'substring', cell(1, 0));
  printf("ok 123 HEP_OK_TOKEN\n");
  check(124, {'', '', ''}, '', {'', '', ''});
  printf("ok 124 HEP_OK_TOKEN\n");
  check(125, {'', 'a', '', 'b'}, '', {'', 'a', '', 'b'});
  printf("ok 125 HEP_OK_TOKEN\n");
  check(126, {''}, '', {''});
  printf("ok 126 HEP_OK_TOKEN\n");
  check(127, {'abc', 'bcd', 'cde', 'def'}, 'a', {'abc'});
  printf("ok 127 HEP_OK_TOKEN\n");
  check(128, {'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'Star Wars', 'posterity,', 'Forrest Gump'}, 'he', {'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 128 HEP_OK_TOKEN\n");
  check(129, {'abcdefg'}, 'form', cell(1, 0));
  printf("ok 129 HEP_OK_TOKEN\n");
  check(130, cell(1, 0), 'Green', cell(1, 0));
  printf("ok 130 HEP_OK_TOKEN\n");
  check(131, {'The quick brown fox jumps over the lazy dog', 'Pack my box with five dozen liquor jugs', 'How vexingly quick daft zebras jump', 'Jackdaws love my big sphinx of quartz'}, 'tranquility,ox', cell(1, 0));
  printf("ok 131 HEP_OK_TOKEN\n");
  check(132, {'abcdefg'}, 'fom', cell(1, 0));
  printf("ok 132 HEP_OK_TOKEN\n");
  check(133, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'liberty', cell(1, 0));
  printf("ok 133 HEP_OK_TOKEN\n");
  check(134, {'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'union,', 'posterity,', 'Forrest Gump', 'union,'}, 'h', {'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 134 HEP_OK_TOKEN\n");
  check(135, {'abcdefg', 'abcdefg'}, 'm', cell(1, 0));
  printf("ok 135 HEP_OK_TOKEN\n");
  check(136, {'fom', 'abcdefg'}, 'fom', {'fom'});
  printf("ok 136 HEP_OK_TOKEN\n");
  check(137, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'eqal.', cell(1, 0));
  printf("ok 137 HEP_OK_TOKEN\n");
  check(138, {'abcdbefg'}, 'form', cell(1, 0));
  printf("ok 138 HEP_OK_TOKEN\n");
  check(139, {'abbcdefg', 'fom', 'abcdefg'}, 'fom', {'fom'});
  printf("ok 139 HEP_OK_TOKEN\n");
  check(140, {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'Star Wars', 'Inception', 'Forrest Gump'}, 'he', {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight'});
  printf("ok 140 HEP_OK_TOKEN\n");
  check(141, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'libertequal.y', cell(1, 0));
  printf("ok 141 HEP_OK_TOKEN\n");
  check(142, {'The Shawshank Redemption', ' The Godfather ', 'The Dark Knight', '  The Lord of the Rings   ', '   Star Wars', ' Inception     ', 'Forrest Gump'}, 'Angeles', cell(1, 0));
  printf("ok 142 HEP_OK_TOKEN\n");
  check(143, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'New York City'}, 'an', {'San Francisco'});
  printf("ok 143 HEP_OK_TOKEN\n");
  check(144, {'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'Star Wars', 'posterity,', 'Forrest Gump'}, 'h', {'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 144 HEP_OK_TOKEN\n");
  check(145, {'Washington', 'DC', 'New York City', 'Boston', 'San Francisco', 'Miami'}, 'libertequal.y', cell(1, 0));
  printf("ok 145 HEP_OK_TOKEN\n");
  check(146, {'abcdefg'}, 'fofm', cell(1, 0));
  printf("ok 146 HEP_OK_TOKEN\n");
  check(147, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'New York City'}, 'aan', cell(1, 0));
  printf("ok 147 HEP_OK_TOKEN\n");
  check(148, {'The Shawshank Redemption', 'The Godfather', 'The Dark Knight', 'Star Wars', 'Inception', 'Forrest Gump'}, 'hhe', cell(1, 0));
  printf("ok 148 HEP_OK_TOKEN\n");
  check(149, {'abbcdefg', 'fom', 'abcdefg', 'abbcdefg'}, 'fom', {'fom'});
  printf("ok 149 HEP_OK_TOKEN\n");
end

function chunk_0003()
  check(150, {'abcdefg', 'abcdefg'}, 'To be or not to be, that is the question.', cell(1, 0));
  printf("ok 150 HEP_OK_TOKEN\n");
  check(151, {'The Godfatosacknowlledged,phinxxher', 'The Dark Knight', 'The Lord of the Rings', 'union,', 'tranquility,oxunion,', 'posterity,', 'Forrest Gump', 'union,'}, 'h', {'The Godfatosacknowlledged,phinxxher', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 151 HEP_OK_TOKEN\n");
  check(152, {'osafortune,cknowlledged,p', 'abcdefg', 'abcdefg'}, 'fom', cell(1, 0));
  printf("ok 152 HEP_OK_TOKEN\n");
  check(153, {'The Shawshank Redemption', 'The Godfather', 'justice,The Dark Knight', 'The Lord of the Rings', 'and', 'Inception', 'Forrest Gump'}, 'he', {'The Shawshank Redemption', 'The Godfather', 'justice,The Dark Knight', 'The Lord of the Rings'});
  printf("ok 153 HEP_OK_TOKEN\n");
  check(154, {'abc(d)e', 'ba%cd', 'cde', 'array', '12345'}, 'dozen', cell(1, 0));
  printf("ok 154 HEP_OK_TOKEN\n");
  check(155, {'The Godfather', 'The Dark Knight', 'DCt', 'The Lord of the Rings', 'union,', 'posterity,', 'Forrest Gump', 'union,'}, 'h', {'The Godfather', 'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 155 HEP_OK_TOKEN\n");
  check(156, {'osafortune,cknowlledged,p', 'abcdefg'}, 'fom', cell(1, 0));
  printf("ok 156 HEP_OK_TOKEN\n");
  check(157, {'wsrefgtrh', 'zxyvtru', 'asxwaqzx', 'zxyvtConstitutionru', 'kjbncxz'}, 'tr', {'wsrefgtrh', 'zxyvtru'});
  printf("ok 157 HEP_OK_TOKEN\n");
  check(158, {'kQEHdzw', 'for', 'asxwaqzx', '  The Lord of the Rings   ', 'Mi', 'its', 'kZWuN'}, 'Green', cell(1, 0));
  printf("ok 158 HEP_OK_TOKEN\n");
  check(159, {'abc(d)e', 'ba%cd', 'cde', 'array', '12345', '12345'}, 'Saabc(d)en', cell(1, 0));
  printf("ok 159 HEP_OK_TOKEN\n");
  check(160, {'abc(d)e', 'ba%cd', 'cde', 'array', 'dog'}, 'doquartuzzen', cell(1, 0));
  printf("ok 160 HEP_OK_TOKEN\n");
  check(161, {'The Shawshank Redemption', 'The Godfather', 'justice,The Dark Knight', 'The Lord of the Rings', 'and', 'Inception', 'Forrest Gump'}, 'hhate', cell(1, 0));
  printf("ok 161 HEP_OK_TOKEN\n");
  check(162, {'Washinestablishon', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'New York City'}, 'an', {'San Francisco'});
  printf("ok 162 HEP_OK_TOKEN\n");
  check(163, {'abcdefg'}, 'rtr', cell(1, 0));
  printf("ok 163 HEP_OK_TOKEN\n");
  check(164, {'The Dark Knight', 'The Lord of the Rings', 'union,', 'posterity,', 'Forrest Gump', 'union,'}, 'h', {'The Dark Knight', 'The Lord of the Rings'});
  printf("ok 164 HEP_OK_TOKEN\n");
  check(165, {'The Godfatosacknowlledged,phinxxher', 'The Dark Knight', 'The Lord of the Rings', 'union,', 'tranquility,oxunion,', 'posterity,', 'Forrest Gump', 'union,'}, 'ourselvesh', cell(1, 0));
  printf("ok 165 HEP_OK_TOKEN\n");
  check(166, {'Washinestablishon', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'New York City'}, 'aan', cell(1, 0));
  printf("ok 166 HEP_OK_TOKEN\n");
  check(167, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'eqal.osacknsowlledged,phinxx', cell(1, 0));
  printf("ok 167 HEP_OK_TOKEN\n");
  check(168, {'Washinestablishon', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'DCC', 'New York City'}, 'an', {'San Francisco'});
  printf("ok 168 HEP_OK_TOKEN\n");
  check(169, {'fI have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."om', 'abcdefg'}, 'fom', cell(1, 0));
  printf("ok 169 HEP_OK_TOKEN\n");
  check(170, {'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.', 'To be or not to be, that is the question.', 'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."', 'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'}, 'eqal.', cell(1, 0));
  printf("ok 170 HEP_OK_TOKEN\n");
  check(171, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'nan', cell(1, 0));
  printf("ok 171 HEP_OK_TOKEN\n");
  check(172, {'Washinestablishon', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami', 'DCC', 'New York City'}, 'Guoxxplibertequal.yan', cell(1, 0));
  printf("ok 172 HEP_OK_TOKEN\n");
  check(173, cell(1, 0), 'form', cell(1, 0));
  printf("ok 173 HEP_OK_TOKEN\n");
  check(174, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'tranquility,oxunion,doquartuzzen', cell(1, 0));
  printf("ok 174 HEP_OK_TOKEN\n");
  check(175, {'Washington', 'DC', 'New York CitYy', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'liberty', cell(1, 0));
  printf("ok 175 HEP_OK_TOKEN\n");
  check(176, {'abcdefg', 'abcdefg'}, 'To be or not to be,  that is the question.', cell(1, 0));
  printf("ok 176 HEP_OK_TOKEN\n");
  check(177, {'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'union,', 'pyeathesersrity,', 'Forrest Gump', 'union,'}, 'h', {'The Godfather', 'The Dark Knight', 'The Lord of the Rings', 'pyeathesersrity,'});
  printf("ok 177 HEP_OK_TOKEN\n");
  check(178, {'The Shawshank Redemption', 'The Godfather', 'justice,The Dark Knight', 'The Lord of the Rings', 'and', 'Inception', 'Forrest Gump'}, 'hhatethThe', cell(1, 0));
  printf("ok 178 HEP_OK_TOKEN\n");
  check(179, {'The Shawshank Redemption', 'To be or not to be, that is the quesetion. Godfather', 'The Godfather', 'justice,The Dark Knight', 'The Lord of the Rings', 'and', 'Inception', 'Forrest Gump'}, 'hhatetmyhThe', cell(1, 0));
  printf("ok 179 HEP_OK_TOKEN\n");
  check(180, {'osafortune,cknowlledged,p', 'abcdefg', 'orm', 'abcdefg'}, 'fom', cell(1, 0));
  printf("ok 180 HEP_OK_TOKEN\n");
  check(181, {'Washington', 'DC', 'New York City', 'Boston', 'Los Angeles', 'San Francisco', 'Miami'}, 'tranquility,oxunion,doquartuzLoszen', cell(1, 0));
  printf("ok 181 HEP_OK_TOKEN\n");
end

function check(c, strings, substring, expected)
    result = filter_by_substring(strings, substring);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function ok = same_strings(a, b)
    ok = iscell(a) && numel(a) == numel(b);
    if ~ok
        return;
    end
    for k = 1:numel(b)
        x = a{k};
        y = b{k};
        % Empty char arrays of different shapes are the same string
        if ~ischar(x) || numel(x) ~= numel(y) || size(x, 1) > 1 || ~all(x(:) == y(:))
            ok = false;
            return;
        end
    end
end

function s = show_value(v)
    if ischar(v)
        s = ['''', reshape(v, 1, []), ''''];
    elseif iscell(v)
        parts = cell(1, numel(v));
        for k = 1:numel(v)
            parts{k} = show_value(v{k});
        end
        if isempty(parts)
            s = '{}';
        else
            s = ['{', strjoin(parts, ', '), '}'];
        end
    elseif (isnumeric(v) || islogical(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = ['<', class(v), '>'];
    end
end
