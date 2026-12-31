require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, lst1, lst2, expected)
    got = total_match(lst1, lst2)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, [], [], [])
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["hi", "admin"], ["hi", "hi"], ["hi", "hi"])
    puts "ok 1 HEP_OK_TOKEN"
    check(2, ["hi", "admin"], ["hi", "hi", "admin", "project"], ["hi", "admin"])
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["4"], ["1", "2", "3", "4", "5"], ["4"])
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["hi", "admin"], ["hI", "Hi"], ["hI", "Hi"])
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["hi", "admin"], ["hI", "hi", "hi"], ["hI", "hi", "hi"])
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ["hi", "admin"], ["hI", "hi", "hii"], ["hi", "admin"])
    puts "ok 6 HEP_OK_TOKEN"
    check(7, [], ["this"], [])
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["this"], [], [])
    puts "ok 8 HEP_OK_TOKEN"
    check(9, [""], ["hello"], [""])
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["hello", "world"], ["hi", "there"], ["hi", "there"])
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["coding", "is", "fun"], ["coding", "is", "awesome"], ["coding", "is", "fun"])
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["abc"], ["abcdefghijklmnopqrstuvwxyz"], ["abc"])
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["happy", "new", "year"], ["merry", "christmas"], ["happy", "new", "year"])
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["happy", "new", "year"], ["happy", "new", "year", "2022"], ["happy", "new", "year"])
    puts "ok 14 HEP_OK_TOKEN"
    check(15, ["happy", "birthday", "sarah"], ["happy", "birthday", "sally"], ["happy", "birthday", "sarah"])
    puts "ok 15 HEP_OK_TOKEN"
    check(16, ["cat", "dog", "bird"], ["apple", "banana", "orange"], ["cat", "dog", "bird"])
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["kevin", "jessica", "lucas"], ["adam", "michael", "smith"], ["adam", "michael", "smith"])
    puts "ok 17 HEP_OK_TOKEN"
    check(18, ["1", "2", "3", "4"], ["one", "two", "three"], ["1", "2", "3", "4"])
    puts "ok 18 HEP_OK_TOKEN"
    check(19, ["christmas", "michael", "smith", "smith"], ["christmas", "michael", "smith", "smith"], ["christmas", "michael", "smith", "smith"])
    puts "ok 19 HEP_OK_TOKEN"
    check(20, ["coding", "is", "fun", "coding"], ["coding", "is", "awesome"], ["coding", "is", "awesome"])
    puts "ok 20 HEP_OK_TOKEN"
    check(21, ["coding", "is", "codig", "fun", "coding"], ["codogding", "coding", "is", "awesome"], ["coding", "is", "codig", "fun", "coding"])
    puts "ok 21 HEP_OK_TOKEN"
    check(22, ["coding", "is", "cocding", "awesome"], ["coding", "is", "cocding", "awesome"], ["coding", "is", "cocding", "awesome"])
    puts "ok 22 HEP_OK_TOKEN"
    check(23, ["happy", "birthday", "one", "sally"], ["happy", "birthday", "one", "sally"], ["happy", "birthday", "one", "sally"])
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ["coding", "is", "isorange", "fun"], ["coding", "is", "awesome"], ["coding", "is", "awesome"])
    puts "ok 24 HEP_OK_TOKEN"
    check(25, ["merdogry", "merry"], ["merdogry", "merry"], ["merdogry", "merry"])
    puts "ok 25 HEP_OK_TOKEN"
    check(26, ["2", "kevin", "jessica", "lucas"], ["adam", "michael", "smith"], ["adam", "michael", "smith"])
    puts "ok 26 HEP_OK_TOKEN"
    check(27, ["coding", "is", "codig", "fun", "coding"], ["codogding", "coding", "is", "awesome", "awesome"], ["coding", "is", "codig", "fun", "coding"])
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["hello", "world"], ["cathi", "there"], ["hello", "world"])
    puts "ok 28 HEP_OK_TOKEN"
    check(29, [""], ["hello", "hello"], [""])
    puts "ok 29 HEP_OK_TOKEN"
    check(30, ["coding", "is", "awesome", "is"], ["coding", "is", "awesome", "is"], ["coding", "is", "awesome", "is"])
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ["three", "2022", "dog", "birbananad"], ["three", "2022", "dog", "birbananad"], ["three", "2022", "dog", "birbananad"])
    puts "ok 31 HEP_OK_TOKEN"
    check(32, ["is", "awesome"], ["is", "awesome"], ["is", "awesome"])
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["bananaone"], ["bananaone"], ["bananaone"])
    puts "ok 33 HEP_OK_TOKEN"
    check(34, ["cat", "dog", "bird"], ["apple", "aple", "banana", "orange"], ["cat", "dog", "bird"])
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ["happy", "birthday", "sally"], ["happy", "birthday", "sally"], ["happy", "birthday", "sally"])
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ["cathi", "there", "chathi", "there"], ["cathi", "there", "chathi", "there"], ["cathi", "there", "chathi", "there"])
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ["happy", "birthday", "merry", "one", "sally"], ["happy", "birthday", "merry", "one", "sally"], ["happy", "birthday", "merry", "one", "sally"])
    puts "ok 37 HEP_OK_TOKEN"
    check(38, ["lly", "birhday", "happy", "birthday", "sally", "sally"], ["lly", "birhday", "happy", "birthday", "sally", "sally"], ["lly", "birhday", "happy", "birthday", "sally", "sally"])
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ["kevin", "jessica", "lucas"], ["kevin", "jessica", "lucas"], ["kevin", "jessica", "lucas"])
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ["happy", "sally"], ["happy", "sally"], ["happy", "sally"])
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ["allyc", "abc"], ["abcdefghijklmnopqrstuvwxyz"], ["allyc", "abc"])
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ["happy", "sally", "happy"], ["happy", "sally", "happy"], ["happy", "sally", "happy"])
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ["coding", "codinghello", "is", "2", "is"], ["coding", "codinghello", "is", "2", "is"], ["coding", "codinghello", "is", "2", "is"])
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ["cathi", "there", "ccathi", "chathi", "chathi"], ["cathi", "there", "ccathi", "chathi", "chathi"], ["cathi", "there", "ccathi", "chathi", "chathi"])
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ["kevin", "jessica", "lucas"], ["adam", "dogmichael", "smith"], ["kevin", "jessica", "lucas"])
    puts "ok 45 HEP_OK_TOKEN"
    check(46, ["cahi", "there", "chathi", "there", "hcahi"], ["cahi", "there", "chathi", "there", "hcahi"], ["cahi", "there", "chathi", "there", "hcahi"])
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ["allyc", "ab", "abc"], ["abcdefghijklmnopqrstuvwxyz"], ["allyc", "ab", "abc"])
    puts "ok 47 HEP_OK_TOKEN"
    check(48, ["awesome", "is"], ["awesome", "is"], ["awesome", "is"])
    puts "ok 48 HEP_OK_TOKEN"
    check(49, ["2", "kevin", "jessica", "lucas"], ["michael", "smith"], ["michael", "smith"])
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, ["world"], ["there"], ["world"])
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["happy", "birthday", "merry", "one"], ["happy", "birthday", "merry", "one"], ["happy", "birthday", "merry", "one"])
    puts "ok 51 HEP_OK_TOKEN"
    check(52, ["alucaspple", "banana", "orange"], ["alucaspple", "banana", "orange"], ["alucaspple", "banana", "orange"])
    puts "ok 52 HEP_OK_TOKEN"
    check(53, ["happy", "new", "year", "2022"], ["happy", "new", "year"], ["happy", "new", "year"])
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["sally"], ["sally"], ["sally"])
    puts "ok 54 HEP_OK_TOKEN"
    check(55, ["cahi", "there", "chathi", "there", "hcahi", "hcahi"], ["cahi", "there", "chathi", "there", "hcahi", "hcahi"], ["cahi", "there", "chathi", "there", "hcahi", "hcahi"])
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ["coding", "is", "codig", "fun", "coding", "codig", "is"], ["coding", "is", "codig", "fun", "coding", "codig", "is"], ["coding", "is", "codig", "fun", "coding", "codig", "is"])
    puts "ok 56 HEP_OK_TOKEN"
    check(57, ["happy", "birthday", "cathappy", "sally", "happy"], ["happy", "birthday", "cathappy", "sally", "happy"], ["happy", "birthday", "cathappy", "sally", "happy"])
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ["is"], ["is"], ["is"])
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ["alucaspple", "banana", "orange", "alucaspple"], ["alucaspple", "banana", "orange", "alucaspple"], ["alucaspple", "banana", "orange", "alucaspple"])
    puts "ok 59 HEP_OK_TOKEN"
    check(60, ["happy", "dogmichael", "new", "year", "2022", "dogmichael"], ["happy", "dogmichael", "new", "year", "2022", "dogmichael"], ["happy", "dogmichael", "new", "year", "2022", "dogmichael"])
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ["2", "kevin", "lucas"], ["adam", "michael", "smith", "smith"], ["2", "kevin", "lucas"])
    puts "ok 61 HEP_OK_TOKEN"
    check(62, ["cat", "doccathig", "bird", "doccathig"], ["cat", "doccathig", "bird", "doccathig"], ["cat", "doccathig", "bird", "doccathig"])
    puts "ok 62 HEP_OK_TOKEN"
    check(63, ["happy", "birthday", "merry", "e", "sally"], ["happy", "birthday", "merry", "e", "sally"], ["happy", "birthday", "merry", "e", "sally"])
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ["world", "sally"], ["world", "sally"], ["world", "sally"])
    puts "ok 64 HEP_OK_TOKEN"
    check(65, ["coding", "is", "fun", "cabcoding", "coding"], ["coding", "is", "fun", "cabcoding", "coding"], ["coding", "is", "fun", "cabcoding", "coding"])
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["is", "awesome", "awesome"], ["is", "awesome", "awesome"], ["is", "awesome", "awesome"])
    puts "ok 66 HEP_OK_TOKEN"
    check(67, ["birthdaallycy", "sally"], ["birthdaallycy", "sally"], ["birthdaallycy", "sally"])
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ["cahi", "there", "chathi", "there", "orange", "hcahi", "hcahi"], ["cahi", "there", "chathi", "there", "orange", "hcahi", "hcahi"], ["cahi", "there", "chathi", "there", "orange", "hcahi", "hcahi"])
    puts "ok 68 HEP_OK_TOKEN"
    check(69, ["coding", "is", "codig", "fun", "chathicoding", "codnewing", "codig", "is"], ["coding", "is", "codig", "fun", "chathicoding", "codnewing", "codig", "is"], ["coding", "is", "codig", "fun", "chathicoding", "codnewing", "codig", "is"])
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ["1", "2", "3", "4"], ["one", "two", "three", "two"], ["1", "2", "3", "4"])
    puts "ok 70 HEP_OK_TOKEN"
    check(71, ["birthdaallycy", "sally", "sally"], ["birthdaallycy", "sally", "sally"], ["birthdaallycy", "sally", "sally"])
    puts "ok 71 HEP_OK_TOKEN"
    check(72, ["coding", "is", "isorange", "fun"], ["coding", "is", "iis", "awesome"], ["coding", "is", "iis", "awesome"])
    puts "ok 72 HEP_OK_TOKEN"
    check(73, ["coding", "codinghello", "is", "cmerryodinghello", "2", "is"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "is"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "is"])
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ["kevin", "jessica", "lucas1", "lucas"], ["adam", "michael", "smith"], ["adam", "michael", "smith"])
    puts "ok 74 HEP_OK_TOKEN"
    check(75, ["sbananaally", "sally"], ["sbananaally", "sally"], ["sbananaally", "sally"])
    puts "ok 75 HEP_OK_TOKEN"
    check(76, ["is", "awesome", ""], ["is", "awesome", ""], ["is", "awesome", ""])
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ["newsally", "sbananaally", "sally"], ["newsally", "sbananaally", "sally"], ["newsally", "sbananaally", "sally"])
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ["iis", "coding", "is", "fun", "coding"], ["coding", "is", "awesome"], ["coding", "is", "awesome"])
    puts "ok 78 HEP_OK_TOKEN"
    check(79, ["iis", "coding", "is", "fun", "coding"], ["iis", "coding", "is", "fun", "coding"], ["iis", "coding", "is", "fun", "coding"])
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ["happy", "sallly", "sally", "happy"], ["happy", "sallly", "sally", "happy"], ["happy", "sallly", "sally", "happy"])
    puts "ok 80 HEP_OK_TOKEN"
    check(81, ["newsally", "sbananaally", "sally", "sbananaally"], ["newsally", "sbananaally", "sally", "sbananaally"], ["newsally", "sbananaally", "sally", "sbananaally"])
    puts "ok 81 HEP_OK_TOKEN"
    check(82, ["two", "three", "two"], ["two", "three", "two"], ["two", "three", "two"])
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ["hellobananaone", "bananaone"], ["hellobananaone", "bananaone"], ["hellobananaone", "bananaone"])
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ["thr", "three", "two"], ["thr", "three", "two"], ["thr", "three", "two"])
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ["coding", "codinghello", "is", "cmerryodinghello", "2", "is", "2"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "is", "2"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "is", "2"])
    puts "ok 85 HEP_OK_TOKEN"
    check(86, ["2", "22", "kevin", "lucas"], ["2", "22", "kevin", "lucas"], ["2", "22", "kevin", "lucas"])
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ["christmas", "michaechristmasl", "smith", "smith"], ["christmas", "michaechristmasl", "smith", "smith"], ["christmas", "michaechristmasl", "smith", "smith"])
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ["bananaonee", "hellobananaone", "bananaone", "allyc", "hellobananaone"], ["bananaonee", "hellobananaone", "bananaone", "allyc", "hellobananaone"], ["bananaonee", "hellobananaone", "bananaone", "allyc", "hellobananaone"])
    puts "ok 88 HEP_OK_TOKEN"
    check(89, ["kevin", "jessica", "codnewing"], ["kevin", "jessica", "codnewing"], ["kevin", "jessica", "codnewing"])
    puts "ok 89 HEP_OK_TOKEN"
    check(90, ["cathappy"], ["okbeHIFbKz", "doccathig"], ["cathappy"])
    puts "ok 90 HEP_OK_TOKEN"
    check(91, ["saylly"], ["saylly"], ["saylly"])
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ["cathappy"], ["okbeHIFbKz"], ["cathappy"])
    puts "ok 92 HEP_OK_TOKEN"
    check(93, ["bananaon", "bananaone"], ["bananaon", "bananaone"], ["bananaon", "bananaone"])
    puts "ok 93 HEP_OK_TOKEN"
    check(94, ["one", "two", "three", "two"], ["one", "two", "three", "two"], ["one", "two", "three", "two"])
    puts "ok 94 HEP_OK_TOKEN"
    check(95, ["coding", "codinghello", "is", "cmerryodinghello", "2", "codin", "is", "2"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "codin", "is", "2"], ["coding", "codinghello", "is", "cmerryodinghello", "2", "codin", "is", "2"])
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ["one", "twoo", "thre", "two"], ["one", "twoo", "thre", "two"], ["one", "twoo", "thre", "two"])
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ["coding", "is", "isorange", "fun"], ["is", "awesome", "awesome"], ["is", "awesome", "awesome"])
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ["christmas", "michaechristmasl", "smith"], ["christmas", "michaechristmasl", "smith"], ["christmas", "michaechristmasl", "smith"])
    puts "ok 98 HEP_OK_TOKEN"
    check(99, ["one", "twoo", "onesally", "thre", "two", "one"], ["one", "twoo", "onesally", "thre", "two", "one"], ["one", "twoo", "onesally", "thre", "two", "one"])
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, ["iis", "coding", "is", "fun", "coding"], ["is", "awesome"], ["is", "awesome"])
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["cahi", "there", "chathi", "michaelahi"], ["cahi", "there", "chathi", "michaelahi"], ["cahi", "there", "chathi", "michaelahi"])
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["happy", "hbirthday", "birthday", "merry", "one"], ["happy", "hbirthday", "birthday", "merry", "one"], ["happy", "hbirthday", "birthday", "merry", "one"])
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["sbananaally", "sally", "sally"], ["sbananaally", "sally", "sally"], ["sbananaally", "sally", "sally"])
    puts "ok 103 HEP_OK_TOKEN"
    check(104, [], ["okbeHIFbKz"], [])
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["cahi", "there", "chathi", "michaelhahi"], ["cahi", "there", "chathi", "michaelhahi"], ["cahi", "there", "chathi", "michaelhahi"])
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["coding", "is", "isorange", "fun"], ["aawesome", "coding", "is", "iis", "awesome"], ["coding", "is", "isorange", "fun"])
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["twoo", "thre", "two"], ["twoo", "thre", "two"], ["twoo", "thre", "two"])
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["hello", "world", "how", "are", "you"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"], ["hello", "world", "how", "are", "you"])
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ["apple", "banana", "cherry", "date"], ["Apple", "Banana", "Cherry", "Date"], ["apple", "banana", "cherry", "date"])
    puts "ok 111 HEP_OK_TOKEN"
    check(112, [], ["hi", "admin"], [])
    puts "ok 112 HEP_OK_TOKEN"
    check(113, ["hello", "world", "how", "are", "you"], [""], [""])
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["hi", "admin"], ["how", "are", "yoU"], ["hi", "admin"])
    puts "ok 115 HEP_OK_TOKEN"
    check(116, ["12345", "56789"], ["9876543210"], ["12345", "56789"])
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ["abcdefg", "hijklmnop", "qrstuvwxy", "z"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "1234567890"], ["abcdefg", "hijklmnop", "qrstuvwxy", "z"])
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ"])
    puts "ok 118 HEP_OK_TOKEN"
    check(119, ["", "banana", "cherry", "Lorem", "date"], ["", "banana", "cherry", "Lorem", "date"], ["", "banana", "cherry", "Lorem", "date"])
    puts "ok 119 HEP_OK_TOKEN"
    check(120, ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ"])
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "Lorem", "cherry"])
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 125 HEP_OK_TOKEN"
    check(126, ["abcdefg", "hijklmnop", "yoU", "qrstuvwxy", "z"], ["abcdefg", "hijklmnop", "yoU", "qrstuvwxy", "z"], ["abcdefg", "hijklmnop", "yoU", "qrstuvwxy", "z"])
    puts "ok 126 HEP_OK_TOKEN"
    check(127, [""], [""], [""])
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ["The", "quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "over", "The"], ["The", "quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "over", "The"], ["The", "quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "over", "The"])
    puts "ok 128 HEP_OK_TOKEN"
    check(129, ["12345", "56789", "56789"], ["12345", "56789", "56789"], ["12345", "56789", "56789"])
    puts "ok 129 HEP_OK_TOKEN"
    check(130, ["", "datqrstuve", "banana", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "cherry", "date", "Lorem"])
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxworldyZ", "HijKlMnOp"])
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem"])
    puts "ok 133 HEP_OK_TOKEN"
    check(134, ["hello", "world", "how", "are", "you"], ["HELLO", "WORLD", "ARE", "YOU"], ["HELLO", "WORLD", "ARE", "YOU"])
    puts "ok 134 HEP_OK_TOKEN"
    check(135, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 135 HEP_OK_TOKEN"
    check(136, ["98765432170", "9876543210"], ["98765432170", "9876543210"], ["98765432170", "9876543210"])
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"])
    puts "ok 137 HEP_OK_TOKEN"
    check(138, ["9876543210"], ["9876543210"], ["9876543210"])
    puts "ok 138 HEP_OK_TOKEN"
    check(139, ["56789", "56789"], ["9876543210"], ["56789", "56789"])
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ["", "datqrstuve", "cherry", "Lorem", "date", "Lorem"], ["", "datqrstuve", "cherry", "Lorem", "date", "Lorem"], ["", "datqrstuve", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 141 HEP_OK_TOKEN"
    check(142, ["987650", "98765432170", "9876543210", "987650"], ["987650", "98765432170", "9876543210", "987650"], ["987650", "98765432170", "9876543210", "987650"])
    puts "ok 142 HEP_OK_TOKEN"
    check(143, ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 143 HEP_OK_TOKEN"
    check(144, ["abcdefg", "hijklmnop", "Lorem"], ["abcdefg", "hijklmnop", "Lorem"], ["abcdefg", "hijklmnop", "Lorem"])
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["HELLHO", "5678hello9", "HELLO"], ["HELLHO", "5678hello9", "HELLO"], ["HELLHO", "5678hello9", "HELLO"])
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "WxyZ"], ["AbCdEfG", "HijKlMnOp", "WxyZ"])
    puts "ok 146 HEP_OK_TOKEN"
    check(147, ["", "banana", "cherry", "Lorem", "date", "Lorem"], ["", "banana", "cherry", "Lorem", "date", "Lorem"], ["", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 147 HEP_OK_TOKEN"
    check(148, ["hello", "world", "how", "are", "you"], ["HELLO", "WORLD", "AERE", "YOU"], ["HELLO", "WORLD", "AERE", "YOU"])
    puts "ok 148 HEP_OK_TOKEN"
    check(149, ["", "datqrstuve", "cherry", "LoremWxworldyZ", "date", "Lorem", "datqrstuve"], ["", "datqrstuve", "cherry", "LoremWxworldyZ", "date", "Lorem", "datqrstuve"], ["", "datqrstuve", "cherry", "LoremWxworldyZ", "date", "Lorem", "datqrstuve"])
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"])
    puts "ok 150 HEP_OK_TOKEN"
    check(151, ["hello", "world", "how", "are", "you", "how"], ["hello", "world", "how", "are", "you", "how"], ["hello", "world", "how", "are", "you", "how"])
    puts "ok 151 HEP_OK_TOKEN"
    check(152, ["12345", "56789", "12345"], ["12345", "56789", "12345"], ["12345", "56789", "12345"])
    puts "ok 152 HEP_OK_TOKEN"
    check(153, ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 154 HEP_OK_TOKEN"
    check(155, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"])
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["9876543210", "9876543210"], ["9876543210", "9876543210"], ["9876543210", "9876543210"])
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 158 HEP_OK_TOKEN"
    check(159, ["hello", "world", "how", "are"], ["HELLO", "WORLD", "AERE", "YOU"], ["hello", "world", "how", "are"])
    puts "ok 159 HEP_OK_TOKEN"
    check(160, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry"])
    puts "ok 160 HEP_OK_TOKEN"
    check(161, ["apple", "banana", "date98765432170", "cherry", "date"], ["apple", "banana", "date98765432170", "cherry", "date"], ["apple", "banana", "date98765432170", "cherry", "date"])
    puts "ok 161 HEP_OK_TOKEN"
    check(162, ["brown"], ["brown"], ["brown"])
    puts "ok 162 HEP_OK_TOKEN"
    check(163, ["abcdefg", "hijklmnop", "qrstuv", "himnop", "wxyz", "hijklmnop", "hijklmnop"], ["HijKlMnOp", "QrStUv", "WxyZ"], ["HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 163 HEP_OK_TOKEN"
    check(164, ["hello", "world", "how", "are", "hello"], ["hello", "world", "how", "are", "hello"], ["hello", "world", "how", "are", "hello"])
    puts "ok 164 HEP_OK_TOKEN"
    check(165, ["ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"])
    puts "ok 165 HEP_OK_TOKEN"
    check(166, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890"])
    puts "ok 166 HEP_OK_TOKEN"
    check(167, ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 167 HEP_OK_TOKEN"
    check(168, ["5679", "12345", "56789", "56789"], ["5679", "12345", "56789", "56789"], ["5679", "12345", "56789", "56789"])
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry"])
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"])
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "QrStUvWxyZ"])
    puts "ok 171 HEP_OK_TOKEN"
    check(172, ["sit", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["sit", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["sit", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 172 HEP_OK_TOKEN"
    check(173, ["i", "admin"], ["how", "are", "yoU"], ["i", "admin"])
    puts "ok 173 HEP_OK_TOKEN"
    check(174, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"])
    puts "ok 174 HEP_OK_TOKEN"
    check(175, ["hello", "world", "hohw", "are", "you"], ["hello", "world", "hohw", "are", "you"], ["hello", "world", "hohw", "are", "you"])
    puts "ok 175 HEP_OK_TOKEN"
    check(176, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit"])
    puts "ok 176 HEP_OK_TOKEN"
    check(177, ["abcdefg", "hijklnmnop", "qrstuv", "wxyz", "qrstuv", "abcdefg"], ["WxyZHOW", "AbCdEfG", "HijKlMnOp", "WxyZ"], ["WxyZHOW", "AbCdEfG", "HijKlMnOp", "WxyZ"])
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry"])
    puts "ok 178 HEP_OK_TOKEN"
    check(179, ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry"])
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 180 HEP_OK_TOKEN"
    check(181, ["5679", "12345", "56789", "56789", "12345", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345"])
    puts "ok 181 HEP_OK_TOKEN"
    check(182, ["QrStUvWxyZ", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"], ["QrStUvWxyZ", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"], ["QrStUvWxyZ", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"])
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 183 HEP_OK_TOKEN"
    check(184, ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 184 HEP_OK_TOKEN"
    check(185, ["The", "HijKlMnOp", "HijKlMnOip", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 185 HEP_OK_TOKEN"
    check(186, ["12345", "56789", "56789", "12345", "12345", "12345"], ["12345", "56789", "56789", "12345", "12345", "12345"], ["12345", "56789", "56789", "12345", "12345", "12345"])
    puts "ok 186 HEP_OK_TOKEN"
    check(187, ["LO", "HELLO", "WORLD", "1elit0", "YOU"], ["LO", "HELLO", "WORLD", "1elit0", "YOU"], ["LO", "HELLO", "WORLD", "1elit0", "YOU"])
    puts "ok 187 HEP_OK_TOKEN"
    check(188, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 188 HEP_OK_TOKEN"
    check(189, ["The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 189 HEP_OK_TOKEN"
    check(190, ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"], ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"], ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 190 HEP_OK_TOKEN"
    check(191, ["hello", "world", "how", "are", "hello", "world"], ["hello", "world", "how", "are", "hello", "world"], ["hello", "world", "how", "are", "hello", "world"])
    puts "ok 191 HEP_OK_TOKEN"
    check(192, ["abcdefg", "hijklmnop", "qrstuv"], ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"], ["abcdefg", "hijklmnop", "qrstuv"])
    puts "ok 192 HEP_OK_TOKEN"
    check(193, ["HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"], ["HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"], ["HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"])
    puts "ok 193 HEP_OK_TOKEN"
    check(194, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem"])
    puts "ok 194 HEP_OK_TOKEN"
    check(195, ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "Lorem"], ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "Lorem"], ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "Lorem"])
    puts "ok 195 HEP_OK_TOKEN"
    check(196, ["", "banana", "cherry", "Lorem"], ["", "banana", "cherry", "Lorem"], ["", "banana", "cherry", "Lorem"])
    puts "ok 196 HEP_OK_TOKEN"
    check(197, ["wxyhijklmnop", "9876543210"], ["wxyhijklmnop", "9876543210"], ["wxyhijklmnop", "9876543210"])
    puts "ok 197 HEP_OK_TOKEN"
    check(198, ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU"])
    puts "ok 198 HEP_OK_TOKEN"
    check(199, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit"])
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, ["apple", "1elit0", "cherry", "date", "1elit0"], ["apple", "1elit0", "cherry", "date", "1elit0"], ["apple", "1elit0", "cherry", "date", "1elit0"])
    puts "ok 200 HEP_OK_TOKEN"
    check(201, ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"])
    puts "ok 201 HEP_OK_TOKEN"
    check(202, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "datqrstuve"])
    puts "ok 202 HEP_OK_TOKEN"
    check(203, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet"])
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ["HijKlMnOp", "WxyZconsectetur", "AadipiscingbCdEfG"], ["HijKlMnOp", "WxyZconsectetur", "AadipiscingbCdEfG"], ["HijKlMnOp", "WxyZconsectetur", "AadipiscingbCdEfG"])
    puts "ok 204 HEP_OK_TOKEN"
    check(205, ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop"])
    puts "ok 205 HEP_OK_TOKEN"
    check(206, ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"])
    puts "ok 206 HEP_OK_TOKEN"
    check(207, ["datqrstuve", "banana", "cherry", "Lorem", "Lorem"], ["datqrstuve", "banana", "cherry", "Lorem", "Lorem"], ["datqrstuve", "banana", "cherry", "Lorem", "Lorem"])
    puts "ok 207 HEP_OK_TOKEN"
    check(208, ["", "banana", "adidolorg", "cherry", "Lorem"], ["", "banana", "adidolorg", "cherry", "Lorem"], ["", "banana", "adidolorg", "cherry", "Lorem"])
    puts "ok 208 HEP_OK_TOKEN"
    check(209, ["HijKlMnOp", "dolor", "WxyZ", "ZWxyZ", "AadipiscingbCdEfG"], ["HijKlMnOp", "dolor", "WxyZ", "ZWxyZ", "AadipiscingbCdEfG"], ["HijKlMnOp", "dolor", "WxyZ", "ZWxyZ", "AadipiscingbCdEfG"])
    puts "ok 209 HEP_OK_TOKEN"
    check(210, ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "AREwxyz", "AREwxyz"], ["abcdefg", "hijknlmnop", "qrstuv", "AREwxyz", "AREwxyz"])
    puts "ok 210 HEP_OK_TOKEN"
    check(211, ["abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"], ["abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"], ["abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"])
    puts "ok 211 HEP_OK_TOKEN"
    check(212, ["brrown", "brrrown", "brown"], ["brrown", "brrrown", "brown"], ["brrown", "brrrown", "brown"])
    puts "ok 212 HEP_OK_TOKEN"
    check(213, ["hello", "world", "hohw", "are", "you", "hohw"], ["hello", "world", "hohw", "are", "you", "hohw"], ["hello", "world", "hohw", "are", "you", "hohw"])
    puts "ok 213 HEP_OK_TOKEN"
    check(214, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "yoU", "Lorem", "cherry", ""], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "yoU", "Lorem", "cherry", ""], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "yoU", "Lorem", "cherry", ""])
    puts "ok 214 HEP_OK_TOKEN"
    check(215, ["", "thee", "cherry", "Lorem", "date", "Lorem"], ["", "thee", "cherry", "Lorem", "date", "Lorem"], ["", "thee", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 215 HEP_OK_TOKEN"
    check(216, ["hello", "world", "how", "are", "you"], ["HELLO", "the", "WORLD", "AERE", "YOU"], ["hello", "world", "how", "are", "you"])
    puts "ok 216 HEP_OK_TOKEN"
    check(217, ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"])
    puts "ok 217 HEP_OK_TOKEN"
    check(218, ["nAadipiscingbCdEfG"], ["nAadipiscingbCdEfG"], ["nAadipiscingbCdEfG"])
    puts "ok 218 HEP_OK_TOKEN"
    check(219, ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"])
    puts "ok 219 HEP_OK_TOKEN"
    check(220, ["AbCdEfG", "HijKlMnOp", "WxydolorZ", "QrStUv", "WxyZ", "AbCdEfG"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 220 HEP_OK_TOKEN"
    check(221, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"])
    puts "ok 221 HEP_OK_TOKEN"
    check(222, ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"])
    puts "ok 222 HEP_OK_TOKEN"
    check(223, ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "hijknlmnop"], ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "hijknlmnop"], ["z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "hijknlmnop"])
    puts "ok 223 HEP_OK_TOKEN"
    check(224, ["hi", "admin", "admin"], ["are", "yoU"], ["are", "yoU"])
    puts "ok 224 HEP_OK_TOKEN"
    check(225, ["The", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 225 HEP_OK_TOKEN"
    check(226, ["apple", "cherry", "date", "1elite0", "1elit0"], ["apple", "cherry", "date", "1elite0", "1elit0"], ["apple", "cherry", "date", "1elite0", "1elit0"])
    puts "ok 226 HEP_OK_TOKEN"
    check(227, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 227 HEP_OK_TOKEN"
    check(228, ["datqrstuve", "brown", "cherry", "Lorem", "Lorem"], ["datqrstuve", "brown", "cherry", "Lorem", "Lorem"], ["datqrstuve", "brown", "cherry", "Lorem", "Lorem"])
    puts "ok 228 HEP_OK_TOKEN"
    check(229, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ"])
    puts "ok 229 HEP_OK_TOKEN"
    check(230, ["wxyhijklmnop", "AadipiscingbCdEfG"], ["wxyhijklmnop", "AadipiscingbCdEfG"], ["wxyhijklmnop", "AadipiscingbCdEfG"])
    puts "ok 230 HEP_OK_TOKEN"
    check(231, ["how", "are", "yoU"], ["1elit0i", "adm1elHELLHOit0in", "i", "admin"], ["how", "are", "yoU"])
    puts "ok 231 HEP_OK_TOKEN"
    check(232, ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv"])
    puts "ok 232 HEP_OK_TOKEN"
    check(233, ["WxyZ", "hello", "AadipiscingbCdEfG"], ["WxyZ", "hello", "AadipiscingbCdEfG"], ["WxyZ", "hello", "AadipiscingbCdEfG"])
    puts "ok 233 HEP_OK_TOKEN"
    check(234, ["The", "UuVvWwXxYZz", "HijKlMOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "WxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "WxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "WxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 234 HEP_OK_TOKEN"
    check(235, ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "wxyhijklmnop"], ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "wxyhijklmnop"], ["wxyhijklmnop", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "wxyhijklmnop"])
    puts "ok 235 HEP_OK_TOKEN"
    check(236, ["WxyZ", "hello", "AadipiscingbCdEfG", "hello"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello"])
    puts "ok 236 HEP_OK_TOKEN"
    check(237, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"])
    puts "ok 237 HEP_OK_TOKEN"
    check(238, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "QrStUvWxyZ", "1234567890"])
    puts "ok 238 HEP_OK_TOKEN"
    check(239, ["1elHELLHOit0", "world", "hohw", "are", "you"], ["1elHELLHOit0", "world", "hohw", "are", "you"], ["1elHELLHOit0", "world", "hohw", "are", "you"])
    puts "ok 239 HEP_OK_TOKEN"
    check(240, ["brown", "brown"], ["brown", "brown"], ["brown", "brown"])
    puts "ok 240 HEP_OK_TOKEN"
    check(241, ["qrstuvwxy", "9876543210", "98765432170"], ["qrstuvwxy", "9876543210", "98765432170"], ["qrstuvwxy", "9876543210", "98765432170"])
    puts "ok 241 HEP_OK_TOKEN"
    check(242, ["i", "HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"], ["i", "HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"], ["i", "HijKlMnOp", "WxyZ", "AadipiscingbCdEfG"])
    puts "ok 242 HEP_OK_TOKEN"
    check(243, ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"], ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"], ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"])
    puts "ok 243 HEP_OK_TOKEN"
    check(244, ["", ""], ["", ""], ["", ""])
    puts "ok 244 HEP_OK_TOKEN"
    check(245, ["hello", "apple", "hohw", "are", "you"], ["hello", "apple", "hohw", "are", "you"], ["hello", "apple", "hohw", "are", "you"])
    puts "ok 245 HEP_OK_TOKEN"
    check(246, ["The", "UuVvWwXxYZz", "ThQrStUvWHijKlMnOpxyZ", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "The"], ["The", "UuVvWwXxYZz", "ThQrStUvWHijKlMnOpxyZ", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "The"], ["The", "UuVvWwXxYZz", "ThQrStUvWHijKlMnOpxyZ", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "The"])
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ["hi", "admin", "admin"], ["hi", "admin", "admin"], ["hi", "admin", "admin"])
    puts "ok 247 HEP_OK_TOKEN"
    check(248, ["abcdefg", "", "qrstuv", "wxyz"], ["AbCdEffG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "", "qrstuv", "wxyz"])
    puts "ok 248 HEP_OK_TOKEN"
    check(249, ["AadipiscingbCdEfG", "WxyxZ"], ["AadipiscingbCdEfG", "WxyxZ"], ["AadipiscingbCdEfG", "WxyxZ"])
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "Y1elHELLHOit0OU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "Y1elHELLHOit0OU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "Y1elHELLHOit0OU"])
    puts "ok 250 HEP_OK_TOKEN"
    check(251, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "ipsum", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "ipsum", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "ipsum", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"])
    puts "ok 251 HEP_OK_TOKEN"
    check(252, ["agbcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["agbcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 252 HEP_OK_TOKEN"
    check(253, ["abcdefg", "", "rqrstuv", "wxyz"], ["abcdefg", "", "rqrstuv", "wxyz"], ["abcdefg", "", "rqrstuv", "wxyz"])
    puts "ok 253 HEP_OK_TOKEN"
    check(254, ["hi", "date", ""], ["hi", "date", ""], ["hi", "date", ""])
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ["", "datqrstuve", "banana", "cherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"])
    puts "ok 255 HEP_OK_TOKEN"
    check(256, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"])
    puts "ok 256 HEP_OK_TOKEN"
    check(257, ["1elHELLHOit0", "world", "hohw", "arecherhry", "are", "you"], ["1elHELLHOit0", "world", "hohw", "arecherhry", "are", "you"], ["1elHELLHOit0", "world", "hohw", "arecherhry", "are", "you"])
    puts "ok 257 HEP_OK_TOKEN"
    check(258, ["hijklmnop", "qrsworldtuv", "qrsworldtuv"], ["hijklmnop", "qrsworldtuv", "qrsworldtuv"], ["hijklmnop", "qrsworldtuv", "qrsworldtuv"])
    puts "ok 258 HEP_OK_TOKEN"
    check(259, ["admin", "z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"], ["admin", "z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"], ["admin", "z", "abcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 259 HEP_OK_TOKEN"
    check(260, ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"])
    puts "ok 260 HEP_OK_TOKEN"
    check(261, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 261 HEP_OK_TOKEN"
    check(262, ["Ip", "56789"], ["9876543210"], ["Ip", "56789"])
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ["LO", "HELLO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"])
    puts "ok 263 HEP_OK_TOKEN"
    check(264, ["jumpste"], ["jumpste"], ["jumpste"])
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ["abcdefg", "hijklnmnop", "qrstuv", "wxyz", "qrstuv", "abcdefg"], ["WxyZHOW", "AbCdEfG", "HijKplMnOp", "HijKlMnOp", "WxyZ"], ["WxyZHOW", "AbCdEfG", "HijKplMnOp", "HijKlMnOp", "WxyZ"])
    puts "ok 265 HEP_OK_TOKEN"
    check(266, ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 266 HEP_OK_TOKEN"
    check(267, ["", "banana", "cherry", "Lorem", "date", "ddate", "Lorem"], ["", "banana", "cherry", "Lorem", "date", "ddate", "Lorem"], ["", "banana", "cherry", "Lorem", "date", "ddate", "Lorem"])
    puts "ok 267 HEP_OK_TOKEN"
    check(268, ["12345", "56789"], ["9876543210", "9876543210"], ["12345", "56789"])
    puts "ok 268 HEP_OK_TOKEN"
    check(269, ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you"])
    puts "ok 269 HEP_OK_TOKEN"
    check(270, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appple", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appple", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appple", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 270 HEP_OK_TOKEN"
    check(271, ["apple", "banana", "cherry", "date"], ["Banana", "Cherry", "Date"], ["Banana", "Cherry", "Date"])
    puts "ok 271 HEP_OK_TOKEN"
    check(272, ["heollo", "world", "HELLO", "are", "you"], ["heollo", "world", "HELLO", "are", "you"], ["heollo", "world", "HELLO", "are", "you"])
    puts "ok 272 HEP_OK_TOKEN"
    check(273, ["", "datqrstuve", "banana", "chherry", "date", "Lorem"], ["", "datqrstuve", "banana", "chherry", "date", "Lorem"], ["", "datqrstuve", "banana", "chherry", "date", "Lorem"])
    puts "ok 273 HEP_OK_TOKEN"
    check(274, ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry"], ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry"], ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry"])
    puts "ok 274 HEP_OK_TOKEN"
    check(275, ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "1elit0"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "1elit0"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "1elit0"])
    puts "ok 275 HEP_OK_TOKEN"
    check(276, ["The", "brown", "fox", "lazipsumy", "jumps", "over", "the", "lazy", "dog"], ["The", "brown", "fox", "lazipsumy", "jumps", "over", "the", "lazy", "dog"], ["The", "brown", "fox", "lazipsumy", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 276 HEP_OK_TOKEN"
    check(277, ["WxyxZ"], ["WxyxZ"], ["WxyxZ"])
    puts "ok 277 HEP_OK_TOKEN"
    check(278, ["", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"], ["", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"], ["", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"])
    puts "ok 278 HEP_OK_TOKEN"
    check(279, ["dolor", "WxyZ", "ZWxyZ"], ["dolor", "WxyZ", "ZWxyZ"], ["dolor", "WxyZ", "ZWxyZ"])
    puts "ok 279 HEP_OK_TOKEN"
    check(280, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz"])
    puts "ok 280 HEP_OK_TOKEN"
    check(281, [], ["h", "admin"], [])
    puts "ok 281 HEP_OK_TOKEN"
    check(282, ["HELLHO", "5678hello9"], ["HELLHO", "5678hello9"], ["HELLHO", "5678hello9"])
    puts "ok 282 HEP_OK_TOKEN"
    check(283, ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry"])
    puts "ok 283 HEP_OK_TOKEN"
    check(284, ["datqrstuve", "wxyhijklmnop", "cherry", "Lorem", "Lorem", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "cherry", "Lorem", "Lorem", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "cherry", "Lorem", "Lorem", "wxyhijklmnop"])
    puts "ok 284 HEP_OK_TOKEN"
    check(285, ["", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["", "ddate", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"])
    puts "ok 285 HEP_OK_TOKEN"
    check(286, ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 286 HEP_OK_TOKEN"
    check(287, ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "are", "you"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "are", "you"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "are", "you"])
    puts "ok 287 HEP_OK_TOKEN"
    check(288, ["abcdefg", "hijklmnop", "qrsY1elHELLHOit0OUv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 288 HEP_OK_TOKEN"
    check(289, ["hi", "Appple"], ["hi", "Appple"], ["hi", "Appple"])
    puts "ok 289 HEP_OK_TOKEN"
    check(290, ["Appple"], ["Appple"], ["Appple"])
    puts "ok 290 HEP_OK_TOKEN"
    check(291, ["datqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["datqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["datqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"])
    puts "ok 291 HEP_OK_TOKEN"
    check(292, ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 292 HEP_OK_TOKEN"
    check(293, ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", ""], ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", ""], ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", ""])
    puts "ok 293 HEP_OK_TOKEN"
    check(294, ["hello", "world", "how", "are", "you", "adidolorghow"], ["hello", "world", "how", "are", "you", "adidolorghow"], ["hello", "world", "how", "are", "you", "adidolorghow"])
    puts "ok 294 HEP_OK_TOKEN"
    check(295, ["AadipiscingbChellofG"], ["AadipiscingbChellofG"], ["AadipiscingbChellofG"])
    puts "ok 295 HEP_OK_TOKEN"
    check(296, ["Loorem", "", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["Loorem", "", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["Loorem", "", "LoremWxworldyZ", "date", "datqrstuve", "date"])
    puts "ok 296 HEP_OK_TOKEN"
    check(297, ["wxyhijklmnop", "AadipiscingbCdEcherhryfG"], ["wxyhijklmnop", "AadipiscingbCdEcherhryfG"], ["wxyhijklmnop", "AadipiscingbCdEcherhryfG"])
    puts "ok 297 HEP_OK_TOKEN"
    check(298, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG"])
    puts "ok 298 HEP_OK_TOKEN"
    check(299, ["Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"])
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, ["98765432170HijKlMnOp"], ["98765432170HijKlMnOp"], ["98765432170HijKlMnOp"])
    puts "ok 300 HEP_OK_TOKEN"
    check(301, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "AbbCdEfG", "WxyZ"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 301 HEP_OK_TOKEN"
    check(302, ["The", "cherry", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "The"], ["The", "cherry", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "The"], ["The", "cherry", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "The"])
    puts "ok 302 HEP_OK_TOKEN"
    check(303, ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"])
    puts "ok 303 HEP_OK_TOKEN"
    check(304, ["", "datqrstuve", "chehrry", "banana", "cherry", "Lorem", "date", "cherry", "cherry"], ["", "datqrstuve", "chehrry", "banana", "cherry", "Lorem", "date", "cherry", "cherry"], ["", "datqrstuve", "chehrry", "banana", "cherry", "Lorem", "date", "cherry", "cherry"])
    puts "ok 304 HEP_OK_TOKEN"
    check(305, ["QrAppleStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "QrWStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "1234567890"], ["QrAppleStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "QrWStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "1234567890"], ["QrAppleStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "QrWStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "1234567890"])
    puts "ok 305 HEP_OK_TOKEN"
    check(306, ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "datcherryarecherhrye"], ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "datcherryarecherhrye"], ["Loorem", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "datcherryarecherhrye"])
    puts "ok 306 HEP_OK_TOKEN"
    check(307, ["worold", "hello", "world", "how", "are", "you"], ["HELLO", "the", "WORLD", "AERE", "YOU"], ["HELLO", "the", "WORLD", "AERE", "YOU"])
    puts "ok 307 HEP_OK_TOKEN"
    check(308, ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "hello"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "hello"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "hello"])
    puts "ok 308 HEP_OK_TOKEN"
    check(309, ["HijKlMnp", "WxworldyZ"], ["HijKlMnp", "WxworldyZ"], ["HijKlMnp", "WxworldyZ"])
    puts "ok 309 HEP_OK_TOKEN"
    check(310, ["QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"], ["QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"], ["QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 310 HEP_OK_TOKEN"
    check(311, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "Lorem"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherry", "cherry", "Lorem"])
    puts "ok 311 HEP_OK_TOKEN"
    check(312, ["heollo", "worlod", "world", "HELLO", "are", "you"], ["heollo", "worlod", "world", "HELLO", "are", "you"], ["heollo", "worlod", "world", "HELLO", "are", "you"])
    puts "ok 312 HEP_OK_TOKEN"
    check(313, ["abcdefg", "qrstuv", "wxyz"], ["abcdefg", "qrstuv", "wxyz"], ["abcdefg", "qrstuv", "wxyz"])
    puts "ok 313 HEP_OK_TOKEN"
    check(314, ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv"], ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv"], ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv"])
    puts "ok 314 HEP_OK_TOKEN"
    check(315, ["The", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"])
    puts "ok 315 HEP_OK_TOKEN"
    check(316, ["The", "cherry", "brown", "fox", "over", "tThedate", "lazy", "dog"], ["The", "cherry", "brown", "fox", "over", "tThedate", "lazy", "dog"], ["The", "cherry", "brown", "fox", "over", "tThedate", "lazy", "dog"])
    puts "ok 316 HEP_OK_TOKEN"
    check(317, ["abcdefg", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz"])
    puts "ok 317 HEP_OK_TOKEN"
    check(318, ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"])
    puts "ok 318 HEP_OK_TOKEN"
    check(319, ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 319 HEP_OK_TOKEN"
    check(320, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 320 HEP_OK_TOKEN"
    check(321, ["5679", "12345", "56789", "56789", "12345", "12345", "56789"], ["5679", "12345", "56789", "56789", "12345", "12345", "56789"], ["5679", "12345", "56789", "56789", "12345", "12345", "56789"])
    puts "ok 321 HEP_OK_TOKEN"
    check(322, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"])
    puts "ok 322 HEP_OK_TOKEN"
    check(323, ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "UuVvWwXxYZz", "UuVvWwXxYyZz"])
    puts "ok 323 HEP_OK_TOKEN"
    check(324, ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"], ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"], ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "cherry", "Lorem", "date", "Lorem", "cherry"])
    puts "ok 324 HEP_OK_TOKEN"
    check(325, ["hello", "world", "are"], ["HELLO", "WORLD", "AERE", "YOU"], ["hello", "world", "are"])
    puts "ok 325 HEP_OK_TOKEN"
    check(326, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"])
    puts "ok 326 HEP_OK_TOKEN"
    check(327, ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "wxyz"])
    puts "ok 327 HEP_OK_TOKEN"
    check(328, ["", "datqrstuve", "banana", "chherry", "date", "h"], ["", "datqrstuve", "banana", "chherry", "date", "h"], ["", "datqrstuve", "banana", "chherry", "date", "h"])
    puts "ok 328 HEP_OK_TOKEN"
    check(329, ["The", "brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"], ["The", "brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"], ["The", "brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"])
    puts "ok 329 HEP_OK_TOKEN"
    check(330, ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp"])
    puts "ok 330 HEP_OK_TOKEN"
    check(331, ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"])
    puts "ok 331 HEP_OK_TOKEN"
    check(332, ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp", "foxQrStUv", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp", "foxQrStUv", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKKlMnOp", "HijKlMnOp", "foxQrStUv", "HijKlMnOp"])
    puts "ok 332 HEP_OK_TOKEN"
    check(333, ["abcdefg", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "qrstuv", "wxyz"])
    puts "ok 333 HEP_OK_TOKEN"
    check(334, ["qrtstuv", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"], ["qrtstuv", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"], ["qrtstuv", "datqrstuve", "banana", "cherry", "date", "cherhry", "Lorem"])
    puts "ok 334 HEP_OK_TOKEN"
    check(335, ["abcdefg", "wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop"], ["abcdefg", "wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop"], ["abcdefg", "wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop"])
    puts "ok 335 HEP_OK_TOKEN"
    check(336, ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmnop", "hijklmnop"])
    puts "ok 336 HEP_OK_TOKEN"
    check(337, ["AbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp"])
    puts "ok 337 HEP_OK_TOKEN"
    check(338, ["abcdefg", "hijkHijKlMnOpnlmnop", "qrstuv", "5678hello9", "qrstuv"], ["abcdefg", "hijkHijKlMnOpnlmnop", "qrstuv", "5678hello9", "qrstuv"], ["abcdefg", "hijkHijKlMnOpnlmnop", "qrstuv", "5678hello9", "qrstuv"])
    puts "ok 338 HEP_OK_TOKEN"
    check(339, ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"])
    puts "ok 339 HEP_OK_TOKEN"
    check(340, ["1elit0", "wxyhijklmnop", "987650", "wxyhijklmnop"], ["1elit0", "wxyhijklmnop", "987650", "wxyhijklmnop"], ["1elit0", "wxyhijklmnop", "987650", "wxyhijklmnop"])
    puts "ok 340 HEP_OK_TOKEN"
    check(341, ["The", "UuVvWwXxYZzz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz"], ["The", "UuVvWwXxYZzz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz"], ["The", "UuVvWwXxYZzz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxovrz"])
    puts "ok 341 HEP_OK_TOKEN"
    check(342, ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "chehrry", "Lorem", "date", "Lorem", "cherry", "Lorem", "date"], ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "chehrry", "Lorem", "date", "Lorem", "cherry", "Lorem", "date"], ["QrStUvWxyZ", "cherHijKlry", "5678hello9", "chehrry", "Lorem", "date", "Lorem", "cherry", "Lorem", "date"])
    puts "ok 342 HEP_OK_TOKEN"
    check(343, ["worwld", "hello", "world"], ["worwld", "hello", "world"], ["worwld", "hello", "world"])
    puts "ok 343 HEP_OK_TOKEN"
    check(344, ["how", "quick", "are", "hothe", "yoU"], ["how", "quick", "are", "hothe", "yoU"], ["how", "quick", "are", "hothe", "yoU"])
    puts "ok 344 HEP_OK_TOKEN"
    check(345, ["aworoldbcdefg", "hijklmnop", "qrstuv"], ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"], ["aworoldbcdefg", "hijklmnop", "qrstuv"])
    puts "ok 345 HEP_OK_TOKEN"
    check(346, ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 346 HEP_OK_TOKEN"
    check(347, ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hijklmnop", "hijklmnop", "wxyz", "hijklmnop", "hijklmnop"])
    puts "ok 347 HEP_OK_TOKEN"
    check(348, ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hotehe", "hijklmnop", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hotehe", "hijklmnop", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "qrstuv", "i", "wxyz", "hotehe", "hijklmnop", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"])
    puts "ok 348 HEP_OK_TOKEN"
    check(349, ["", "banana", "cheerry", "cherry", "Lorem", "date", "ddate", "Lorem"], ["", "banana", "cheerry", "cherry", "Lorem", "date", "ddate", "Lorem"], ["", "banana", "cheerry", "cherry", "Lorem", "date", "ddate", "Lorem"])
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz"], ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz"], ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz"])
    puts "ok 350 HEP_OK_TOKEN"
    check(351, ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"], ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date"])
    puts "ok 351 HEP_OK_TOKEN"
    check(352, ["UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "HijKl", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0the", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "HijKl", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0the", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "HijKl", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxoverz", "1elit0the", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 352 HEP_OK_TOKEN"
    check(353, ["Appplle", "hi", "Appple"], ["Appplle", "hi", "Appple"], ["Appplle", "hi", "Appple"])
    puts "ok 353 HEP_OK_TOKEN"
    check(354, ["HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "1234567890", "1234567890"], ["HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "1234567890", "1234567890"], ["HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "1234567890", "1234567890"])
    puts "ok 354 HEP_OK_TOKEN"
    check(355, ["datte", "", "banana", "cherry", "Lorem", "date", "Lorem"], ["datte", "", "banana", "cherry", "Lorem", "date", "Lorem"], ["datte", "", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 355 HEP_OK_TOKEN"
    check(356, [], ["hi"], [])
    puts "ok 356 HEP_OK_TOKEN"
    check(357, ["abcdefg", "hijklmnop", "abcdefgg", "Lorem"], ["abcdefg", "hijklmnop", "abcdefgg", "Lorem"], ["abcdefg", "hijklmnop", "abcdefgg", "Lorem"])
    puts "ok 357 HEP_OK_TOKEN"
    check(358, ["brrown", "brrrown", "datebrrrown", "brown"], ["brrown", "brrrown", "datebrrrown", "brown"], ["brrown", "brrrown", "datebrrrown", "brown"])
    puts "ok 358 HEP_OK_TOKEN"
    check(359, ["HELLO", "1elit0", "YOU"], ["HELLO", "1elit0", "YOU"], ["HELLO", "1elit0", "YOU"])
    puts "ok 359 HEP_OK_TOKEN"
    check(360, ["hello", "world"], ["hello", "world"], ["hello", "world"])
    puts "ok 360 HEP_OK_TOKEN"
    check(361, ["12345", "56789", "12345", "56789"], ["12345", "56789", "12345", "56789"], ["12345", "56789", "12345", "56789"])
    puts "ok 361 HEP_OK_TOKEN"
    check(362, ["", "datqrstuve", "jumpste", "chherry", "date", "Lorem"], ["", "datqrstuve", "jumpste", "chherry", "date", "Lorem"], ["", "datqrstuve", "jumpste", "chherry", "date", "Lorem"])
    puts "ok 362 HEP_OK_TOKEN"
    check(363, ["", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"], ["", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"], ["", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"])
    puts "ok 363 HEP_OK_TOKEN"
    check(364, ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry", "date"], ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry", "date"], ["", "datqrstuve", "banana", "cherry", "date", "cherry", "cherry", "date"])
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ["abcdefg", "hijknlmnop", "hijknlmnop", "wxyz"], ["abcdefg", "hijknlmnop", "hijknlmnop", "wxyz"], ["abcdefg", "hijknlmnop", "hijknlmnop", "wxyz"])
    puts "ok 365 HEP_OK_TOKEN"
    check(366, ["Appplehow", "how", "quick", "are", "yoU"], ["Appplehow", "how", "quick", "are", "yoU"], ["Appplehow", "how", "quick", "are", "yoU"])
    puts "ok 366 HEP_OK_TOKEN"
    check(367, ["brrown", "brQrAppleStUvWxyZown", "brrrown", "brown"], ["brrown", "brQrAppleStUvWxyZown", "brrrown", "brown"], ["brrown", "brQrAppleStUvWxyZown", "brrrown", "brown"])
    puts "ok 367 HEP_OK_TOKEN"
    check(368, ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "Lorem", "date", "Loorem"], ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "Lorem", "date", "Loorem"], ["Loorem", "", "ddate", "datqrstuve", "LoremWxworldyZ", "Lorem", "date", "Loorem"])
    puts "ok 368 HEP_OK_TOKEN"
    check(369, ["Lorem", "brrown", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet", "ipsum"], ["Lorem", "brrown", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet", "ipsum"], ["Lorem", "brrown", "ipsum", "dolor", "sit", "amet", "consectetur", "over", "elit", "amet", "ipsum"])
    puts "ok 369 HEP_OK_TOKEN"
    check(370, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ"])
    puts "ok 370 HEP_OK_TOKEN"
    check(371, ["abcdefg", "hijklnmnop", "qrstuv", "wxyz", "qrstuDatev", "abcdefg"], ["abcdefg", "hijklnmnop", "qrstuv", "wxyz", "qrstuDatev", "abcdefg"], ["abcdefg", "hijklnmnop", "qrstuv", "wxyz", "qrstuDatev", "abcdefg"])
    puts "ok 371 HEP_OK_TOKEN"
    check(372, ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"])
    puts "ok 372 HEP_OK_TOKEN"
    check(373, ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", "", "yoU"], ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", "", "yoU"], ["", "datqrstuve", "banana", "hi", "cherry", "date", "yoU", "Lorem", "cherry", "", "", "yoU"])
    puts "ok 373 HEP_OK_TOKEN"
    check(374, ["", "banana", "jumpste", "cherry", "date", "jue", "Lorem", "cherry"], ["", "banana", "jumpste", "cherry", "date", "jue", "Lorem", "cherry"], ["", "banana", "jumpste", "cherry", "date", "jue", "Lorem", "cherry"])
    puts "ok 374 HEP_OK_TOKEN"
    check(375, ["brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"], ["brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"], ["brown", "fox", "lazipsumy", "jumps", "the", "lazy", "dog"])
    puts "ok 375 HEP_OK_TOKEN"
    check(376, ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "WxworldyZ", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 376 HEP_OK_TOKEN"
    check(377, ["nAadipiscingbCdEfG", "HijKlMnp"], ["nAadipiscingbCdEfG", "HijKlMnp"], ["nAadipiscingbCdEfG", "HijKlMnp"])
    puts "ok 377 HEP_OK_TOKEN"
    check(378, ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"])
    puts "ok 378 HEP_OK_TOKEN"
    check(379, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""])
    puts "ok 379 HEP_OK_TOKEN"
    check(380, ["1elHELLHarecherhryOit0", "world", "hohw", "are", "you", "are"], ["1elHELLHarecherhryOit0", "world", "hohw", "are", "you", "are"], ["1elHELLHarecherhryOit0", "world", "hohw", "are", "you", "are"])
    puts "ok 380 HEP_OK_TOKEN"
    check(381, ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 381 HEP_OK_TOKEN"
    check(382, ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 382 HEP_OK_TOKEN"
    check(383, ["hello", "hellHijKlMnOipo", "world", "hohw", "are", "you", "hohw"], ["hello", "hellHijKlMnOipo", "world", "hohw", "are", "you", "hohw"], ["hello", "hellHijKlMnOipo", "world", "hohw", "are", "you", "hohw"])
    puts "ok 383 HEP_OK_TOKEN"
    check(384, ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry"], ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry"], ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry"])
    puts "ok 384 HEP_OK_TOKEN"
    check(385, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 385 HEP_OK_TOKEN"
    check(386, ["5678hello9"], ["5678hello9"], ["5678hello9"])
    puts "ok 386 HEP_OK_TOKEN"
    check(387, ["ipsum", "am", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit", "adipiscing", "sit"], ["ipsum", "am", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit", "adipiscing", "sit"], ["ipsum", "am", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit", "adipiscing", "sit"])
    puts "ok 387 HEP_OK_TOKEN"
    check(388, ["hello", "worwld", "how", "are", "you", "adidolorhow", "you"], ["hello", "worwld", "how", "are", "you", "adidolorhow", "you"], ["hello", "worwld", "how", "are", "you", "adidolorhow", "you"])
    puts "ok 388 HEP_OK_TOKEN"
    check(389, ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "wxyhijklmnop"])
    puts "ok 389 HEP_OK_TOKEN"
    check(390, ["AbCdEfG", "HijKlMnOp", "QrSUtUv", "WxyZ", "AbCdEfG"], ["AbCdEfG", "HijKlMnOp", "QrSUtUv", "WxyZ", "AbCdEfG"], ["AbCdEfG", "HijKlMnOp", "QrSUtUv", "WxyZ", "AbCdEfG"])
    puts "ok 390 HEP_OK_TOKEN"
    check(391, ["worold", "hello", "world", "how", "are", "you"], ["worold", "hello", "world", "how", "are", "you"], ["worold", "hello", "world", "how", "are", "you"])
    puts "ok 391 HEP_OK_TOKEN"
    check(392, ["", "banana", "cherry", "date"], ["", "banana", "cherry", "date"], ["", "banana", "cherry", "date"])
    puts "ok 392 HEP_OK_TOKEN"
    check(393, ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["5678hello9", "The", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "UuVvWwXxYyZz", "UuVvWwXxYyZz"])
    puts "ok 393 HEP_OK_TOKEN"
    check(394, ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "qrtstutv", "qrstuvv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "qrtstutv", "qrstuvv", "hijklmnop", "qrstuv", "wxyz"], ["date98765432170", "tqrtstuv", "dolor", "qrtstuv", "qrtstutv", "qrstuvv", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 394 HEP_OK_TOKEN"
    check(395, ["heeollo", "world", "HELLO", "are", "you"], ["heeollo", "world", "HELLO", "are", "you"], ["heeollo", "world", "HELLO", "are", "you"])
    puts "ok 395 HEP_OK_TOKEN"
    check(396, ["abcdefg", "qrstuuv", "qrstuv", "wxyz"], ["abcdefg", "qrstuuv", "qrstuv", "wxyz"], ["abcdefg", "qrstuuv", "qrstuv", "wxyz"])
    puts "ok 396 HEP_OK_TOKEN"
    check(397, ["abcdefg", "hijklmnop", "qrstuv", "qrstuv"], ["AadipiscingbCdEfG", "HijKlMnOp", "WxyZ"], ["abcdefg", "hijklmnop", "qrstuv", "qrstuv"])
    puts "ok 397 HEP_OK_TOKEN"
    check(398, ["apple", "banana", "date98765432170", "date"], ["apple", "banana", "date98765432170", "date"], ["apple", "banana", "date98765432170", "date"])
    puts "ok 398 HEP_OK_TOKEN"
    check(399, ["brrown", "brrrown", "datebrrrown", "brown", "datebrrrown"], ["brrown", "brrrown", "datebrrrown", "brown", "datebrrrown"], ["brrown", "brrrown", "datebrrrown", "brown", "datebrrrown"])
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, ["hello", "world", "how", "you", "how", "you"], ["hello", "world", "how", "you", "how", "you"], ["hello", "world", "how", "you", "how", "you"])
    puts "ok 400 HEP_OK_TOKEN"
    check(401, ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "WxyZ"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "WxyZ"], ["WxyZ", "hello", "AadipiscingbCdEfG", "hello", "WxyZ"])
    puts "ok 401 HEP_OK_TOKEN"
    check(402, ["", "datqrstuve", "am", "banana", "hi", "cherry", "date", "yoU", "cherry", "", "ARE"], ["", "datqrstuve", "am", "banana", "hi", "cherry", "date", "yoU", "cherry", "", "ARE"], ["", "datqrstuve", "am", "banana", "hi", "cherry", "date", "yoU", "cherry", "", "ARE"])
    puts "ok 402 HEP_OK_TOKEN"
    check(403, ["", "banana", "date", "date"], ["", "banana", "date", "date"], ["", "banana", "date", "date"])
    puts "ok 403 HEP_OK_TOKEN"
    check(404, ["hbrrrownijklmnop", "qrsworldtuv", "qrsworldtuv"], ["hbrrrownijklmnop", "qrsworldtuv", "qrsworldtuv"], ["hbrrrownijklmnop", "qrsworldtuv", "qrsworldtuv"])
    puts "ok 404 HEP_OK_TOKEN"
    check(405, ["apple", "banana", "cherry", "date", "banana"], ["apple", "banana", "cherry", "date", "banana"], ["apple", "banana", "cherry", "date", "banana"])
    puts "ok 405 HEP_OK_TOKEN"
    check(406, ["aAadipiscingbCdEfGdipiscing", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmn"], ["aAadipiscingbCdEfGdipiscing", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmn"], ["aAadipiscingbCdEfGdipiscing", "abcdefg", "hijklmnop", "qrsworldtuv", "qrsworldtuv", "hijklmn"])
    puts "ok 406 HEP_OK_TOKEN"
    check(407, ["hothe", "hijknlmnop", "qrstuv", "hijknlmnop"], ["hothe", "hijknlmnop", "qrstuv", "hijknlmnop"], ["hothe", "hijknlmnop", "qrstuv", "hijknlmnop"])
    puts "ok 407 HEP_OK_TOKEN"
    check(408, ["fox", "qrstuv", "UuVvWwXxYyZz", "wxyz"], ["fox", "qrstuv", "UuVvWwXxYyZz", "wxyz"], ["fox", "qrstuv", "UuVvWwXxYyZz", "wxyz"])
    puts "ok 408 HEP_OK_TOKEN"
    check(409, ["Loorem", "1elit0the", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "1elit0the", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"], ["Loorem", "1elit0the", "", "LoremWxworldyZ", "date", "Lorem", "datqrstuve", "date"])
    puts "ok 409 HEP_OK_TOKEN"
    check(410, ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you", "1elHWxydolorZELLHOit0"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you", "1elHWxydolorZELLHOit0"], ["1elHELLHOit0", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "you", "1elHWxydolorZELLHOit0"])
    puts "ok 410 HEP_OK_TOKEN"
    check(411, ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789"])
    puts "ok 411 HEP_OK_TOKEN"
    check(412, ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "cherr"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "cherr"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "cherr"])
    puts "ok 412 HEP_OK_TOKEN"
    check(413, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"])
    puts "ok 413 HEP_OK_TOKEN"
    check(414, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "TTThehe", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ", "HijKlMnOip"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "TTThehe", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ", "HijKlMnOip"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "TThe", "qudate98765432170", "UuVvWwXxYyZz", "TTThehe", "QadidolorghowWxyZ", "HijKlMnOp", "QrStUvWxyZ", "HijKlMnOip"])
    puts "ok 414 HEP_OK_TOKEN"
    check(415, ["HijKlMMnOp", "Q", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMMnOp", "Q", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HijKlMMnOp", "Q", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 415 HEP_OK_TOKEN"
    check(416, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "qrstuv", "wxyz"], ["abcdefg", "qrstuv", "wxyz"])
    puts "ok 416 HEP_OK_TOKEN"
    check(417, ["rqrsuv", "abcdefg", "", "rqrstuv", "wxyz", ""], ["rqrsuv", "abcdefg", "", "rqrstuv", "wxyz", ""], ["rqrsuv", "abcdefg", "", "rqrstuv", "wxyz", ""])
    puts "ok 417 HEP_OK_TOKEN"
    check(418, ["LO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"], ["LO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"], ["LO", "1elHELLHOit0", "WORLD", "Y1elHELLHOit0OU"])
    puts "ok 418 HEP_OK_TOKEN"
    check(419, ["hello", "world", "HELLO", "are", "you", "how"], ["hello", "world", "HELLO", "are", "you", "how"], ["hello", "world", "HELLO", "are", "you", "how"])
    puts "ok 419 HEP_OK_TOKEN"
    check(420, ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve", "date"], ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve", "date"], ["", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve", "date"])
    puts "ok 420 HEP_OK_TOKEN"
    check(421, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 421 HEP_OK_TOKEN"
    check(422, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "Lorem", "elit", "Lorem"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 422 HEP_OK_TOKEN"
    check(423, ["bananhijkHijKlMnOpnlmnop", "", "banana", "cherry", "Lorem", "date", "Lorem"], ["bananhijkHijKlMnOpnlmnop", "", "banana", "cherry", "Lorem", "date", "Lorem"], ["bananhijkHijKlMnOpnlmnop", "", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 423 HEP_OK_TOKEN"
    check(424, ["arecherhryHijKlMnp", "nAadipiscingbCdEfG", "HijKlMnp"], ["arecherhryHijKlMnp", "nAadipiscingbCdEfG", "HijKlMnp"], ["arecherhryHijKlMnp", "nAadipiscingbCdEfG", "HijKlMnp"])
    puts "ok 424 HEP_OK_TOKEN"
    check(425, ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "wxyconsecteturz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "wxyconsecteturz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "wxyconsecteturz", "HijKlMnOp"])
    puts "ok 425 HEP_OK_TOKEN"
    check(426, ["cMrzFFoMlp", "", "banana", "cherry", "Lorem", "cherry"], ["cMrzFFoMlp", "", "banana", "cherry", "Lorem", "cherry"], ["cMrzFFoMlp", "", "banana", "cherry", "Lorem", "cherry"])
    puts "ok 426 HEP_OK_TOKEN"
    check(427, ["HijKlMnlOp", "AdbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp", "HijKlMnlOp"], ["HijKlMnlOp", "AdbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp", "HijKlMnlOp"], ["HijKlMnlOp", "AdbCdEfG", "HijKlMnOp", "QrStUv", "HijKlMnOp", "HijKlMnlOp"])
    puts "ok 427 HEP_OK_TOKEN"
    check(428, ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 428 HEP_OK_TOKEN"
    check(429, ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "12345"])
    puts "ok 429 HEP_OK_TOKEN"
    check(430, ["qdogrstuv", "abcdefg", "qrstuv", "5678hello9", "qrstuv", "qrstuv", "qdogrstuv"], ["qdogrstuv", "abcdefg", "qrstuv", "5678hello9", "qrstuv", "qrstuv", "qdogrstuv"], ["qdogrstuv", "abcdefg", "qrstuv", "5678hello9", "qrstuv", "qrstuv", "qdogrstuv"])
    puts "ok 430 HEP_OK_TOKEN"
    check(431, ["cherryarecherhry", "QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"], ["cherryarecherhry", "QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"], ["cherryarecherhry", "QrStUv9876543210WxyZ", "banana", "cherry", "Lorem", "date", "Lorem"])
    puts "ok 431 HEP_OK_TOKEN"
    check(432, ["The", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp", "QrStUvWxyZ"])
    puts "ok 432 HEP_OK_TOKEN"
    check(433, ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "AREwxyz", "Lorem", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "AREwxyz", "Lorem", "date"], ["Loorem", "", "datqrstuve", "LoremWxworldyZ", "AREwxyz", "Lorem", "date"])
    puts "ok 433 HEP_OK_TOKEN"
    check(434, ["1elHELLHarecherhryOit0", "world", "hohw", "you", "are"], ["1elHELLHarecherhryOit0", "world", "hohw", "you", "are"], ["1elHELLHarecherhryOit0", "world", "hohw", "you", "are"])
    puts "ok 434 HEP_OK_TOKEN"
    check(435, ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "698765432170"], ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "698765432170"], ["98765432170", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "698765432170"])
    puts "ok 435 HEP_OK_TOKEN"
    check(436, ["", "thee", "cherry", "Lorem", "date", "Lodogrem"], ["", "thee", "cherry", "Lorem", "date", "Lodogrem"], ["", "thee", "cherry", "Lorem", "date", "Lodogrem"])
    puts "ok 436 HEP_OK_TOKEN"
    check(437, ["hothe", "hello", "AadipiscingbCdEfG", "hellobrownThe", "hello"], ["hothe", "hello", "AadipiscingbCdEfG", "hellobrownThe", "hello"], ["hothe", "hello", "AadipiscingbCdEfG", "hellobrownThe", "hello"])
    puts "ok 437 HEP_OK_TOKEN"
    check(438, ["apple", "banana", "cheyrry", "cherry", "date", "banana"], ["apple", "banana", "cheyrry", "cherry", "date", "banana"], ["apple", "banana", "cheyrry", "cherry", "date", "banana"])
    puts "ok 438 HEP_OK_TOKEN"
    check(439, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit", "ipsum"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit", "ipsum"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "elit", "ipsum"])
    puts "ok 439 HEP_OK_TOKEN"
    check(440, ["", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""], ["", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""], ["", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", ""])
    puts "ok 440 HEP_OK_TOKEN"
    check(441, ["", "datqrstuve", "am", "banana", "hi", "cherry", "yoU", "cherry", "", "AARE"], ["", "datqrstuve", "am", "banana", "hi", "cherry", "yoU", "cherry", "", "AARE"], ["", "datqrstuve", "am", "banana", "hi", "cherry", "yoU", "cherry", "", "AARE"])
    puts "ok 441 HEP_OK_TOKEN"
    check(442, ["sit", "HijKlMnOp", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["sit", "HijKlMnOp", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["sit", "HijKlMnOp", "QrStUvWxyZ", "UuVvWwXxYyZz"])
    puts "ok 442 HEP_OK_TOKEN"
    check(443, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "Lorem", "datqrstuve"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "Lorem", "datqrstuve"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "Lorem", "datqrstuve"])
    puts "ok 443 HEP_OK_TOKEN"
    check(444, ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"], ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "date", "Lorem", "datqrstuve"])
    puts "ok 444 HEP_OK_TOKEN"
    check(445, ["brrown", "brrrown", "datebrrrnown", "qdogrstuv", "brown", "datebrrrnown"], ["brrown", "brrrown", "datebrrrnown", "qdogrstuv", "brown", "datebrrrnown"], ["brrown", "brrrown", "datebrrrnown", "qdogrstuv", "brown", "datebrrrnown"])
    puts "ok 445 HEP_OK_TOKEN"
    check(446, ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "rbe", "Lm", "datqrstuve", "date"], ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "rbe", "Lm", "datqrstuve", "date"], ["Loorem", "ThQrStUvWHijKlMnOpxyZ", "LoremWxworldyZ", "date", "Lorem", "rbe", "Lm", "datqrstuve", "date"])
    puts "ok 446 HEP_OK_TOKEN"
    check(447, ["i", "WxyZ", "AadipiscingbCdEfG"], ["i", "WxyZ", "AadipiscingbCdEfG"], ["i", "WxyZ", "AadipiscingbCdEfG"])
    puts "ok 447 HEP_OK_TOKEN"
    check(448, ["", "datqrstuve", "banana", "cyherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cyherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"], ["", "datqrstuve", "banana", "cyherry", "Lorem", "Thedate", "cherry", "cherry", "cherry"])
    puts "ok 448 HEP_OK_TOKEN"
    check(449, ["", "banana", "cheerry", "cherry", "Lorem", "Apple", "date", "ddate", "Lorem", "banana"], ["", "banana", "cheerry", "cherry", "Lorem", "Apple", "date", "ddate", "Lorem", "banana"], ["", "banana", "cheerry", "cherry", "Lorem", "Apple", "date", "ddate", "Lorem", "banana"])
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv", "abcdefg"], ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv", "abcdefg"], ["abcdefg", "hijklmnop", "ThQrStUvWHijKlMnOpxyZ", "qrsworldtuv", "abcdefg"])
    puts "ok 450 HEP_OK_TOKEN"
    check(451, ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""], ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""], ["LoorecherHijKlrym", "", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""])
    puts "ok 451 HEP_OK_TOKEN"
    check(452, ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv"], ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv"], ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv"])
    puts "ok 452 HEP_OK_TOKEN"
    check(453, ["1eli0", "HELLO", "1elit0", "YOU"], ["1eli0", "HELLO", "1elit0", "YOU"], ["1eli0", "HELLO", "1elit0", "YOU"])
    puts "ok 453 HEP_OK_TOKEN"
    check(454, ["1elit0i", "hello", "world", "how", "are", "hello"], ["1elit0i", "hello", "world", "how", "are", "hello"], ["1elit0i", "hello", "world", "how", "are", "hello"])
    puts "ok 454 HEP_OK_TOKEN"
    check(455, ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit"])
    puts "ok 455 HEP_OK_TOKEN"
    check(456, ["Lorem", "ipsum", "dolor", "amet", "consectetur", "Lorem", "elit", "elit"], ["Lorem", "ipsum", "dolor", "amet", "consectetur", "Lorem", "elit", "elit"], ["Lorem", "ipsum", "dolor", "amet", "consectetur", "Lorem", "elit", "elit"])
    puts "ok 456 HEP_OK_TOKEN"
    check(457, ["Lorem", "brrown", "ipsum", "dolor", "sit", "brrrown", "amet", "consectetur", "over", "elit", "amet", "ipsum"], ["Lorem", "brrown", "ipsum", "dolor", "sit", "brrrown", "amet", "consectetur", "over", "elit", "amet", "ipsum"], ["Lorem", "brrown", "ipsum", "dolor", "sit", "brrrown", "amet", "consectetur", "over", "elit", "amet", "ipsum"])
    puts "ok 457 HEP_OK_TOKEN"
    check(458, ["The", "AadipiscingbCdEfG", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"], ["The", "AadipiscingbCdEfG", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"], ["The", "AadipiscingbCdEfG", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "HijKlMnOp"])
    puts "ok 458 HEP_OK_TOKEN"
    check(459, ["admin"], ["are", "yoU"], ["admin"])
    puts "ok 459 HEP_OK_TOKEN"
    check(460, ["hello", "world", "worldworld", "are", "worldworld"], ["HELLO", "WORLD", "AERE", "YOU"], ["HELLO", "WORLD", "AERE", "YOU"])
    puts "ok 460 HEP_OK_TOKEN"
    check(461, ["hello", "world", "hohw", "worldd", "are", "1elit0you", "hohw"], ["hello", "world", "hohw", "worldd", "are", "1elit0you", "hohw"], ["hello", "world", "hohw", "worldd", "are", "1elit0you", "hohw"])
    puts "ok 461 HEP_OK_TOKEN"
    check(462, ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXUuVvWwXxovrzyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXUuVvWwXxovrzyZz"], ["The", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXUuVvWwXxovrzyZz"])
    puts "ok 462 HEP_OK_TOKEN"
    check(463, ["apple", "baanana", "cheyrry", "cherry", "date", "banana"], ["apple", "baanana", "cheyrry", "cherry", "date", "banana"], ["apple", "baanana", "cheyrry", "cherry", "date", "banana"])
    puts "ok 463 HEP_OK_TOKEN"
    check(464, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"])
    puts "ok 464 HEP_OK_TOKEN"
    check(465, ["hello", "world", "how", "are", "you"], ["lazy", "HELLO", "WORLD", "HOW", "ARE", "YOU"], ["hello", "world", "how", "are", "you"])
    puts "ok 465 HEP_OK_TOKEN"
    check(466, ["ohow", "hello", "world", "how", "are", "you", "adidolorghow"], ["ohow", "hello", "world", "how", "are", "you", "adidolorghow"], ["ohow", "hello", "world", "how", "are", "you", "adidolorghow"])
    puts "ok 466 HEP_OK_TOKEN"
    check(467, ["AbCdEQrStUvWHijKlMnOpxyZfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0"])
    puts "ok 467 HEP_OK_TOKEN"
    check(468, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ", "AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 468 HEP_OK_TOKEN"
    check(469, ["AbCcherrydEfG", "QrStUv", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"], ["AbCcherrydEfG", "QrStUv", "wxyz", "HijKlMnOp", "HijKl", "HijKlMnOp"])
    puts "ok 469 HEP_OK_TOKEN"
    check(470, ["LO", "WORLD", "1elit0", "YOU"], ["LO", "WORLD", "1elit0", "YOU"], ["LO", "WORLD", "1elit0", "YOU"])
    puts "ok 470 HEP_OK_TOKEN"
    check(471, ["brrown", "brnown", "brown"], ["brrown", "brnown", "brown"], ["brrown", "brnown", "brown"])
    puts "ok 471 HEP_OK_TOKEN"
    check(472, ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "qrsworldtuv", "hijklnmnop", "9876543210", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "qrsworldtuv", "hijklnmnop", "9876543210", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "qrsworldtuv", "hijklnmnop", "9876543210", "hijklmnop"])
    puts "ok 472 HEP_OK_TOKEN"
    check(473, ["ii", "i", "admin"], ["how", "are"], ["how", "are"])
    puts "ok 473 HEP_OK_TOKEN"
    check(474, ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG"])
    puts "ok 474 HEP_OK_TOKEN"
    check(475, ["AbCdEf", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["AbCdEf", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["AbCdEf", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "UuVvWwXxYyZz"])
    puts "ok 475 HEP_OK_TOKEN"
    check(476, ["apple", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"], ["apple", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"], ["apple", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"])
    puts "ok 476 HEP_OK_TOKEN"
    check(477, ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz"])
    puts "ok 477 HEP_OK_TOKEN"
    check(478, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], ["AbCdEfG", "HijKlMnOp", "WxyZ"], ["AbCdEfG", "HijKlMnOp", "WxyZ"])
    puts "ok 478 HEP_OK_TOKEN"
    check(479, ["wxyconsecteturz", "hijklmnop", "HELLO", "i", "wxyz", "hotehe", "hijklmnop", "ZWxyZ", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "HELLO", "i", "wxyz", "hotehe", "hijklmnop", "ZWxyZ", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"], ["wxyconsecteturz", "hijklmnop", "HELLO", "i", "wxyz", "hotehe", "hijklmnop", "ZWxyZ", "hijklmnop", "hijklmnoYOU", "wxyz", "hijklmnop", "hijklmnop"])
    puts "ok 479 HEP_OK_TOKEN"
    check(480, ["Loorem", "elit", "", "ddate", "datqrstuve", "date", "Lorem", "date", "date"], ["Loorem", "elit", "", "ddate", "datqrstuve", "date", "Lorem", "date", "date"], ["Loorem", "elit", "", "ddate", "datqrstuve", "date", "Lorem", "date", "date"])
    puts "ok 480 HEP_OK_TOKEN"
    check(481, ["", "datqrstuve", "banana", "cherry", "Lorem", "cherryyyou", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "cherryyyou", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"], ["", "datqrstuve", "banana", "cherry", "Lorem", "cherryyyou", "date", "cherryyou", "cherry", "cherry", "cherry", "datqrstuve"])
    puts "ok 481 HEP_OK_TOKEN"
    check(482, ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry", "cherryarecherhry"], ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry", "cherryarecherhry"], ["", "datqrstuve", "banana", "cherryarecherhry", "date", "cherry", "cherryarecherhry"])
    puts "ok 482 HEP_OK_TOKEN"
    check(483, ["AbCdEffG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOip"], ["AbCdEffG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOip"], ["AbCdEffG", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOip"])
    puts "ok 483 HEP_OK_TOKEN"
    check(484, ["Lorem", "ipsum", "dolor", "sit", "consectetur", "adidolorg", "elit"], ["Lorem", "ipsum", "dolor", "sit", "consectetur", "adidolorg", "elit"], ["Lorem", "ipsum", "dolor", "sit", "consectetur", "adidolorg", "elit"])
    puts "ok 484 HEP_OK_TOKEN"
    check(485, ["qrsworldv", "LoorecherHijKlrym", "", "qrsworldtuv", "LoremWxworldyZ", "date", "Lorem", "date", "", "Lorem"], ["qrsworldv", "LoorecherHijKlrym", "", "qrsworldtuv", "LoremWxworldyZ", "date", "Lorem", "date", "", "Lorem"], ["qrsworldv", "LoorecherHijKlrym", "", "qrsworldtuv", "LoremWxworldyZ", "date", "Lorem", "date", "", "Lorem"])
    puts "ok 485 HEP_OK_TOKEN"
    check(486, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "brQrAppleStUvWxyZown", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "brQrAppleStUvWxyZown", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890", "brQrAppleStUvWxyZown", "1elit0", "QrStUvWxyZ"])
    puts "ok 486 HEP_OK_TOKEN"
    check(487, ["abcdefg", "abcdefgg", "hijklmnop", "Lorem", "abcdefg"], ["abcdefg", "abcdefgg", "hijklmnop", "Lorem", "abcdefg"], ["abcdefg", "abcdefgg", "hijklmnop", "Lorem", "abcdefg"])
    puts "ok 487 HEP_OK_TOKEN"
    check(488, ["WWxyxZ", "WxyxZ"], ["WWxyxZ", "WxyxZ"], ["WWxyxZ", "WxyxZ"])
    puts "ok 488 HEP_OK_TOKEN"
    check(489, ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp"])
    puts "ok 489 HEP_OK_TOKEN"
    check(490, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appplle", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appplle", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "Appplle", "UuVvWw", "1234567890", "QrStUvWxyZ", "1elit0", "QrStUvWxyZ"])
    puts "ok 490 HEP_OK_TOKEN"
    check(491, ["WxlazllyyxZ", "WxyxZ"], ["WxlazllyyxZ", "WxyxZ"], ["WxlazllyyxZ", "WxyxZ"])
    puts "ok 491 HEP_OK_TOKEN"
    check(492, ["", "datqrstuve", "banana", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"], ["", "datqrstuve", "banana", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"], ["", "datqrstuve", "banana", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"])
    puts "ok 492 HEP_OK_TOKEN"
    check(493, ["abcdefg", "hijklmnop", "qrstuv", "himnop", "wxyz", "hijklmnop", "hijklmnop", "abcdefg"], ["HijKlMnOp", "hcherry", "QrStUv", "WxyZ"], ["HijKlMnOp", "hcherry", "QrStUv", "WxyZ"])
    puts "ok 493 HEP_OK_TOKEN"
    check(494, ["Lorem", "ipsum", "doworldworldlor", "sit", "amet", "iipsum", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "doworldworldlor", "sit", "amet", "iipsum", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "doworldworldlor", "sit", "amet", "iipsum", "consectetur", "adipiscing", "elit"])
    puts "ok 494 HEP_OK_TOKEN"
    check(495, ["AbCdEfG", "HijKlMnOp", "worldd", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "worldd", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "worldd", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "HijKlMnOp"])
    puts "ok 495 HEP_OK_TOKEN"
    check(496, ["datte", "banana", "cherry", "Lorem", "date", "Lorem", ""], ["datte", "banana", "cherry", "Lorem", "date", "Lorem", ""], ["datte", "banana", "cherry", "Lorem", "date", "Lorem", ""])
    puts "ok 496 HEP_OK_TOKEN"
    check(497, ["are", "datqrstuve", "banana", "cherry", "date", "cherry", "date"], ["are", "datqrstuve", "banana", "cherry", "date", "cherry", "date"], ["are", "datqrstuve", "banana", "cherry", "date", "cherry", "date"])
    puts "ok 497 HEP_OK_TOKEN"
    check(498, ["cabcdefg", "hijklmnop", "qrstuvwxy", "z"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "heollo", "1234567890"], ["cabcdefg", "hijklmnop", "qrstuvwxy", "z"])
    puts "ok 498 HEP_OK_TOKEN"
    check(499, ["hello", "worwld", "qdogrstuvhow", "are", "you", "adidolorhow", "you"], ["hello", "worwld", "qdogrstuvhow", "are", "you", "adidolorhow", "you"], ["hello", "worwld", "qdogrstuvhow", "are", "you", "adidolorhow", "you"])
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, ["LO", "WORLD", "1elit0", "YOU", "YOU"], ["LO", "WORLD", "1elit0", "YOU", "YOU"], ["LO", "WORLD", "1elit0", "YOU", "YOU"])
    puts "ok 500 HEP_OK_TOKEN"
    check(501, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AbCdEAbCdEffG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["hijknlmnop", "qrstuv", "5678hello9"], ["hijknlmnop", "qrstuv", "5678hello9"])
    puts "ok 501 HEP_OK_TOKEN"
    check(502, ["hello", "worwld", "how", "are", "uyou", "you", "adidolorhow", "you"], ["hello", "worwld", "how", "are", "uyou", "you", "adidolorhow", "you"], ["hello", "worwld", "how", "are", "uyou", "you", "adidolorhow", "you"])
    puts "ok 502 HEP_OK_TOKEN"
    check(503, ["hello", "world", "HELLO", "are", "you", "how", "are"], ["hello", "world", "HELLO", "are", "you", "how", "are"], ["hello", "world", "HELLO", "are", "you", "how", "are"])
    puts "ok 503 HEP_OK_TOKEN"
    check(504, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "The"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "The"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "The"])
    puts "ok 504 HEP_OK_TOKEN"
    check(505, ["hello", "world", "HELLO", "are", "you", "a", "how"], ["hello", "world", "HELLO", "are", "you", "a", "how"], ["hello", "world", "HELLO", "are", "you", "a", "how"])
    puts "ok 505 HEP_OK_TOKEN"
    check(506, ["hi", "Apppl"], ["hi", "Apppl"], ["hi", "Apppl"])
    puts "ok 506 HEP_OK_TOKEN"
    check(507, ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "consectetur", "1elit0"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "consectetur", "1elit0"], ["LO", "HELLO", "1elHELLHOit0", "WORLD", "1elit0", "YOU", "consectetur", "1elit0"])
    puts "ok 507 HEP_OK_TOKEN"
    check(508, ["worwaworoldbcdefgld", "hello", "world"], ["worwaworoldbcdefgld", "hello", "world"], ["worwaworoldbcdefgld", "hello", "world"])
    puts "ok 508 HEP_OK_TOKEN"
    check(509, ["jpste"], ["jpste"], ["jpste"])
    puts "ok 509 HEP_OK_TOKEN"
    check(510, ["987265432170", "9876543210"], ["987265432170", "9876543210"], ["987265432170", "9876543210"])
    puts "ok 510 HEP_OK_TOKEN"
    check(511, ["AbCdEQrStUvWHijKlMnOpxyZfG", "UnAadipiscingbCdEfGuVvWw", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "UnAadipiscingbCdEfGuVvWw", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "UnAadipiscingbCdEfGuVvWw", "HijKlMnOp", "QrStUvWxyZ", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"])
    puts "ok 511 HEP_OK_TOKEN"
    check(512, ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["98765432170", "AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 512 HEP_OK_TOKEN"
    check(513, ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMOip"], ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMOip"], ["HijKlMOip", "HijKlMnOip", "HijKlMnOp", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMOip"])
    puts "ok 513 HEP_OK_TOKEN"
    check(514, ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWw", "1234567890", "QrStUvWxyZ"])
    puts "ok 514 HEP_OK_TOKEN"
    check(515, ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "wUuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "wUuVvWwXxYZz", "UuVvWwXxYyZz"], ["The", "HijKlMnOip", "UqrstuvuVvWwXxYyZz", "QrStUvWxyZ", "wUuVvWwXxYZz", "UuVvWwXxYyZz"])
    puts "ok 515 HEP_OK_TOKEN"
    check(516, ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", "", "banana"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", "", "banana"], ["", "datqrstuve", "banana", "jumpste", "cherry", "date", "Lorem", "cherry", "", "banana"])
    puts "ok 516 HEP_OK_TOKEN"
    check(517, ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "hijklmnop", "hijklmnop"], ["hHELLHOijklmnop", "abcdefg", "hijklmnop", "qrsworldtuv", "hijklmnop", "hijklmnop"])
    puts "ok 517 HEP_OK_TOKEN"
    check(518, ["56789"], ["9876543210", "9876543210"], ["56789"])
    puts "ok 518 HEP_OK_TOKEN"
    check(519, ["HELLO", "AARE", "The", "UuVvTTTheheXxYZz", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "AARE", "The", "UuVvTTTheheXxYZz", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "AARE", "The", "UuVvTTTheheXxYZz", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 519 HEP_OK_TOKEN"
    check(520, ["wxyccherhryonsecteturz", "abcdefg"], ["wxyccherhryonsecteturz", "abcdefg"], ["wxyccherhryonsecteturz", "abcdefg"])
    puts "ok 520 HEP_OK_TOKEN"
    check(521, ["The", "quick", "brown", "fox", "Thhe", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "Thhe", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "Thhe", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 521 HEP_OK_TOKEN"
    check(522, ["hello", "world", "hohw", "are", "you", "hohw", "world"], ["hello", "world", "hohw", "are", "you", "hohw", "world"], ["hello", "world", "hohw", "are", "you", "hohw", "world"])
    puts "ok 522 HEP_OK_TOKEN"
    check(523, ["thee", "cherry", "Lorem", "date", "Lodogrem"], ["thee", "cherry", "Lorem", "date", "Lodogrem"], ["thee", "cherry", "Lorem", "date", "Lodogrem"])
    puts "ok 523 HEP_OK_TOKEN"
    check(524, ["AbCdEfG", "HijKlMnOp", "Apppl", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"], ["abcdefg", "hijknlmnop", "qrstuv", "5678hello9"])
    puts "ok 524 HEP_OK_TOKEN"
    check(525, ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "987265432170"], ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "987265432170"], ["", "datqrstuve", "banana", "jumpste", "chherry", "date", "987265432170"])
    puts "ok 525 HEP_OK_TOKEN"
    check(526, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "lazy", "jumps", "quick"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "lazy", "jumps", "quick"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "lazy", "jumps", "quick"])
    puts "ok 526 HEP_OK_TOKEN"
    check(527, ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The"], ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The"], ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The"])
    puts "ok 527 HEP_OK_TOKEN"
    check(528, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "98765432170HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "98765432170HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvWxyZ", "98765432170HijKlMnOp", "QrStUvWxyZ"])
    puts "ok 528 HEP_OK_TOKEN"
    check(529, ["WxlazllyyxZ", "WxyxZ", "WxlazllyyxZ"], ["WxlazllyyxZ", "WxyxZ", "WxlazllyyxZ"], ["WxlazllyyxZ", "WxyxZ", "WxlazllyyxZ"])
    puts "ok 529 HEP_OK_TOKEN"
    check(530, ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"], ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"], ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz"])
    puts "ok 530 HEP_OK_TOKEN"
    check(531, ["HELLO", "WORLD", "AERE", "YOU", "HELLO"], ["HELLO", "WORLD", "AERE", "YOU", "HELLO"], ["HELLO", "WORLD", "AERE", "YOU", "HELLO"])
    puts "ok 531 HEP_OK_TOKEN"
    check(532, ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "Lorem", "datqrstuve"], ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "Lorem", "datqrstuve"], ["ddatqrstuve", "cherry", "LoremWxworyouldyZ", "Lorem", "datqrstuve"])
    puts "ok 532 HEP_OK_TOKEN"
    check(533, ["HELLO", "the", "WORLD", "AERE", "YOU"], ["HELLO", "the", "WORLD", "AERE", "YOU"], ["HELLO", "the", "WORLD", "AERE", "YOU"])
    puts "ok 533 HEP_OK_TOKEN"
    check(534, ["", "datqrstuve", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "amet"], ["", "datqrstuve", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "amet"], ["", "datqrstuve", "cherry", "Lorem", "date", "cherry", "cherry", "cherry", "amet"])
    puts "ok 534 HEP_OK_TOKEN"
    check(535, ["hello", "world", "how", "overare", "you"], ["hello", "world", "how", "overare", "you"], ["hello", "world", "how", "overare", "you"])
    puts "ok 535 HEP_OK_TOKEN"
    check(536, ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz", "hijknlmnop"], ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz", "hijknlmnop"], ["abThheefg", "abcdefg", "hijknlmnop", "qrstuv", "hijknlmnop", "wxyz", "hijknlmnop"])
    puts "ok 536 HEP_OK_TOKEN"
    check(537, ["LoorecherHijKlrym", "", "daatqrstuve", "LoremWxworldyZ", "date", "Lorem", "Lrorem", "date", ""], ["LoorecherHijKlrym", "", "daatqrstuve", "LoremWxworldyZ", "date", "Lorem", "Lrorem", "date", ""], ["LoorecherHijKlrym", "", "daatqrstuve", "LoremWxworldyZ", "date", "Lorem", "Lrorem", "date", ""])
    puts "ok 537 HEP_OK_TOKEN"
    check(538, ["worldd", "Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["worldd", "Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"], ["worldd", "Loorem", "", "L", "LoremWxworldyZ", "date", "datqrstuve", "date"])
    puts "ok 538 HEP_OK_TOKEN"
    check(539, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnopwxxyz", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnopwxxyz", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "hijklmnopwxxyz", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ", "1234567890"])
    puts "ok 539 HEP_OK_TOKEN"
    check(540, ["", "datqrstuve", "banana", "chherry", "dat", "Lorem"], ["", "datqrstuve", "banana", "chherry", "dat", "Lorem"], ["", "datqrstuve", "banana", "chherry", "dat", "Lorem"])
    puts "ok 540 HEP_OK_TOKEN"
    check(541, ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXhotehexYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXhotehexYyZz"], ["The", "UuVvWwXxYZz", "HijKlMnOip", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXhotehexYyZz"])
    puts "ok 541 HEP_OK_TOKEN"
    check(542, ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOip", "HijKlMnOp", "UUuVvWwXxYyZz", "QrStUvWHijKlMnOpxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 542 HEP_OK_TOKEN"
    check(543, ["hello", "world", "how", "are", "you"], ["HELLO", "bananhijkHijKlMnOpnlmnop", "ARE", "YOU"], ["hello", "world", "how", "are", "you"])
    puts "ok 543 HEP_OK_TOKEN"
    check(544, ["98765432170", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz", "HELLHO"], ["98765432170", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz", "HELLHO"], ["98765432170", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "UuVvWwXxYyZz", "UuVvWwXxYyZz", "HELLHO"])
    puts "ok 544 HEP_OK_TOKEN"
    check(545, ["hello", "world", "HELLO", "are", "you", "a", "how", "you"], ["hello", "world", "HELLO", "are", "you", "a", "how", "you"], ["hello", "world", "HELLO", "are", "you", "a", "how", "you"])
    puts "ok 545 HEP_OK_TOKEN"
    check(546, ["", "juumpste", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"], ["", "juumpste", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"], ["", "juumpste", "datqrstuve", "jumpste", "YOU", "chherry", "date", "Lorem"])
    puts "ok 546 HEP_OK_TOKEN"
    check(547, ["wxyz", "i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp", "WxxyZ"], ["wxyz", "i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp", "WxxyZ"], ["wxyz", "i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "HijKlMnOp", "WxxyZ"])
    puts "ok 547 HEP_OK_TOKEN"
    check(548, ["", "thee", "cherry", "Lorem", "date", "Lodogrem", "thee"], ["", "thee", "cherry", "Lorem", "date", "Lodogrem", "thee"], ["", "thee", "cherry", "Lorem", "date", "Lodogrem", "thee"])
    puts "ok 548 HEP_OK_TOKEN"
    check(549, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"])
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, ["LO", "HELLO", "HHELLO", "1elHELLHOit0", "WORLD", "1elit0", "1elit0"], ["LO", "HELLO", "HHELLO", "1elHELLHOit0", "WORLD", "1elit0", "1elit0"], ["LO", "HELLO", "HHELLO", "1elHELLHOit0", "WORLD", "1elit0", "1elit0"])
    puts "ok 550 HEP_OK_TOKEN"
    check(551, ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "hijklmnopHijKlMnOip", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "hijklmnopHijKlMnOip", "wxyz"], ["date98765432170", "qrtstuv", "hijklmnop", "qrstuv", "hijklmop", "hijklmnopHijKlMnOip", "wxyz"])
    puts "ok 551 HEP_OK_TOKEN"
    check(552, ["brown", "fox", "lazipsumy", "Q", "the", "lazy", "dog", "the"], ["brown", "fox", "lazipsumy", "Q", "the", "lazy", "dog", "the"], ["brown", "fox", "lazipsumy", "Q", "the", "lazy", "dog", "the"])
    puts "ok 552 HEP_OK_TOKEN"
    check(553, ["", "banana", "cheerry", "cherry", "Lorem", "ddate", "Lorem"], ["", "banana", "cheerry", "cherry", "Lorem", "ddate", "Lorem"], ["", "banana", "cheerry", "cherry", "Lorem", "ddate", "Lorem"])
    puts "ok 553 HEP_OK_TOKEN"
    check(554, ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxove", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1elit0"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxove", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1elit0"], ["The", "UuVvWwXxYZz", "HijKlMnOp", "HijKlMnOip", "how", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxove", "1elit0", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1elit0"])
    puts "ok 554 HEP_OK_TOKEN"
    check(555, ["98765432170", "HijKlMnOp", "HijKlMnOip", "QhelloyZ", "UuVvWwXxYyZz", "HELLHO"], ["98765432170", "HijKlMnOp", "HijKlMnOip", "QhelloyZ", "UuVvWwXxYyZz", "HELLHO"], ["98765432170", "HijKlMnOp", "HijKlMnOip", "QhelloyZ", "UuVvWwXxYyZz", "HELLHO"])
    puts "ok 555 HEP_OK_TOKEN"
    check(556, ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "QrStUv9876543210WxyZ"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "QrStUv9876543210WxyZ"], ["QrStUvWxyZ", "5678hello9", "cherr", "Lorem", "date", "Lorem", "QrStUv9876543210WxyZ", "cherry", "QrStUv9876543210WxyZ"])
    puts "ok 556 HEP_OK_TOKEN"
    check(557, ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "Lodogrem", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "Lodogrem", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "HijKlMnOp", "QrStUvWxyZ", "Lodogrem", "hijklmnop", "UuVvWw", "1234567890", "QrStUvWxAbCdEQrStUvWHijKlMnOpxyZfGyZ", "QrStUvWxyZ"])
    puts "ok 557 HEP_OK_TOKEN"
    check(558, ["apple", "banana", "cheyrry", "date", "banana"], ["apple", "banana", "cheyrry", "date", "banana"], ["apple", "banana", "cheyrry", "date", "banana"])
    puts "ok 558 HEP_OK_TOKEN"
    check(559, ["HamijKlMnOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "HijLoremWxworyouldyZKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HamijKlMnOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "HijLoremWxworyouldyZKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["HamijKlMnOip", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "HijLoremWxworyouldyZKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 559 HEP_OK_TOKEN"
    check(560, ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "Lor", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "Lor", "wxyhijklmnop"], ["datqrstuve", "wxyhijklmnop", "AREwxyz", "Lorem", "Lor", "wxyhijklmnop"])
    puts "ok 560 HEP_OK_TOKEN"
    check(561, ["apple", "banaana", "banana", "applecherr", "cherry", "juumpste", "date"], ["Banana", "Cherry", "Date"], ["Banana", "Cherry", "Date"])
    puts "ok 561 HEP_OK_TOKEN"
    check(562, ["hello", "ipsum"], ["hello", "ipsum"], ["hello", "ipsum"])
    puts "ok 562 HEP_OK_TOKEN"
    check(563, ["z", "qrstuvcheerry", "eabcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "z"], ["z", "qrstuvcheerry", "eabcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "z"], ["z", "qrstuvcheerry", "eabcdefg", "hijknlmnop", "qrstuv", "wxyz", "qrstuv", "z"])
    puts "ok 563 HEP_OK_TOKEN"
    check(564, ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "ohow", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "ohow", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"], ["AbCdEQrStUvWHijKlMnOpxyZfG", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "ohow", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "1234567890"])
    puts "ok 564 HEP_OK_TOKEN"
    check(565, ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOeoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOeoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOeoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 565 HEP_OK_TOKEN"
    check(566, ["Lorem", "ipsum", "dolor", "ssit", "amet", "consectetur", "ipsum"], ["Lorem", "ipsum", "dolor", "ssit", "amet", "consectetur", "ipsum"], ["Lorem", "ipsum", "dolor", "ssit", "amet", "consectetur", "ipsum"])
    puts "ok 566 HEP_OK_TOKEN"
    check(567, ["abcdefg", "hijklmnop", "abcdeffg", "Lorem"], ["abcdefg", "hijklmnop", "abcdeffg", "Lorem"], ["abcdefg", "hijklmnop", "abcdeffg", "Lorem"])
    puts "ok 567 HEP_OK_TOKEN"
    check(568, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "rStUvWxyZ", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "rStUvWxyZ", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "The", "rStUvWxyZ", "UuVvWwXxYyZz", "QrStUvWxyZ", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 568 HEP_OK_TOKEN"
    check(569, ["", "datqrstuve", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"], ["", "datqrstuve", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"], ["", "datqrstuve", "worldworld", "Lorem", "date", "cherry", "cherry", "cherry", "Lorem", "cherry"])
    puts "ok 569 HEP_OK_TOKEN"
    check(570, ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv", "abcdefg", "abcdefg"], ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv", "abcdefg", "abcdefg"], ["z", "abcdefg", "qrstuv", "wxxyz", "qrstuv", "abcdefg", "abcdefg"])
    puts "ok 570 HEP_OK_TOKEN"
    check(571, ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyrZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyrZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["HELLO", "The", "UuVvWwXxYZz", "HijKlMnOp", "QrStUvWxyrZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 571 HEP_OK_TOKEN"
    check(572, ["LoorecherHijKlrym", "", "hcherry", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""], ["LoorecherHijKlrym", "", "hcherry", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""], ["LoorecherHijKlrym", "", "hcherry", "datqrstuve", "LoremWxworldyZ", "date", "Lorem", "date", ""])
    puts "ok 572 HEP_OK_TOKEN"
    check(573, ["o", "apple", "hohw", "are", "you"], ["o", "apple", "hohw", "are", "you"], ["o", "apple", "hohw", "are", "you"])
    puts "ok 573 HEP_OK_TOKEN"
    check(574, ["chercherHijKlryry", "", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"], ["chercherHijKlryry", "", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"], ["chercherHijKlryry", "", "datqrstuve", "banana", "jumpste", "cherry", "yoU", "Lorem", "cherry", "", "date"])
    puts "ok 574 HEP_OK_TOKEN"
    check(575, ["apple", "WxydolorZ", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"], ["apple", "WxydolorZ", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"], ["apple", "WxydolorZ", "banana", "cheyrry", "hcherry", "cherry", "date", "banana"])
    puts "ok 575 HEP_OK_TOKEN"
    check(576, ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The", "UUuVvWwXxYyZz", "The"], ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The", "UUuVvWwXxYyZz", "The"], ["quick", "brown", "fox", "jumps", "brownThe", "over", "the", "lazy", "dog", "The", "over", "The", "UUuVvWwXxYyZz", "The"])
    puts "ok 576 HEP_OK_TOKEN"
    check(577, ["abcdefg", "hijklmnop", "qrstuv", "qrstuv", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "qrstuv", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "qrstuv", "qrstuv", "abcdefg", "qrstuv"])
    puts "ok 577 HEP_OK_TOKEN"
    check(578, ["", "datqrstuve", "banana", "98765432170", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "98765432170", "cherry", "date", "Lorem"], ["", "datqrstuve", "banana", "98765432170", "cherry", "date", "Lorem"])
    puts "ok 578 HEP_OK_TOKEN"
    check(579, ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "56789", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "56789", "12345"], ["5679", "12345", "56789", "56789", "12345", "12345", "12345", "56789", "56789", "12345"])
    puts "ok 579 HEP_OK_TOKEN"
    check(580, ["qrsY1elHELLHOit0OUv", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "lazlly"], ["qrsY1elHELLHOit0OUv", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "lazlly"], ["qrsY1elHELLHOit0OUv", "world", "hohw", "1elHWxydolorZELLHOit0", "are", "lazlly"])
    puts "ok 580 HEP_OK_TOKEN"
    check(581, ["AbCdE", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["AbCdE", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"], ["AbCdE", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOosT", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 581 HEP_OK_TOKEN"
    check(582, ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry", "cherhry"], ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry", "cherhry"], ["", "dartqrtuve", "banana", "cherry", "date", "cherhry", "Lorem", "cherry", "cherhry"])
    puts "ok 582 HEP_OK_TOKEN"
    check(583, ["", "datqrstuve", "banana", "chherry", "dat", "Lorem", "chherry"], ["", "datqrstuve", "banana", "chherry", "dat", "Lorem", "chherry"], ["", "datqrstuve", "banana", "chherry", "dat", "Lorem", "chherry"])
    puts "ok 583 HEP_OK_TOKEN"
    check(584, ["HijKlMnp", "WxworldyZ", "WxworldyZ"], ["HijKlMnp", "WxworldyZ", "WxworldyZ"], ["HijKlMnp", "WxworldyZ", "WxworldyZ"])
    puts "ok 584 HEP_OK_TOKEN"
    check(585, ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvZ", "HijKlMnOp", "QrStUvWxyZ"], ["The", "HijKlMnOp", "HijKlMnOip", "QrStUvWxyZ", "quick", "UuVvWwXxYyZz", "QrStUvZ", "HijKlMnOp", "QrStUvWxyZ"])
    puts "ok 585 HEP_OK_TOKEN"
    check(586, ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit", "sit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit", "sit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adidolorg", "elit", "sit"])
    puts "ok 586 HEP_OK_TOKEN"
    check(587, ["yoU", "yametU", "9876543210"], ["yoU", "yametU", "9876543210"], ["yoU", "yametU", "9876543210"])
    puts "ok 587 HEP_OK_TOKEN"
    check(588, ["HijKlMnOp", "QrStUv", "Wxhothe", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "himnop", "wxyz", "hijklmnop", "hijklmnop"], ["HijKlMnOp", "QrStUv", "Wxhothe", "HijKlMnOp"])
    puts "ok 588 HEP_OK_TOKEN"
    check(589, ["ssit", "AadipiscingbdChellofG"], ["ssit", "AadipiscingbdChellofG"], ["ssit", "AadipiscingbdChellofG"])
    puts "ok 589 HEP_OK_TOKEN"
    check(590, ["", "datqrstuve", "WxyZ", "jumpste", "cherry", "date", "Lorem"], ["", "datqrstuve", "WxyZ", "jumpste", "cherry", "date", "Lorem"], ["", "datqrstuve", "WxyZ", "jumpste", "cherry", "date", "Lorem"])
    puts "ok 590 HEP_OK_TOKEN"
    check(591, ["HijKlMnp", "z"], ["HijKlMnp", "z"], ["HijKlMnp", "z"])
    puts "ok 591 HEP_OK_TOKEN"
    check(592, ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "AadipiscingbCdEfG"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "AadipiscingbCdEfG"], ["i", "WxxyZ", "HijKlMnOp", "UuVvWwXxovrz", "WxyZ", "AadipiscingbCdEfG", "AadipiscingbCdEfG"])
    puts "ok 592 HEP_OK_TOKEN"
    check(593, ["1elit0i", "world", "how", "are", "hello"], ["1elit0i", "world", "how", "are", "hello"], ["1elit0i", "world", "how", "are", "hello"])
    puts "ok 593 HEP_OK_TOKEN"
    check(594, ["h", "admin"], ["h", "admin"], ["h", "admin"])
    puts "ok 594 HEP_OK_TOKEN"
    check(595, ["abcdefg", "Appple", "hijknlmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "Appple", "hijknlmnop", "qrstuv", "wxyz"])
    puts "ok 595 HEP_OK_TOKEN"
    check(596, ["", "datqrstuve", "banana", "cherry", "Lorem", "cherry", "dateyoU", "cherrybrQrAppleStUvWxyZown", "L", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "cherry", "dateyoU", "cherrybrQrAppleStUvWxyZown", "L", "cherry"], ["", "datqrstuve", "banana", "cherry", "Lorem", "cherry", "dateyoU", "cherrybrQrAppleStUvWxyZown", "L", "cherry"])
    puts "ok 596 HEP_OK_TOKEN"
    check(597, ["WxyZ", "hello", "the", "AadipiscingbCdEfG", "WxyZ"], ["WxyZ", "hello", "the", "AadipiscingbCdEfG", "WxyZ"], ["WxyZ", "hello", "the", "AadipiscingbCdEfG", "WxyZ"])
    puts "ok 597 HEP_OK_TOKEN"
    check(598, ["ohow", "hello", "world", "how", "worwld", "are", "worlod", "adidolorghow", "are"], ["ohow", "hello", "world", "how", "worwld", "are", "worlod", "adidolorghow", "are"], ["ohow", "hello", "world", "how", "worwld", "are", "worlod", "adidolorghow", "are"])
    puts "ok 598 HEP_OK_TOKEN"
    check(599, ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "himnop", "elit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "himnop", "elit"], ["Lorerm", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "himnop", "elit"])
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, ["HELLO", "the", "AERE", "YOU", "the"], ["HELLO", "the", "AERE", "YOU", "the"], ["HELLO", "the", "AERE", "YOU", "the"])
    puts "ok 600 HEP_OK_TOKEN"
    check(601, ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "hijklnmnop", "9876543210", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "hijklnmnop", "9876543210", "hijklmnop"], ["abcdefg", "hijklmnop", "qrsworldtuv", "56789", "hijklnmnop", "9876543210", "hijklmnop"])
    puts "ok 601 HEP_OK_TOKEN"
    check(602, ["hi", "admin"], [""], [""])
    puts "ok 602 HEP_OK_TOKEN"
    check(603, [], [""], [])
    puts "ok 603 HEP_OK_TOKEN"
    check(604, [], ["hello", "world"], [])
    puts "ok 604 HEP_OK_TOKEN"
    check(605, ["apple", "banana"], [], [])
    puts "ok 605 HEP_OK_TOKEN"
    check(606, ["", ""], [""], ["", ""])
    puts "ok 606 HEP_OK_TOKEN"
    check(607, ["", "", ""], ["", ""], ["", "", ""])
    puts "ok 607 HEP_OK_TOKEN"
    check(608, ["\u{1f43c}", "\u{1f981}"], ["\u{1f43b}", "\u{1f98a}", "\u{1f428}"], ["\u{1f43c}", "\u{1f981}"])
    puts "ok 608 HEP_OK_TOKEN"
    check(609, [""], ["a"], [""])
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ["a"], [""], [""])
    puts "ok 610 HEP_OK_TOKEN"
    check(611, ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z"], ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z"], ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z"])
    puts "ok 611 HEP_OK_TOKEN"
    check(612, ["HELLO", "WORLD", "HOW", "ARE", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU"])
    puts "ok 612 HEP_OK_TOKEN"
    check(613, ["hi", "admin", "admin"], ["how", "are", "yoU"], ["how", "are", "yoU"])
    puts "ok 613 HEP_OK_TOKEN"
    check(614, ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD"])
    puts "ok 614 HEP_OK_TOKEN"
    check(615, ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ", "AbCdEfG"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ", "AbCdEfG"])
    puts "ok 615 HEP_OK_TOKEN"
    check(616, ["abcdefg", "qrstuvwxy", "z", "hijklmnop"], ["abcdefg", "qrstuvwxy", "z", "hijklmnop"], ["abcdefg", "qrstuvwxy", "z", "hijklmnop"])
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ["Apple", "Banana", "Cherry", "Date", "Banana"], ["Apple", "Banana", "Cherry", "Date", "Banana"], ["Apple", "Banana", "Cherry", "Date", "Banana"])
    puts "ok 617 HEP_OK_TOKEN"
    check(618, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 618 HEP_OK_TOKEN"
    check(619, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 619 HEP_OK_TOKEN"
    check(620, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 620 HEP_OK_TOKEN"
    check(621, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"])
    puts "ok 621 HEP_OK_TOKEN"
    check(622, ["AbCdEfG", "admin", "QrStUvWxyZ", "UuVvWwXxYyZz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 622 HEP_OK_TOKEN"
    check(623, ["hello", "h", "how", "are", "you"], ["hello", "h", "how", "are", "you"], ["hello", "h", "how", "are", "you"])
    puts "ok 623 HEP_OK_TOKEN"
    check(624, ["HELLO", "WORLD", "HOW", "OU"], ["HELLO", "WORLD", "HOW", "OU"], ["HELLO", "WORLD", "HOW", "OU"])
    puts "ok 624 HEP_OK_TOKEN"
    check(625, ["brown", "hi", "admin"], ["brown", "hi", "admin"], ["brown", "hi", "admin"])
    puts "ok 625 HEP_OK_TOKEN"
    check(626, ["brown", "Banana", "admin"], ["brown", "Banana", "admin"], ["brown", "Banana", "admin"])
    puts "ok 626 HEP_OK_TOKEN"
    check(627, ["hello", "world", "how", "are"], [], [])
    puts "ok 627 HEP_OK_TOKEN"
    check(628, ["Banana", "Cherry", "Date"], ["apple", "banana", "cherry", "date"], ["Banana", "Cherry", "Date"])
    puts "ok 628 HEP_OK_TOKEN"
    check(629, ["hi", "admin", "admin"], ["how", "are", "UuVvWwXxYyZz", "yoU"], ["hi", "admin", "admin"])
    puts "ok 629 HEP_OK_TOKEN"
    check(630, ["HELLO", "HOWW", "WORLD", "HOW", "OU", "OU"], ["HELLO", "HOWW", "WORLD", "HOW", "OU", "OU"], ["HELLO", "HOWW", "WORLD", "HOW", "OU", "OU"])
    puts "ok 630 HEP_OK_TOKEN"
    check(631, ["Apple", "Banana", "HOWW", "Cherry", "Date", "Banana"], ["Apple", "Banana", "HOWW", "Cherry", "Date", "Banana"], ["Apple", "Banana", "HOWW", "Cherry", "Date", "Banana"])
    puts "ok 631 HEP_OK_TOKEN"
    check(632, ["abcdefg", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwVXxYyZz"], ["abcdefg", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 632 HEP_OK_TOKEN"
    check(633, ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg"])
    puts "ok 633 HEP_OK_TOKEN"
    check(634, ["abcdefg", "qrstuvwxy"], ["abcdefg", "qrstuvwxy"], ["abcdefg", "qrstuvwxy"])
    puts "ok 634 HEP_OK_TOKEN"
    check(635, ["world", "how", "are"], [], [])
    puts "ok 635 HEP_OK_TOKEN"
    check(636, ["Banana", "HOWW", "Cherry", "Date", "Banana"], ["Banana", "HOWW", "Cherry", "Date", "Banana"], ["Banana", "HOWW", "Cherry", "Date", "Banana"])
    puts "ok 636 HEP_OK_TOKEN"
    check(637, ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"])
    puts "ok 637 HEP_OK_TOKEN"
    check(638, ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "OU", "WORLD"], ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "OU", "WORLD"], ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "OU", "WORLD"])
    puts "ok 638 HEP_OK_TOKEN"
    check(639, ["Cherry", "Date"], ["apple", "banana", "Apple", "date"], ["Cherry", "Date"])
    puts "ok 639 HEP_OK_TOKEN"
    check(640, ["QrStUv", "abcdefg", "hijklmnop", "qrstuv"], ["QrStUv", "abcdefg", "hijklmnop", "qrstuv"], ["QrStUv", "abcdefg", "hijklmnop", "qrstuv"])
    puts "ok 640 HEP_OK_TOKEN"
    check(641, ["HELLO", "WORLD", "HOW", "UOU"], ["HELLO", "WORLD", "HOW", "UOU"], ["HELLO", "WORLD", "HOW", "UOU"])
    puts "ok 641 HEP_OK_TOKEN"
    check(642, ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 642 HEP_OK_TOKEN"
    check(643, ["HELLO", "ARE", "HOWW", "OOyoUUU", "WORLD", "HOW", "OU", "OU"], ["HELLO", "ARE", "HOWW", "OOyoUUU", "WORLD", "HOW", "OU", "OU"], ["HELLO", "ARE", "HOWW", "OOyoUUU", "WORLD", "HOW", "OU", "OU"])
    puts "ok 643 HEP_OK_TOKEN"
    check(644, ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 644 HEP_OK_TOKEN"
    check(645, ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "WORLD", "OU"])
    puts "ok 645 HEP_OK_TOKEN"
    check(646, ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW"])
    puts "ok 646 HEP_OK_TOKEN"
    check(647, ["hello", "qrstuabcdefgv", "h", "how", "are", "you"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you"])
    puts "ok 647 HEP_OK_TOKEN"
    check(648, ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 648 HEP_OK_TOKEN"
    check(649, ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "abcdefg"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "abcdefg"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "abcdefg"])
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Date", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Date", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Date", "Banana", "HOWW", "Date"])
    puts "ok 650 HEP_OK_TOKEN"
    check(651, ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"])
    puts "ok 651 HEP_OK_TOKEN"
    check(652, ["abcdefg", "hijklmno12345p", "qrstuv", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwVXxYyZz"], ["abcdefg", "hijklmno12345p", "qrstuv", "wxyz"])
    puts "ok 652 HEP_OK_TOKEN"
    check(653, ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 653 HEP_OK_TOKEN"
    check(654, ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy"])
    puts "ok 654 HEP_OK_TOKEN"
    check(655, ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"])
    puts "ok 655 HEP_OK_TOKEN"
    check(656, ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"])
    puts "ok 656 HEP_OK_TOKEN"
    check(657, ["HELLO", "WORLD", "HOW", "ARE", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 657 HEP_OK_TOKEN"
    check(658, ["apple", "The", "cherry", "date", "cherry"], ["apple", "The", "cherry", "date", "cherry"], ["apple", "The", "cherry", "date", "cherry"])
    puts "ok 658 HEP_OK_TOKEN"
    check(659, ["hijklmnop", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz"], ["hijklmnop", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz"], ["hijklmnop", "hijklmno12345p", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 659 HEP_OK_TOKEN"
    check(660, ["apple", "banana", "cherry", "date"], ["Apple", "Banana", "12345Cherry", "Cherry", "Date"], ["apple", "banana", "cherry", "date"])
    puts "ok 660 HEP_OK_TOKEN"
    check(661, ["h", "how", "are", "you"], ["h", "how", "are", "you"], ["h", "how", "are", "you"])
    puts "ok 661 HEP_OK_TOKEN"
    check(662, ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "wxyz", "qrstuv"], ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "wxyz", "qrstuv"], ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 662 HEP_OK_TOKEN"
    check(663, ["abcdefg", "hijklmnop", "qrstuv", "wz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "qrstuv", "wz"])
    puts "ok 663 HEP_OK_TOKEN"
    check(664, ["hello", "world", "how", "howw", "are", "you"], ["hello", "world", "how", "howw", "are", "you"], ["hello", "world", "how", "howw", "are", "you"])
    puts "ok 664 HEP_OK_TOKEN"
    check(665, ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 665 HEP_OK_TOKEN"
    check(666, ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"])
    puts "ok 666 HEP_OK_TOKEN"
    check(667, ["UuVvWwXxYyZz", "hijklmnop", "qrstuvwxy", "z"], ["12ipsum7890", "AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "1234567890"], ["UuVvWwXxYyZz", "hijklmnop", "qrstuvwxy", "z"])
    puts "ok 667 HEP_OK_TOKEN"
    check(668, ["hi", "admin"], ["hi", "admin"], ["hi", "admin"])
    puts "ok 668 HEP_OK_TOKEN"
    check(669, ["wxyz", "brown", "hi", "admin"], ["wxyz", "brown", "hi", "admin"], ["wxyz", "brown", "hi", "admin"])
    puts "ok 669 HEP_OK_TOKEN"
    check(670, ["over", "qrstuvwxy"], ["over", "qrstuvwxy"], ["over", "qrstuvwxy"])
    puts "ok 670 HEP_OK_TOKEN"
    check(671, ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"])
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ["HELLO", "HOW", "ARE", "YOU"], ["HELLO", "HOW", "ARE", "YOU"], ["HELLO", "HOW", "ARE", "YOU"])
    puts "ok 672 HEP_OK_TOKEN"
    check(673, ["HELLOqrhstuvwxy", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HELLOqrhstuvwxy", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HELLOqrhstuvwxy", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"])
    puts "ok 673 HEP_OK_TOKEN"
    check(674, ["YyouOU", "HELLO", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HELLO", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 674 HEP_OK_TOKEN"
    check(675, ["abcdefg", "hijklamet", "fg", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"], ["abcdefg", "hijklamet", "fg", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"], ["abcdefg", "hijklamet", "fg", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop"])
    puts "ok 675 HEP_OK_TOKEN"
    check(676, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 676 HEP_OK_TOKEN"
    check(677, ["brown", "Banana", "admin", "Banana"], ["brown", "Banana", "admin", "Banana"], ["brown", "Banana", "admin", "Banana"])
    puts "ok 677 HEP_OK_TOKEN"
    check(678, ["h", "hoyoUuVvWwXxYyZzU", "are", "you", "you"], ["h", "hoyoUuVvWwXxYyZzU", "are", "you", "you"], ["h", "hoyoUuVvWwXxYyZzU", "are", "you", "you"])
    puts "ok 678 HEP_OK_TOKEN"
    check(679, ["Lorem", "ipsum", "dolor", "sit", "consectetur", "adipiscing", "elit", "dolor"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 679 HEP_OK_TOKEN"
    check(680, ["12345", "56789"], ["OyoUU"], ["OyoUU"])
    puts "ok 680 HEP_OK_TOKEN"
    check(681, ["qrstuv", "wxyz"], ["qrstuv", "wxyz"], ["qrstuv", "wxyz"])
    puts "ok 681 HEP_OK_TOKEN"
    check(682, ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are"])
    puts "ok 682 HEP_OK_TOKEN"
    check(683, ["AbCdEfG", "wz", "UuVvWwXxYyZz"], ["AbCdEfG", "wz", "UuVvWwXxYyZz"], ["AbCdEfG", "wz", "UuVvWwXxYyZz"])
    puts "ok 683 HEP_OK_TOKEN"
    check(684, ["hello", "qrstuabcdefgv", "how", "are", "you", "how", "are"], ["hello", "qrstuabcdefgv", "how", "are", "you", "how", "are"], ["hello", "qrstuabcdefgv", "how", "are", "you", "how", "are"])
    puts "ok 684 HEP_OK_TOKEN"
    check(685, ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "qrstuv"])
    puts "ok 685 HEP_OK_TOKEN"
    check(686, ["the", "hi", "admin", "admin", "the"], ["the", "hi", "admin", "admin", "the"], ["the", "hi", "admin", "admin", "the"])
    puts "ok 686 HEP_OK_TOKEN"
    check(687, ["hello", "12345Cherry", "how", "you"], ["hello", "12345Cherry", "how", "you"], ["hello", "12345Cherry", "how", "you"])
    puts "ok 687 HEP_OK_TOKEN"
    check(688, ["the", "hi", "admin", "admin", ""], ["the", "hi", "admin", "admin", ""], ["the", "hi", "admin", "admin", ""])
    puts "ok 688 HEP_OK_TOKEN"
    check(689, ["abcdefg", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 689 HEP_OK_TOKEN"
    check(690, ["HELLLLO", "WORLD", "HOW", "ARE", "YOU", "HOW"], ["HELLLLO", "WORLD", "HOW", "ARE", "YOU", "HOW"], ["HELLLLO", "WORLD", "HOW", "ARE", "YOU", "HOW"])
    puts "ok 690 HEP_OK_TOKEN"
    check(691, ["aadmin", "hi", "admin"], ["aadmin", "hi", "admin"], ["aadmin", "hi", "admin"])
    puts "ok 691 HEP_OK_TOKEN"
    check(692, ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"])
    puts "ok 692 HEP_OK_TOKEN"
    check(693, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"])
    puts "ok 693 HEP_OK_TOKEN"
    check(694, ["brown", "admin"], ["brown", "admin"], ["brown", "admin"])
    puts "ok 694 HEP_OK_TOKEN"
    check(695, ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox", "over"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox", "over"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox", "over"])
    puts "ok 695 HEP_OK_TOKEN"
    check(696, ["YyouOU", "HELLO", "WORLD", "HOW", "YOU"], ["YyouOU", "HELLO", "WORLD", "HOW", "YOU"], ["YyouOU", "HELLO", "WORLD", "HOW", "YOU"])
    puts "ok 696 HEP_OK_TOKEN"
    check(697, ["apple", "banana", "crherry", "date"], ["apple", "banana", "crherry", "date"], ["apple", "banana", "crherry", "date"])
    puts "ok 697 HEP_OK_TOKEN"
    check(698, ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "z"], ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "z"], ["cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "z"])
    puts "ok 698 HEP_OK_TOKEN"
    check(699, ["WHOW", "HELLO", "WORLD", "HOW", "ARE", "YOU"], ["WHOW", "HELLO", "WORLD", "HOW", "ARE", "YOU"], ["WHOW", "HELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, ["Lorem", "HOW", "OyoUU", "puyfupDda", "yoU", "TydBz"], [], [])
    puts "ok 700 HEP_OK_TOKEN"
    check(701, ["hello", "world", "how", "howw", "are", "you", "hoTydBzw"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw"])
    puts "ok 701 HEP_OK_TOKEN"
    check(702, ["HELLO", "WORL9876543210D", "HOW", "ARE", "OU"], ["HELLO", "WORL9876543210D", "HOW", "ARE", "OU"], ["HELLO", "WORL9876543210D", "HOW", "ARE", "OU"])
    puts "ok 702 HEP_OK_TOKEN"
    check(703, ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "hijklmnop"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "hijklmnop"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "hijklmnop"])
    puts "ok 703 HEP_OK_TOKEN"
    check(704, ["apple", "AREThe", "cherry", "date", "12345Cherry"], ["apple", "AREThe", "cherry", "date", "12345Cherry"], ["apple", "AREThe", "cherry", "date", "12345Cherry"])
    puts "ok 704 HEP_OK_TOKEN"
    check(705, ["YOU", "hi", "admin"], ["YOU", "hi", "admin"], ["YOU", "hi", "admin"])
    puts "ok 705 HEP_OK_TOKEN"
    check(706, ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["The", "quick", "brown", "fox", "over", "brWORL9876543210Dwn", "the", "lazy", "dog"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"])
    puts "ok 706 HEP_OK_TOKEN"
    check(707, ["HELLO", "WORLD", "HOW", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "WORLD", "HOW", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "WORLD", "HOW", "ARE", "YOU", "WORLD", "WORLD"])
    puts "ok 707 HEP_OK_TOKEN"
    check(708, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 708 HEP_OK_TOKEN"
    check(709, ["wxyz", "brown", "OU", "hi"], ["wxyz", "brown", "OU", "hi"], ["wxyz", "brown", "OU", "hi"])
    puts "ok 709 HEP_OK_TOKEN"
    check(710, ["HijKlMnOp", "QrStUv", "WxyZ", "AbCdEfG"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"], ["HijKlMnOp", "QrStUv", "WxyZ", "AbCdEfG"])
    puts "ok 710 HEP_OK_TOKEN"
    check(711, ["apple", "The", "HELLLLO", "cherry", "date", "cherry", "The"], ["apple", "The", "HELLLLO", "cherry", "date", "cherry", "The"], ["apple", "The", "HELLLLO", "cherry", "date", "cherry", "The"])
    puts "ok 711 HEP_OK_TOKEN"
    check(712, ["brown", "Banana", "admin", "brown", "admin"], ["brown", "Banana", "admin", "brown", "admin"], ["brown", "Banana", "admin", "brown", "admin"])
    puts "ok 712 HEP_OK_TOKEN"
    check(713, ["HELLO", "WORLD", "HOW", "ARE", "jumps", "YOU", "YOU", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "jumps", "YOU", "YOU", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "jumps", "YOU", "YOU", "YOU"])
    puts "ok 713 HEP_OK_TOKEN"
    check(714, ["h", "how", "are"], ["h", "how", "are"], ["h", "how", "are"])
    puts "ok 714 HEP_OK_TOKEN"
    check(715, ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "world"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "world"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "world"])
    puts "ok 715 HEP_OK_TOKEN"
    check(716, ["Lorem", "ipsum", "you", "sit", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "sit", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "sit", "amet", "consectetur", "adipiscing", "elit"])
    puts "ok 716 HEP_OK_TOKEN"
    check(717, ["HOWqrstuabcdefgv", "HOW", "ARE", "YOU", "ARE"], ["HOWqrstuabcdefgv", "HOW", "ARE", "YOU", "ARE"], ["HOWqrstuabcdefgv", "HOW", "ARE", "YOU", "ARE"])
    puts "ok 717 HEP_OK_TOKEN"
    check(718, ["hello", "world", "worl", "how", "howw", "are", "you", "hoTydBzw"], ["hello", "world", "worl", "how", "howw", "are", "you", "hoTydBzw"], ["hello", "world", "worl", "how", "howw", "are", "you", "hoTydBzw"])
    puts "ok 718 HEP_OK_TOKEN"
    check(719, ["the", "h", "hi", "admin", "admin", ""], ["the", "h", "hi", "admin", "admin", ""], ["the", "h", "hi", "admin", "admin", ""])
    puts "ok 719 HEP_OK_TOKEN"
    check(720, ["Lorem", "ipsum", "dolor", "sit", "amet", "12345", "consectetur", "adipiscing", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 720 HEP_OK_TOKEN"
    check(721, [], ["abcdefg"], [])
    puts "ok 721 HEP_OK_TOKEN"
    check(722, ["wxyz", "brown", "OU", "hi", "hi", "hi"], ["wxyz", "brown", "OU", "hi", "hi", "hi"], ["wxyz", "brown", "OU", "hi", "hi", "hi"])
    puts "ok 722 HEP_OK_TOKEN"
    check(723, ["apple", "AREThe", "cherry", "date", "datHOWe", "12345Cherry"], ["apple", "AREThe", "cherry", "date", "datHOWe", "12345Cherry"], ["apple", "AREThe", "cherry", "date", "datHOWe", "12345Cherry"])
    puts "ok 723 HEP_OK_TOKEN"
    check(724, ["YyouOU", "HELLO", "HOW", "Lorem", "YOU"], ["YyouOU", "HELLO", "HOW", "Lorem", "YOU"], ["YyouOU", "HELLO", "HOW", "Lorem", "YOU"])
    puts "ok 724 HEP_OK_TOKEN"
    check(725, ["adnmin", "aadmin", "admin", "hi", "aadmin"], ["adnmin", "aadmin", "admin", "hi", "aadmin"], ["adnmin", "aadmin", "admin", "hi", "aadmin"])
    puts "ok 725 HEP_OK_TOKEN"
    check(726, ["YyouOU", "HELLO", "WORLD", "HOW", "ARE"], ["YyouOU", "HELLO", "WORLD", "HOW", "ARE"], ["YyouOU", "HELLO", "WORLD", "HOW", "ARE"])
    puts "ok 726 HEP_OK_TOKEN"
    check(727, ["apple", "banana", "chherry"], ["apple", "banana", "chherry"], ["apple", "banana", "chherry"])
    puts "ok 727 HEP_OK_TOKEN"
    check(728, ["Cherry", "Date", "Date"], ["apple", "banana", "Apple", "date"], ["Cherry", "Date", "Date"])
    puts "ok 728 HEP_OK_TOKEN"
    check(729, ["hello", "world", "worl", "how", "howw", "are", "hoTydBzw"], ["hello", "world", "worl", "how", "howw", "are", "hoTydBzw"], ["hello", "world", "worl", "how", "howw", "are", "hoTydBzw"])
    puts "ok 729 HEP_OK_TOKEN"
    check(730, ["apple", "banana", "cherry", "date"], ["apple", "banana", "cherry", "date"], ["apple", "banana", "cherry", "date"])
    puts "ok 730 HEP_OK_TOKEN"
    check(731, ["brown", "Banana", "admin", "Banana", "Banana"], ["brown", "Banana", "admin", "Banana", "Banana"], ["brown", "Banana", "admin", "Banana", "Banana"])
    puts "ok 731 HEP_OK_TOKEN"
    check(732, ["YyouOU", "HLELLO", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 732 HEP_OK_TOKEN"
    check(733, ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "acdefg", "z"], ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "acdefg", "z"], ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "acdefg", "z"])
    puts "ok 733 HEP_OK_TOKEN"
    check(734, ["HELLO", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"])
    puts "ok 734 HEP_OK_TOKEN"
    check(735, ["broquickwn", "Banana"], ["broquickwn", "Banana"], ["broquickwn", "Banana"])
    puts "ok 735 HEP_OK_TOKEN"
    check(736, ["qrhstuvwxy", "z", "qrstuvwxy"], ["qrhstuvwxy", "z", "qrstuvwxy"], ["qrhstuvwxy", "z", "qrstuvwxy"])
    puts "ok 736 HEP_OK_TOKEN"
    check(737, ["abcdefg", "qrstuv", "lazy", "wxyz"], ["abcdefg", "qrstuv", "lazy", "wxyz"], ["abcdefg", "qrstuv", "lazy", "wxyz"])
    puts "ok 737 HEP_OK_TOKEN"
    check(738, ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "hijklmnopwxyz"], ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "hijklmnopwxyz"], ["abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "hijklmnopwxyz"])
    puts "ok 738 HEP_OK_TOKEN"
    check(739, ["HEELLO", "WORLD", "OU"], ["HEELLO", "WORLD", "OU"], ["HEELLO", "WORLD", "OU"])
    puts "ok 739 HEP_OK_TOKEN"
    check(740, ["apple", "AREThe", "cherry", "12345Cherry"], ["apple", "AREThe", "cherry", "12345Cherry"], ["apple", "AREThe", "cherry", "12345Cherry"])
    puts "ok 740 HEP_OK_TOKEN"
    check(741, ["adnmin", "aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"], ["adnmin", "aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"], ["adnmin", "aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"])
    puts "ok 741 HEP_OK_TOKEN"
    check(742, ["brown", "Banana", "admin", "brown", "admin", "brown", "brown", "brown"], ["brown", "Banana", "admin", "brown", "admin", "brown", "brown", "brown"], ["brown", "Banana", "admin", "brown", "admin", "brown", "brown", "brown"])
    puts "ok 742 HEP_OK_TOKEN"
    check(743, ["orver", "over", "qrstuvwxy"], ["orver", "over", "qrstuvwxy"], ["orver", "over", "qrstuvwxy"])
    puts "ok 743 HEP_OK_TOKEN"
    check(744, ["HELLO", "The", "HOW", "ARE", "YOU", "ARE"], ["HELLO", "The", "HOW", "ARE", "YOU", "ARE"], ["HELLO", "The", "HOW", "ARE", "YOU", "ARE"])
    puts "ok 744 HEP_OK_TOKEN"
    check(745, ["HELLO", "HOW", "AR", "YOU", "ARE"], ["HELLO", "HOW", "AR", "YOU", "ARE"], ["HELLO", "HOW", "AR", "YOU", "ARE"])
    puts "ok 745 HEP_OK_TOKEN"
    check(746, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qrstuv"])
    puts "ok 746 HEP_OK_TOKEN"
    check(747, ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 747 HEP_OK_TOKEN"
    check(748, ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date"])
    puts "ok 748 HEP_OK_TOKEN"
    check(749, ["Date"], ["Date"], ["Date"])
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, ["WxyZ", "world", "how", "howw", "worldd", "are", "dog", "you", "hoTydBzw", "world"], ["WxyZ", "world", "how", "howw", "worldd", "are", "dog", "you", "hoTydBzw", "world"], ["WxyZ", "world", "how", "howw", "worldd", "are", "dog", "you", "hoTydBzw", "world"])
    puts "ok 750 HEP_OK_TOKEN"
    check(751, ["AbCdEfG", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 751 HEP_OK_TOKEN"
    check(752, ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date", "howw"], ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date", "howw"], ["Banana", "HijKlMnOp", "HOWW", "Date", "Banana", "howw", "HOWW", "Date", "howw"])
    puts "ok 752 HEP_OK_TOKEN"
    check(753, ["the", "hi", "HOWqrstuabcdefgv", "admin", ""], ["the", "hi", "HOWqrstuabcdefgv", "admin", ""], ["the", "hi", "HOWqrstuabcdefgv", "admin", ""])
    puts "ok 753 HEP_OK_TOKEN"
    check(754, ["YyouOU", "HLELLO", "WORLD", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "ARE", "YOU"])
    puts "ok 754 HEP_OK_TOKEN"
    check(755, ["YOYU", "YOU", "hi", "admin"], ["YOYU", "YOU", "hi", "admin"], ["YOYU", "YOU", "hi", "admin"])
    puts "ok 755 HEP_OK_TOKEN"
    check(756, ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "brown", "wxyz", "qrstuv", "hijklmnop"], ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "brown", "wxyz", "qrstuv", "hijklmnop"], ["QrStUvWxyZ", "qrstulazyv", "hijklmno12345p", "qrstuv", "hijklmnop", "QrvWxyZ", "qrstuv", "brown", "wxyz", "qrstuv", "hijklmnop"])
    puts "ok 756 HEP_OK_TOKEN"
    check(757, ["apple", "12345Cherry", "how", "you", "12345Cherry", "you"], ["apple", "12345Cherry", "how", "you", "12345Cherry", "you"], ["apple", "12345Cherry", "how", "you", "12345Cherry", "you"])
    puts "ok 757 HEP_OK_TOKEN"
    check(758, ["apple", "banana", "date", "apple"], ["apple", "banana", "date", "apple"], ["apple", "banana", "date", "apple"])
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"])
    puts "ok 759 HEP_OK_TOKEN"
    check(760, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qsrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qsrstuv"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg", "qsrstuv"])
    puts "ok 760 HEP_OK_TOKEN"
    check(761, ["Apple", "12345", "56789"], ["OyoUU"], ["OyoUU"])
    puts "ok 761 HEP_OK_TOKEN"
    check(762, ["The", "quick", "brown", "fox", "jumps", "over", "the", "jumpss", "lazy"], ["Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "jumpss", "lazy"])
    puts "ok 762 HEP_OK_TOKEN"
    check(763, ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop", "fg", "abcdefg"], ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop", "fg", "abcdefg"], ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "qrstuv", "wxyz", "hijklmnop", "hijklmnop", "fg", "abcdefg"])
    puts "ok 763 HEP_OK_TOKEN"
    check(764, ["hi", "admin", "hi"], ["hi", "admin", "hi"], ["hi", "admin", "hi"])
    puts "ok 764 HEP_OK_TOKEN"
    check(765, ["hi", "brWORL9876543210Dwn"], ["hi", "brWORL9876543210Dwn"], ["hi", "brWORL9876543210Dwn"])
    puts "ok 765 HEP_OK_TOKEN"
    check(766, ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "hijkhlmnop", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "hijkhlmnop", "qrstuv"], ["abcdefg", "hijklmnop", "thHOWe", "qrstuv", "wxyz", "qrstuv", "hijkhlmnop", "qrstuv"])
    puts "ok 766 HEP_OK_TOKEN"
    check(767, ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"], ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"], ["fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"])
    puts "ok 767 HEP_OK_TOKEN"
    check(768, ["aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"], ["aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"], ["aadmin", "adminHELLOqrhstuvwxy", "hi", "aadmin"])
    puts "ok 768 HEP_OK_TOKEN"
    check(769, ["YyouOU", "HLELLO", "WORLD", "EARE", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "EARE", "ARE", "YOU"], ["YyouOU", "HLELLO", "WORLD", "EARE", "ARE", "YOU"])
    puts "ok 769 HEP_OK_TOKEN"
    check(770, ["12345", "56789"], ["12345", "56789"], ["12345", "56789"])
    puts "ok 770 HEP_OK_TOKEN"
    check(771, ["the", "hi", "HOWqrstuabcdefgv", "admin"], ["the", "hi", "HOWqrstuabcdefgv", "admin"], ["the", "hi", "HOWqrstuabcdefgv", "admin"])
    puts "ok 771 HEP_OK_TOKEN"
    check(772, ["appe", "apple", "OOyoUUUAREThe", "cherry", "12345Cherry"], ["appe", "apple", "OOyoUUUAREThe", "cherry", "12345Cherry"], ["appe", "apple", "OOyoUUUAREThe", "cherry", "12345Cherry"])
    puts "ok 772 HEP_OK_TOKEN"
    check(773, ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "HOWW", "Cherry", "Banana", "HOWW", "Date"])
    puts "ok 773 HEP_OK_TOKEN"
    check(774, ["abcdefg", "fg", "hijklmnop", "qrstuv", "worldd"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "worldd"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "worldd"])
    puts "ok 774 HEP_OK_TOKEN"
    check(775, ["HOW"], ["HOW"], ["HOW"])
    puts "ok 775 HEP_OK_TOKEN"
    check(776, ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"])
    puts "ok 776 HEP_OK_TOKEN"
    check(777, ["apple", "abanana", "crherry", "date"], ["apple", "abanana", "crherry", "date"], ["apple", "abanana", "crherry", "date"])
    puts "ok 777 HEP_OK_TOKEN"
    check(778, ["acdefg", "apple", "OOyoUUUAametREThe", "cherry", "12345Cherry"], ["acdefg", "apple", "OOyoUUUAametREThe", "cherry", "12345Cherry"], ["acdefg", "apple", "OOyoUUUAametREThe", "cherry", "12345Cherry"])
    puts "ok 778 HEP_OK_TOKEN"
    check(779, ["WHOW", "HELLO", "WORLD", "HOW", "ARE"], ["WHOW", "HELLO", "WORLD", "HOW", "ARE"], ["WHOW", "HELLO", "WORLD", "HOW", "ARE"])
    puts "ok 779 HEP_OK_TOKEN"
    check(780, ["YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"])
    puts "ok 780 HEP_OK_TOKEN"
    check(781, ["appe", "apple", "OOyoUUUAREThe", "12345Cherry"], ["appe", "apple", "OOyoUUUAREThe", "12345Cherry"], ["appe", "apple", "OOyoUUUAREThe", "12345Cherry"])
    puts "ok 781 HEP_OK_TOKEN"
    check(782, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "AaBbCcDdEeFfGgHhIiJjKrSsT", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"])
    puts "ok 782 HEP_OK_TOKEN"
    check(783, ["wxyzYOYU", "brown", "hi", "admin"], ["wxyzYOYU", "brown", "hi", "admin"], ["wxyzYOYU", "brown", "hi", "admin"])
    puts "ok 783 HEP_OK_TOKEN"
    check(784, ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi"], ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi"], ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi"])
    puts "ok 784 HEP_OK_TOKEN"
    check(785, ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin"], ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin"], ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin"])
    puts "ok 785 HEP_OK_TOKEN"
    check(786, ["YOYU", "YOU", "haadmin", "admin", "YOYU"], ["YOYU", "YOU", "haadmin", "admin", "YOYU"], ["YOYU", "YOU", "haadmin", "admin", "YOYU"])
    puts "ok 786 HEP_OK_TOKEN"
    check(787, ["adoge", "apple", "AREThe", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"], ["adoge", "apple", "AREThe", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"], ["adoge", "apple", "AREThe", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"])
    puts "ok 787 HEP_OK_TOKEN"
    check(788, ["fg", "qrstuv", "hijklmnop"], ["fg", "qrstuv", "hijklmnop"], ["fg", "qrstuv", "hijklmnop"])
    puts "ok 788 HEP_OK_TOKEN"
    check(789, ["aadmin", "hi", "aadmin"], ["aadmin", "hi", "aadmin"], ["aadmin", "hi", "aadmin"])
    puts "ok 789 HEP_OK_TOKEN"
    check(790, ["YyouOU", "HLELLO", "WORLD", "E", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "E", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "E", "WORLLD", "YOU"])
    puts "ok 790 HEP_OK_TOKEN"
    check(791, ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU"], ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 791 HEP_OK_TOKEN"
    check(792, ["qrstuvwxy", "z"], ["qrstuvwxy", "z"], ["qrstuvwxy", "z"])
    puts "ok 792 HEP_OK_TOKEN"
    check(793, ["abcdefg", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "qrstuv", "wxyz", "qrstuv"], ["abcdefg", "qrstuv", "wxyz", "qrstuv"])
    puts "ok 793 HEP_OK_TOKEN"
    check(794, ["apple", "abanana", "crherry", "date", "abanana"], ["apple", "abanana", "crherry", "date", "abanana"], ["apple", "abanana", "crherry", "date", "abanana"])
    puts "ok 794 HEP_OK_TOKEN"
    check(795, ["hello", "hi", "admin"], ["hello", "hi", "admin"], ["hello", "hi", "admin"])
    puts "ok 795 HEP_OK_TOKEN"
    check(796, ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "WORLD", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "WORLD", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "qrstuv", "WORLD", "qrstuv"])
    puts "ok 796 HEP_OK_TOKEN"
    check(797, ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "ovoer", "dog", "fox"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "ovoer", "dog", "fox"], ["The", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "ovoer", "dog", "fox"])
    puts "ok 797 HEP_OK_TOKEN"
    check(798, ["AbCdEfG", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 798 HEP_OK_TOKEN"
    check(799, ["YyouOU", "HWOW", "HELLO", "WORLD", "HOW", "YOU"], ["YyouOU", "HWOW", "HELLO", "WORLD", "HOW", "YOU"], ["YyouOU", "HWOW", "HELLO", "WORLD", "HOW", "YOU"])
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, ["wxyzYOYUz", "brown", "hi", "admin", "hi"], ["wxyzYOYUz", "brown", "hi", "admin", "hi"], ["wxyzYOYUz", "brown", "hi", "admin", "hi"])
    puts "ok 800 HEP_OK_TOKEN"
    check(801, ["The", "quick", "brown", "fox", "over", "brWORL9876543210Dwn", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "over", "brWORL9876543210Dwn", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "over", "brWORL9876543210Dwn", "the", "lazy", "dog"])
    puts "ok 801 HEP_OK_TOKEN"
    check(802, ["HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"], ["HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"], ["HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"])
    puts "ok 802 HEP_OK_TOKEN"
    check(803, ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "OU"], ["HELLO", "WORLD", "HOW", "ARE", "OU", "WORLD", "OU"])
    puts "ok 803 HEP_OK_TOKEN"
    check(804, ["apple", "OOyoUUUAREThe", "date", "apple", "date"], ["apple", "OOyoUUUAREThe", "date", "apple", "date"], ["apple", "OOyoUUUAREThe", "date", "apple", "date"])
    puts "ok 804 HEP_OK_TOKEN"
    check(805, ["admin"], ["admin"], ["admin"])
    puts "ok 805 HEP_OK_TOKEN"
    check(806, ["hello", "qrstuabcdefgv", "h", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are"])
    puts "ok 806 HEP_OK_TOKEN"
    check(807, ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "quick", "brown", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"])
    puts "ok 807 HEP_OK_TOKEN"
    check(808, ["AbCdEfG", "wz"], ["AbCdEfG", "wz"], ["AbCdEfG", "wz"])
    puts "ok 808 HEP_OK_TOKEN"
    check(809, ["hhello", "hello", "world", "how", "are", "you"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 809 HEP_OK_TOKEN"
    check(810, ["apple", "OOyoUUUAREThe", "AREThe", "a", "cherry", "12345Cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "a", "cherry", "12345Cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "a", "cherry", "12345Cherry"])
    puts "ok 810 HEP_OK_TOKEN"
    check(811, ["AbCdEfG", "admin", "QrStUvWxyZ", "dmin", "UuVvWwXxYyZz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 811 HEP_OK_TOKEN"
    check(812, ["HOW", "ARE", "YOU", "ARE", "HOW"], ["HOW", "ARE", "YOU", "ARE", "HOW"], ["HOW", "ARE", "YOU", "ARE", "HOW"])
    puts "ok 812 HEP_OK_TOKEN"
    check(813, ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp"])
    puts "ok 813 HEP_OK_TOKEN"
    check(814, ["jumps123Cherry45"], ["jumps123Cherry45"], ["jumps123Cherry45"])
    puts "ok 814 HEP_OK_TOKEN"
    check(815, ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "wxyz", "qrstuv"])
    puts "ok 815 HEP_OK_TOKEN"
    check(816, ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"])
    puts "ok 816 HEP_OK_TOKEN"
    check(817, ["apple", "banana", "date", "apple", "apple"], ["apple", "banana", "date", "apple", "apple"], ["apple", "banana", "date", "apple", "apple"])
    puts "ok 817 HEP_OK_TOKEN"
    check(818, ["wxyzYOYU", "brown", "hi", "admin", "wxyzYOYU"], ["wxyzYOYU", "brown", "hi", "admin", "wxyzYOYU"], ["wxyzYOYU", "brown", "hi", "admin", "wxyzYOYU"])
    puts "ok 818 HEP_OK_TOKEN"
    check(819, ["adoge", "apple", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"], ["adoge", "apple", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"], ["adoge", "apple", "cherry", "date", "datHOWe", "AUOUEThe", "12345Cherry"])
    puts "ok 819 HEP_OK_TOKEN"
    check(820, ["qrstuv", "wxywz"], ["qrstuv", "wxywz"], ["qrstuv", "wxywz"])
    puts "ok 820 HEP_OK_TOKEN"
    check(821, ["BaHOWqrstuabcdefgvnana", "Banana"], ["BaHOWqrstuabcdefgvnana", "Banana"], ["BaHOWqrstuabcdefgvnana", "Banana"])
    puts "ok 821 HEP_OK_TOKEN"
    check(822, ["YOU", "hi", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"], ["YOU", "hi", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"], ["YOU", "hi", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"])
    puts "ok 822 HEP_OK_TOKEN"
    check(823, ["YyouOU", "WORLLLD", "WORLD", "WORLD", "A12345CherryE", "WORLLD", "YOU"], ["YyouOU", "WORLLLD", "WORLD", "WORLD", "A12345CherryE", "WORLLD", "YOU"], ["YyouOU", "WORLLLD", "WORLD", "WORLD", "A12345CherryE", "WORLLD", "YOU"])
    puts "ok 823 HEP_OK_TOKEN"
    check(824, ["Bana", "HijKlMnOphijklmnop", "UOU", "Cherry", "Date", "Banana"], ["Bana", "HijKlMnOphijklmnop", "UOU", "Cherry", "Date", "Banana"], ["Bana", "HijKlMnOphijklmnop", "UOU", "Cherry", "Date", "Banana"])
    puts "ok 824 HEP_OK_TOKEN"
    check(825, ["dadipiscingate", "banana", "date", "apple"], ["dadipiscingate", "banana", "date", "apple"], ["dadipiscingate", "banana", "date", "apple"])
    puts "ok 825 HEP_OK_TOKEN"
    check(826, ["The", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"])
    puts "ok 826 HEP_OK_TOKEN"
    check(827, ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"], ["abcdefg", "fg", "hijklmnop", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"])
    puts "ok 827 HEP_OK_TOKEN"
    check(828, ["brown", "admin", "Banana", "Banana"], ["brown", "admin", "Banana", "Banana"], ["brown", "admin", "Banana", "Banana"])
    puts "ok 828 HEP_OK_TOKEN"
    check(829, ["Banana", "Cherry", "Date"], ["apple", "chery", "date"], ["apple", "chery", "date"])
    puts "ok 829 HEP_OK_TOKEN"
    check(830, ["apple", "AREThe", "wz", "date", "12345Cherry", "wz"], ["apple", "AREThe", "wz", "date", "12345Cherry", "wz"], ["apple", "AREThe", "wz", "date", "12345Cherry", "wz"])
    puts "ok 830 HEP_OK_TOKEN"
    check(831, ["abcdefg", "hijklpmnop", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "abcdefg"], ["abcdefg", "hijklpmnop", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "abcdefg"], ["abcdefg", "hijklpmnop", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "abcdefg"])
    puts "ok 831 HEP_OK_TOKEN"
    check(832, ["banana", "date", "apple"], ["banana", "date", "apple"], ["banana", "date", "apple"])
    puts "ok 832 HEP_OK_TOKEN"
    check(833, ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 833 HEP_OK_TOKEN"
    check(834, ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 834 HEP_OK_TOKEN"
    check(835, ["abcdefg", "hijklmnop", "qrstuvwxy", "UuVvWwVXxYyZz", "z", "UuVvWwVXxYyZz", "UuVvWwVXxYyZz"], ["abcdefg", "hijklmnop", "qrstuvwxy", "UuVvWwVXxYyZz", "z", "UuVvWwVXxYyZz", "UuVvWwVXxYyZz"], ["abcdefg", "hijklmnop", "qrstuvwxy", "UuVvWwVXxYyZz", "z", "UuVvWwVXxYyZz", "UuVvWwVXxYyZz"])
    puts "ok 835 HEP_OK_TOKEN"
    check(836, ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "YyouOU"])
    puts "ok 836 HEP_OK_TOKEN"
    check(837, ["hello", "qrstuabcdefgv", "h", "how", "you", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "you", "how", "are"], ["hello", "qrstuabcdefgv", "h", "how", "you", "how", "are"])
    puts "ok 837 HEP_OK_TOKEN"
    check(838, ["abcdefg", "hijklmnop", "qrstuv", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 838 HEP_OK_TOKEN"
    check(839, ["WxyZ", "world", "how", "worldd", "are", "dog", "you", "hoTydBzw", "world"], ["WxyZ", "world", "how", "worldd", "are", "dog", "you", "hoTydBzw", "world"], ["WxyZ", "world", "how", "worldd", "are", "dog", "you", "hoTydBzw", "world"])
    puts "ok 839 HEP_OK_TOKEN"
    check(840, ["how", "are", "yoU", "yoyU", "how", "yoyU"], ["how", "are", "yoU", "yoyU", "how", "yoyU"], ["how", "are", "yoU", "yoyU", "how", "yoyU"])
    puts "ok 840 HEP_OK_TOKEN"
    check(841, ["hjumps123Cherry45ello", "hello", "qrstuabcdefgv", "h", "how", "are"], ["hjumps123Cherry45ello", "hello", "qrstuabcdefgv", "h", "how", "are"], ["hjumps123Cherry45ello", "hello", "qrstuabcdefgv", "h", "how", "are"])
    puts "ok 841 HEP_OK_TOKEN"
    check(842, ["wxythez", "abcdefg", "hijklmno12345p", "hijklmnop", "qrstuv", "z"], ["wxythez", "abcdefg", "hijklmno12345p", "hijklmnop", "qrstuv", "z"], ["wxythez", "abcdefg", "hijklmno12345p", "hijklmnop", "qrstuv", "z"])
    puts "ok 842 HEP_OK_TOKEN"
    check(843, ["HOW", "HOW"], ["HOW", "HOW"], ["HOW", "HOW"])
    puts "ok 843 HEP_OK_TOKEN"
    check(844, ["AR", "HLELLO", "WORLD", "E", "WORLLD", "YOU", "YOU"], ["AR", "HLELLO", "WORLD", "E", "WORLLD", "YOU", "YOU"], ["AR", "HLELLO", "WORLD", "E", "WORLLD", "YOU", "YOU"])
    puts "ok 844 HEP_OK_TOKEN"
    check(845, ["HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"])
    puts "ok 845 HEP_OK_TOKEN"
    check(846, ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "HijKlMnOp", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 846 HEP_OK_TOKEN"
    check(847, ["abcdefg", "hijklmnop", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 847 HEP_OK_TOKEN"
    check(848, ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"])
    puts "ok 848 HEP_OK_TOKEN"
    check(849, ["abcdefg", "qrstudatev", "wxyz", "qrstuv"], ["abcdefg", "qrstudatev", "wxyz", "qrstuv"], ["abcdefg", "qrstudatev", "wxyz", "qrstuv"])
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "zz", "acdefg", "z"], ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "zz", "acdefg", "z"], ["zz", "cherry", "abcdefg", "hijklmnop", "qrstuvwxy", "z", "zz", "acdefg", "z"])
    puts "ok 850 HEP_OK_TOKEN"
    check(851, ["YyouOU", "HLELLO", "WORLD", "WWORLLD", "ARE", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "WWORLLD", "ARE", "WORLLD", "YOU"], ["YyouOU", "HLELLO", "WORLD", "WWORLLD", "ARE", "WORLLD", "YOU"])
    puts "ok 851 HEP_OK_TOKEN"
    check(852, ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "xfox", "wxyz", "hijklmnop", "hijklmnop", "abcdefg"], ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "xfox", "wxyz", "hijklmnop", "hijklmnop", "abcdefg"], ["abcdefg", "hijklamet", "HijKlMnOphijklmnop", "xfox", "wxyz", "hijklmnop", "hijklmnop", "abcdefg"])
    puts "ok 852 HEP_OK_TOKEN"
    check(853, ["the", "hi", "admarein", "", "the"], ["the", "hi", "admarein", "", "the"], ["the", "hi", "admarein", "", "the"])
    puts "ok 853 HEP_OK_TOKEN"
    check(854, ["cherry", "abcdefg", "qrstuvwxy", "z", "qrstuvwxy", "abcdefg"], ["cherry", "abcdefg", "qrstuvwxy", "z", "qrstuvwxy", "abcdefg"], ["cherry", "abcdefg", "qrstuvwxy", "z", "qrstuvwxy", "abcdefg"])
    puts "ok 854 HEP_OK_TOKEN"
    check(855, ["apple", "banana", "cherry", "hibana", "date"], ["apple", "banana", "cherry", "hibana", "date"], ["apple", "banana", "cherry", "hibana", "date"])
    puts "ok 855 HEP_OK_TOKEN"
    check(856, ["HELLO", "wxyzYOYUz", "AaBbCcDdEeFfGgHhIiJjKrSsT", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "wxyzYOYUz", "AaBbCcDdEeFfGgHhIiJjKrSsT", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"], ["HELLO", "wxyzYOYUz", "AaBbCcDdEeFfGgHhIiJjKrSsT", "WORLD", "datHOWe", "ARE", "YOU", "WORLD", "WORLD"])
    puts "ok 856 HEP_OK_TOKEN"
    check(857, ["h", "how", "are", "Bananayou"], ["h", "how", "are", "Bananayou"], ["h", "how", "are", "Bananayou"])
    puts "ok 857 HEP_OK_TOKEN"
    check(858, ["YyouOU", "HWOW", "HELLO", "WHWOW", "WORLD", "HOW", "YOU", "YOU"], ["YyouOU", "HWOW", "HELLO", "WHWOW", "WORLD", "HOW", "YOU", "YOU"], ["YyouOU", "HWOW", "HELLO", "WHWOW", "WORLD", "HOW", "YOU", "YOU"])
    puts "ok 858 HEP_OK_TOKEN"
    check(859, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "QrStUvW", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "UuVvWwXxYyZz", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 859 HEP_OK_TOKEN"
    check(860, ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE"], ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE"], ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE"])
    puts "ok 860 HEP_OK_TOKEN"
    check(861, ["brown", "admin", "Banana", "admin"], ["brown", "admin", "Banana", "admin"], ["brown", "admin", "Banana", "admin"])
    puts "ok 861 HEP_OK_TOKEN"
    check(862, [], ["hi", "admin", "hi"], [])
    puts "ok 862 HEP_OK_TOKEN"
    check(863, ["fg", "qrstuv"], ["fg", "qrstuv"], ["fg", "qrstuv"])
    puts "ok 863 HEP_OK_TOKEN"
    check(864, ["HELLO", "WORLD", "HOW", "OyoUU", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "Ohi", "WORLD", "HOW"])
    puts "ok 864 HEP_OK_TOKEN"
    check(865, ["over", "qrstuvwxworldy"], ["over", "qrstuvwxworldy"], ["over", "qrstuvwxworldy"])
    puts "ok 865 HEP_OK_TOKEN"
    check(866, ["WHOW", "HELLO", "WORLD", "HOW", "HOW"], ["WHOW", "HELLO", "WORLD", "HOW", "HOW"], ["WHOW", "HELLO", "WORLD", "HOW", "HOW"])
    puts "ok 866 HEP_OK_TOKEN"
    check(867, ["hhi", "hi", "admin"], ["hhi", "hi", "admin"], ["hhi", "hi", "admin"])
    puts "ok 867 HEP_OK_TOKEN"
    check(868, ["hello", "hi", "adnmin"], ["hello", "hi", "adnmin"], ["hello", "hi", "adnmin"])
    puts "ok 868 HEP_OK_TOKEN"
    check(869, ["fg", "hijklmnophijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"], ["fg", "hijklmnophijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"], ["fg", "hijklmnophijklmnop", "qrstuv", "wxyz", "hijklmnop", "fg"])
    puts "ok 869 HEP_OK_TOKEN"
    check(870, ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"], ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"], ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD"])
    puts "ok 870 HEP_OK_TOKEN"
    check(871, ["h", "how", "are", "Bananayou", "how"], ["h", "how", "are", "Bananayou", "how"], ["h", "how", "are", "Bananayou", "how"])
    puts "ok 871 HEP_OK_TOKEN"
    check(872, ["Banana", "HOWW", "Cherry", "Datee", "Banana"], ["Banana", "HOWW", "Cherry", "Datee", "Banana"], ["Banana", "HOWW", "Cherry", "Datee", "Banana"])
    puts "ok 872 HEP_OK_TOKEN"
    check(873, ["Banana", "qrhstuvwxy", "HOWW", "Date", "Banana", "Date"], ["Banana", "qrhstuvwxy", "HOWW", "Date", "Banana", "Date"], ["Banana", "qrhstuvwxy", "HOWW", "Date", "Banana", "Date"])
    puts "ok 873 HEP_OK_TOKEN"
    check(874, ["Lorem", "ipsum", "you", "dolor", "jumps", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "dolor", "jumps", "amet", "consectetur", "adipiscing", "elit"], ["Lorem", "ipsum", "you", "dolor", "jumps", "amet", "consectetur", "adipiscing", "elit"])
    puts "ok 874 HEP_OK_TOKEN"
    check(875, ["dolor", "apple", "banana", "banana"], ["dolor", "apple", "banana", "banana"], ["dolor", "apple", "banana", "banana"])
    puts "ok 875 HEP_OK_TOKEN"
    check(876, ["YyouOU", "HWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "HOW", "YyouOU", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "HOW", "YyouOU", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "HOW", "YyouOU", "YyouOU"])
    puts "ok 876 HEP_OK_TOKEN"
    check(877, ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "YyouOUconsectetur"], ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "YyouOUconsectetur"], ["Lorem", "ipsum", "you", "dolor", "sit", "amet", "consectetur", "adipiscing", "YyouOUconsectetur"])
    puts "ok 877 HEP_OK_TOKEN"
    check(878, ["aadmin", "adminHELLOqrhstuvwxy", "hi", "hi", "aadmin"], ["aadmin", "adminHELLOqrhstuvwxy", "hi", "hi", "aadmin"], ["aadmin", "adminHELLOqrhstuvwxy", "hi", "hi", "aadmin"])
    puts "ok 878 HEP_OK_TOKEN"
    check(879, ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouOU"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouOU"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouOU"])
    puts "ok 879 HEP_OK_TOKEN"
    check(880, ["AbCdEfG", "HijKlMnOp", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "wxyz"], ["abcdefg", "hijklmnop", "wxyz"])
    puts "ok 880 HEP_OK_TOKEN"
    check(881, ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "orver"], ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "orver"], ["HijKlMnOp", "abcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "orver"])
    puts "ok 881 HEP_OK_TOKEN"
    check(882, ["hi", "aadmin"], ["hi", "aadmin"], ["hi", "aadmin"])
    puts "ok 882 HEP_OK_TOKEN"
    check(883, ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "9876543210", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "9876543210", "YyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "9876543210", "YyouOU"])
    puts "ok 883 HEP_OK_TOKEN"
    check(884, ["HELLO", "admarein", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"], ["HELLO", "admarein", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"], ["HELLO", "admarein", "YOU", "HOWqrstuabcdefgv", "HOWW", "WORLD", "HOW", "OOU", "OU", "HOW"])
    puts "ok 884 HEP_OK_TOKEN"
    check(885, ["Cherry", "date"], ["Cherry", "date"], ["Cherry", "date"])
    puts "ok 885 HEP_OK_TOKEN"
    check(886, ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "are"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "are"])
    puts "ok 886 HEP_OK_TOKEN"
    check(887, ["hjumps123Cherry45ello", "hello", "h", "how", "are"], ["hjumps123Cherry45ello", "hello", "h", "how", "are"], ["hjumps123Cherry45ello", "hello", "h", "how", "are"])
    puts "ok 887 HEP_OK_TOKEN"
    check(888, ["hello", "world", "how", "are", "hello"], [], [])
    puts "ok 888 HEP_OK_TOKEN"
    check(889, ["YyouOU", "HELLO", "HOW", "YOU"], ["YyouOU", "HELLO", "HOW", "YOU"], ["YyouOU", "HELLO", "HOW", "YOU"])
    puts "ok 889 HEP_OK_TOKEN"
    check(890, ["HELLOqrhstuvwxy", "HO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HELLOqrhstuvwxy", "HO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"], ["HELLOqrhstuvwxy", "HO", "WORLD", "HOW", "OyoUU", "ARE", "Ohi", "WORLD", "HOW", "HOW"])
    puts "ok 890 HEP_OK_TOKEN"
    check(891, ["abcdefg", "hijklmnop", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT", "hijklmnop", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"], ["HiOjKlMnOp", "AbCdEfG", "HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 891 HEP_OK_TOKEN"
    check(892, [], ["abcdefg", "abcdefg"], [])
    puts "ok 892 HEP_OK_TOKEN"
    check(893, ["abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv"], ["abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv"])
    puts "ok 893 HEP_OK_TOKEN"
    check(894, ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "abcdhelloefg", "z", "qrstuvwxy", "hijklmnop"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "abcdhelloefg", "z", "qrstuvwxy", "hijklmnop"], ["cherry", "abcdefg", "hijklmnop", "qrhstuvwxy", "abcdhelloefg", "z", "qrstuvwxy", "hijklmnop"])
    puts "ok 894 HEP_OK_TOKEN"
    check(895, ["The", "lahhellozy", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "lahhellozy", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"], ["The", "lahhellozy", "quick", "brown", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog", "fox"])
    puts "ok 895 HEP_OK_TOKEN"
    check(896, ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW"])
    puts "ok 896 HEP_OK_TOKEN"
    check(897, ["HijKlMnOp", "QrStUv", "AbCdEfG"], ["HijKlMnOp", "QrStUv", "AbCdEfG"], ["HijKlMnOp", "QrStUv", "AbCdEfG"])
    puts "ok 897 HEP_OK_TOKEN"
    check(898, ["abcdefg", "fg", "hijklmnop", "abyoucdefg", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"], ["abcdefg", "fg", "hijklmnop", "abyoucdefg", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"], ["abcdefg", "fg", "hijklmnop", "abyoucdefg", "qrstuv", "wxyz", "hijklmnop", "qrstuv", "qrstuv"])
    puts "ok 898 HEP_OK_TOKEN"
    check(899, ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU"], ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU"], ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU"])
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, ["qrstuvwxy", "zz", "z", "z"], ["qrstuvwxy", "zz", "z", "z"], ["qrstuvwxy", "zz", "z", "z"])
    puts "ok 900 HEP_OK_TOKEN"
    check(901, ["Lorem", "ipsum", "dolor", "sit", "amet", "ametUuVvWwVXxYyZz", "adipiscing", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "ametUuVvWwVXxYyZz", "adipiscing", "elit"], ["Lorem", "ipsum", "dolor", "sit", "amet", "ametUuVvWwVXxYyZz", "adipiscing", "elit"])
    puts "ok 901 HEP_OK_TOKEN"
    check(902, ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry", "cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry", "cherry"], ["apple", "OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry", "cherry"])
    puts "ok 902 HEP_OK_TOKEN"
    check(903, ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 903 HEP_OK_TOKEN"
    check(904, ["HELLO", "WORLD", "HOW", "hibana", "ARE", "YOU", "ARE"], ["HELLO", "WORLD", "HOW", "hibana", "ARE", "YOU", "ARE"], ["HELLO", "WORLD", "HOW", "hibana", "ARE", "YOU", "ARE"])
    puts "ok 904 HEP_OK_TOKEN"
    check(905, ["HELLO", "WORLD", "HOW", "OyoUU", "brcoquickwn", "ARE", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "brcoquickwn", "ARE", "Ohi", "WORLD", "HOW"], ["HELLO", "WORLD", "HOW", "OyoUU", "brcoquickwn", "ARE", "Ohi", "WORLD", "HOW"])
    puts "ok 905 HEP_OK_TOKEN"
    check(906, ["hello", "how", "are", "you", "how", "are"], ["hello", "how", "are", "you", "how", "are"], ["hello", "how", "are", "you", "how", "are"])
    puts "ok 906 HEP_OK_TOKEN"
    check(907, ["brown", "Banana", "admin", "worl", "Banana"], ["brown", "Banana", "admin", "worl", "Banana"], ["brown", "Banana", "admin", "worl", "Banana"])
    puts "ok 907 HEP_OK_TOKEN"
    check(908, ["HOW", "HOW", "HOHW", "HOW"], ["HOW", "HOW", "HOHW", "HOW"], ["HOW", "HOW", "HOHW", "HOW"])
    puts "ok 908 HEP_OK_TOKEN"
    check(909, ["qrstuvwxy", "zz", "z", "z", "z", "zz"], ["qrstuvwxy", "zz", "z", "z", "z", "zz"], ["qrstuvwxy", "zz", "z", "z", "z", "zz"])
    puts "ok 909 HEP_OK_TOKEN"
    check(910, ["HLELLO", "WOORLD", "HOW", "AERE", "YOU", "AERE", "AERE"], ["HLELLO", "WOORLD", "HOW", "AERE", "YOU", "AERE", "AERE"], ["HLELLO", "WOORLD", "HOW", "AERE", "YOU", "AERE", "AERE"])
    puts "ok 910 HEP_OK_TOKEN"
    check(911, ["yoyU", "wxythez", "12ipsum7890", "hijklmno12345p", "hijklmnop", "qrstuv", "z"], ["yoyU", "wxythez", "12ipsum7890", "hijklmno12345p", "hijklmnop", "qrstuv", "z"], ["yoyU", "wxythez", "12ipsum7890", "hijklmno12345p", "hijklmnop", "qrstuv", "z"])
    puts "ok 911 HEP_OK_TOKEN"
    check(912, ["HOW", "brWORL9876543210Dwn", "HOW"], ["HOW", "brWORL9876543210Dwn", "HOW"], ["HOW", "brWORL9876543210Dwn", "HOW"])
    puts "ok 912 HEP_OK_TOKEN"
    check(913, ["jumps123Cherry45", "h", "how", "are", "HiOjKlMnOp", "you"], ["jumps123Cherry45", "h", "how", "are", "HiOjKlMnOp", "you"], ["jumps123Cherry45", "h", "how", "are", "HiOjKlMnOp", "you"])
    puts "ok 913 HEP_OK_TOKEN"
    check(914, ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "ddate", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlqrstuabcdefgvMnOp"], ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "ddate", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlqrstuabcdefgvMnOp"], ["AbCdEfG", "HijKlqrstuabcdefgvMnOp", "ddate", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "HijKlMnOp", "HijKlMnOp", "HijKlqrstuabcdefgvMnOp"])
    puts "ok 914 HEP_OK_TOKEN"
    check(915, ["abcdefg", "OOU", "abcdefg"], ["abcdefg", "OOU", "abcdefg"], ["abcdefg", "OOU", "abcdefg"])
    puts "ok 915 HEP_OK_TOKEN"
    check(916, ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "HijKlMnOp", "you"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "HijKlMnOp", "you"], ["hello", "qrstuabcdefgv", "h", "how", "are", "you", "how", "are", "HijKlMnOp", "you"])
    puts "ok 916 HEP_OK_TOKEN"
    check(917, ["HELLO", "WORL9876543210D", "HOW", "ARE", "HELOHELLO", "OU"], ["HELLO", "WORL9876543210D", "HOW", "ARE", "HELOHELLO", "OU"], ["HELLO", "WORL9876543210D", "HOW", "ARE", "HELOHELLO", "OU"])
    puts "ok 917 HEP_OK_TOKEN"
    check(918, ["fox", "jumps123Cherry45", "WORLD", "HOW", "UOU"], ["fox", "jumps123Cherry45", "WORLD", "HOW", "UOU"], ["fox", "jumps123Cherry45", "WORLD", "HOW", "UOU"])
    puts "ok 918 HEP_OK_TOKEN"
    check(919, ["hello", "hi"], ["hello", "hi"], ["hello", "hi"])
    puts "ok 919 HEP_OK_TOKEN"
    check(920, ["apple", "cherry", "date", "datHOWe", "12345Cherry"], ["apple", "cherry", "date", "datHOWe", "12345Cherry"], ["apple", "cherry", "date", "datHOWe", "12345Cherry"])
    puts "ok 920 HEP_OK_TOKEN"
    check(921, ["Apple", "Banana", "HOWW", "Cherry", "Bnana"], ["Apple", "Banana", "HOWW", "Cherry", "Bnana"], ["Apple", "Banana", "HOWW", "Cherry", "Bnana"])
    puts "ok 921 HEP_OK_TOKEN"
    check(922, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "YOUUuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "HijKlMnOp", "UuVvWwXxYyZz"], ["abcdefg", "hijklmnop", "cherry", "qrstuv", "wxyz", "abcdefg"], ["abcdefg", "hijklmnop", "cherry", "qrstuv", "wxyz", "abcdefg"])
    puts "ok 922 HEP_OK_TOKEN"
    check(923, ["The", "browWWORLLD", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "browWWORLLD", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"], ["The", "browWWORLLD", "xfox", "fox", "jumps", "sit", "over", "the", "lazy", "OU", "dog"])
    puts "ok 923 HEP_OK_TOKEN"
    check(924, ["dolor", "banaqrstudatev", "apple", "banana", "banana"], ["dolor", "banaqrstudatev", "apple", "banana", "banana"], ["dolor", "banaqrstudatev", "apple", "banana", "banana"])
    puts "ok 924 HEP_OK_TOKEN"
    check(925, ["YOU", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"], ["YOU", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"], ["YOU", "AaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "admin"])
    puts "ok 925 HEP_OK_TOKEN"
    check(926, ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "sit"], ["amaet", "Lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit", "sit"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "sit"])
    puts "ok 926 HEP_OK_TOKEN"
    check(927, ["apple", "banana", "apOUple", "hibana", "date"], ["apple", "banana", "apOUple", "hibana", "date"], ["apple", "banana", "apOUple", "hibana", "date"])
    puts "ok 927 HEP_OK_TOKEN"
    check(928, ["abcdefg", "hijklmnop", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT", "hijklmnop", "wxyAaBbCcDdEeFfGgHhIiJjKrSsT"], ["HiOjKlMnOp", "OyoUU", "HijKlMnOp", "QrStUv", "WxyZ"], ["HiOjKlMnOp", "OyoUU", "HijKlMnOp", "QrStUv", "WxyZ"])
    puts "ok 928 HEP_OK_TOKEN"
    check(929, ["A12345CherryEhi", "the", "hi", "HOWqrstuabcdefgv", ""], ["A12345CherryEhi", "the", "hi", "HOWqrstuabcdefgv", ""], ["A12345CherryEhi", "the", "hi", "HOWqrstuabcdefgv", ""])
    puts "ok 929 HEP_OK_TOKEN"
    check(930, ["brockwn", "Banana"], ["brockwn", "Banana"], ["brockwn", "Banana"])
    puts "ok 930 HEP_OK_TOKEN"
    check(931, ["HOW", "HOW", "HOHW", "HOW", "HOW"], ["HOW", "HOW", "HOHW", "HOW", "HOW"], ["HOW", "HOW", "HOHW", "HOW", "HOW"])
    puts "ok 931 HEP_OK_TOKEN"
    check(932, ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "how"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "how"], ["hello", "world", "how", "howw", "are", "you", "hoTydBzw", "how"])
    puts "ok 932 HEP_OK_TOKEN"
    check(933, ["YyouOU", "WORLD", "HOW", "ARE"], ["YyouOU", "WORLD", "HOW", "ARE"], ["YyouOU", "WORLD", "HOW", "ARE"])
    puts "ok 933 HEP_OK_TOKEN"
    check(934, ["AbCdEfG", "AEbCdEfG", "yoU", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "AEbCdEfG", "yoU", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "AEbCdEfG", "yoU", "date", "QrStUv", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsWHOWT", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 934 HEP_OK_TOKEN"
    check(935, ["YOYU", "hi", "admin"], ["YOYU", "hi", "admin"], ["YOYU", "hi", "admin"])
    puts "ok 935 HEP_OK_TOKEN"
    check(936, ["hhello", "hello", "world", "how", "are", "you", "how"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"], ["HELLO", "WORLD", "HOW", "ARE", "YOU"])
    puts "ok 936 HEP_OK_TOKEN"
    check(937, ["fg", "hijklmnop", "qrstuv", "wxyz"], ["fg", "hijklmnop", "qrstuv", "wxyz"], ["fg", "hijklmnop", "qrstuv", "wxyz"])
    puts "ok 937 HEP_OK_TOKEN"
    check(938, ["YOU", "hi"], ["YOU", "hi"], ["YOU", "hi"])
    puts "ok 938 HEP_OK_TOKEN"
    check(939, ["abcdefg", "hijklmno12345p", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwVXxYyZz"], ["abcdefg", "hijklmno12345p", "wxyz"])
    puts "ok 939 HEP_OK_TOKEN"
    check(940, ["WWORLD", "YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"], ["WWORLD", "YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"], ["WWORLD", "YyouOU", "HLELLO", "WORLD", "ARE", "WORLLD", "YOU"])
    puts "ok 940 HEP_OK_TOKEN"
    check(941, ["ipsum", "abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv", "wxyz"], ["ipsum", "abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv", "wxyz"], ["ipsum", "abcdefg", "hijklmnop", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "qrstuv", "wxyz", "abyoucdefg", "qrstuv", "abcdefg", "qrstuv", "wxyz"])
    puts "ok 941 HEP_OK_TOKEN"
    check(942, ["AbCdEfG", "HijKlMnOp", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXyxYyZz", "HijKlMnOp"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg"], ["abcdefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstuv", "abcdefg"])
    puts "ok 942 HEP_OK_TOKEN"
    check(943, ["hello", "qrstuabcdefgv", "how", "you", "how"], ["hello", "qrstuabcdefgv", "how", "you", "how"], ["hello", "qrstuabcdefgv", "how", "you", "how"])
    puts "ok 943 HEP_OK_TOKEN"
    check(944, ["broquickwn", "BadminHELLOqrhstuvwxynana", "Banana"], ["broquickwn", "BadminHELLOqrhstuvwxynana", "Banana"], ["broquickwn", "BadminHELLOqrhstuvwxynana", "Banana"])
    puts "ok 944 HEP_OK_TOKEN"
    check(945, ["HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "abcdefg"], ["HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "abcdefg"], ["HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg", "abcdefg"])
    puts "ok 945 HEP_OK_TOKEN"
    check(946, ["apple", "OOyoUUUAREThe", "AREThe", "amet", "cherry", "amet"], ["apple", "OOyoUUUAREThe", "AREThe", "amet", "cherry", "amet"], ["apple", "OOyoUUUAREThe", "AREThe", "amet", "cherry", "amet"])
    puts "ok 946 HEP_OK_TOKEN"
    check(947, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT"])
    puts "ok 947 HEP_OK_TOKEN"
    check(948, ["AbCdEfG", "TydBz", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXyxYyZz", "HijKlMnOp"], ["hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstqrstuvwxworldyuv", "abcdefg"], ["hijklmnop", "qrstuv", "wxyz", "abcdefg", "qrstqrstuvwxworldyuv", "abcdefg"])
    puts "ok 948 HEP_OK_TOKEN"
    check(949, ["BaHOWqrstuabcdefgvnana", "Banana", "Banana"], ["BaHOWqrstuabcdefgvnana", "Banana", "Banana"], ["BaHOWqrstuabcdefgvnana", "Banana", "Banana"])
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, ["YyouOU", "WORLD", "HOW"], ["YyouOU", "WORLD", "HOW"], ["YyouOU", "WORLD", "HOW"])
    puts "ok 950 HEP_OK_TOKEN"
    check(951, ["AbCdEfG", "TydBz", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXyxYyZz", "HijKlMnOp"], ["AbCdEfG", "TydBz", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXyxYyZz", "HijKlMnOp"], ["AbCdEfG", "TydBz", "date", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXyxYyZz", "HijKlMnOp"])
    puts "ok 951 HEP_OK_TOKEN"
    check(952, ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU", "amet"], ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU", "amet"], ["HELLO", "WORLD", "HOW", "AR", "OU", "amet", "WORLD", "O", "OU", "amet"])
    puts "ok 952 HEP_OK_TOKEN"
    check(953, ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi", "HELLOqrhstuvwxy"], ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi", "HELLOqrhstuvwxy"], ["HELLOqrhstuvwxy", "wxyzYOYU", "brown", "hi", "hi", "HELLOqrhstuvwxy"])
    puts "ok 953 HEP_OK_TOKEN"
    check(954, ["AbCdEfG", "QrStUv", "WxyZ", "WxyZ"], ["AbCdEfG", "QrStUv", "WxyZ", "WxyZ"], ["AbCdEfG", "QrStUv", "WxyZ", "WxyZ"])
    puts "ok 954 HEP_OK_TOKEN"
    check(955, ["hello", "world", "are", "you"], [""], [""])
    puts "ok 955 HEP_OK_TOKEN"
    check(956, ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouO"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouO"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOhjumps123Cherry45elloU", "YyouOU", "YyouO"])
    puts "ok 956 HEP_OK_TOKEN"
    check(957, ["banana", "date", "apple", "ARHijKlMnOpE"], ["banana", "date", "apple", "ARHijKlMnOpE"], ["banana", "date", "apple", "ARHijKlMnOpE"])
    puts "ok 957 HEP_OK_TOKEN"
    check(958, ["abcdefg", "hijklmno12345p", "wxyz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwVXxYyZz", "QrStUvWxyZ"], ["abcdefg", "hijklmno12345p", "wxyz"])
    puts "ok 958 HEP_OK_TOKEN"
    check(959, ["abcdefg", "UuVvWwVXxYyZz", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "UuVvWwVXxYyZz", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "UuVvWwVXxYyZz", "wxyz", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 959 HEP_OK_TOKEN"
    check(960, ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD", "WORLD", "WORLD"], ["HELLO", "WORLD", "datHOWe", "ARE", "WORLD", "WORLD", "WORLD", "WORLD"])
    puts "ok 960 HEP_OK_TOKEN"
    check(961, ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE", "HOW"], ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE", "HOW"], ["YyouOU", "ARHijKlMnOpE", "HELLO", "WORLD", "HOW", "AAppleRE", "HOW"])
    puts "ok 961 HEP_OK_TOKEN"
    check(962, ["abcdefag", "qrstudatev", "wxyz", "qrstuv"], ["abcdefag", "qrstudatev", "wxyz", "qrstuv"], ["abcdefag", "qrstudatev", "wxyz", "qrstuv"])
    puts "ok 962 HEP_OK_TOKEN"
    check(963, ["the", "hi", "HOWqrstuabcdefgv", "admin", "hi"], ["the", "hi", "HOWqrstuabcdefgv", "admin", "hi"], ["the", "hi", "HOWqrstuabcdefgv", "admin", "hi"])
    puts "ok 963 HEP_OK_TOKEN"
    check(964, ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBb12345CherryfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBb12345CherryfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"], ["AbCdEfG", "HijKlMnOp", "QrStUvWxyZ", "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz", "AaBb12345CherryfGgHhIiJjKkLlMmNnOoPpQqRrSsT", "UuVvWwXxYyZz"])
    puts "ok 964 HEP_OK_TOKEN"
    check(965, ["A12345CherryEhi", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "A12345CherryEhi"], ["A12345CherryEhi", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "A12345CherryEhi"], ["A12345CherryEhi", "abcdefg", "hijklmnop", "qrhstuvwxy", "z", "qrstuvwxy", "A12345CherryEhi"])
    puts "ok 965 HEP_OK_TOKEN"
    check(966, ["Lorem", "ipsum", "dolor", "sit", "consectetur", "adipiscing", "dolor"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"], ["The", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog"])
    puts "ok 966 HEP_OK_TOKEN"
    check(967, ["12345", "56789qsrstuv", "56789"], ["12345", "56789qsrstuv", "56789"], ["12345", "56789qsrstuv", "56789"])
    puts "ok 967 HEP_OK_TOKEN"
    check(968, ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOU", "YyouO"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOU", "YyouO"], ["YoyouOU", "YyouOU", "HWWOW", "WORLD", "YyouOU", "YyouO"])
    puts "ok 968 HEP_OK_TOKEN"
    check(969, ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "HijKlqrstuabcdefgvMnOp", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "HijKlqrstuabcdefgvMnOp", "wxyz", "qrstuv"], ["QrStUvWxyZ", "hijklmno12345p", "hijklmnop", "HijKlqrstuabcdefgvMnOp", "wxyz", "qrstuv"])
    puts "ok 969 HEP_OK_TOKEN"
    check(970, ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin", "admin"], ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin", "admin"], ["AaBbCcDdEeFfGgHhIiJjKrSsT", "Banana", "admin", "brown", "admin", "admin", "admin"])
    puts "ok 970 HEP_OK_TOKEN"
    check(971, ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW", "HOW"], ["HELLO", "YOU", "HOWqrstuabcdfgv", "HOWW", "WORLD", "HOW", "OU", "OU", "HOW", "HOW"])
    puts "ok 971 HEP_OK_TOKEN"
    check(972, ["the", "hi", "amdmin", "HOWqrstuabcdefgv", "admin", ""], ["the", "hi", "amdmin", "HOWqrstuabcdefgv", "admin", ""], ["the", "hi", "amdmin", "HOWqrstuabcdefgv", "admin", ""])
    puts "ok 972 HEP_OK_TOKEN"
    check(973, ["afbcdefg", "qrstuv", "wxyz"], ["afbcdefg", "qrstuv", "wxyz"], ["afbcdefg", "qrstuv", "wxyz"])
    puts "ok 973 HEP_OK_TOKEN"
    check(974, ["hhello", "hello", "world", "how", "are", "you", "h"], ["hhello", "hello", "world", "how", "are", "you", "h"], ["hhello", "hello", "world", "how", "are", "you", "h"])
    puts "ok 974 HEP_OK_TOKEN"
    check(975, ["Banana", "HijKlMnOp", "hijklmno12345p", "HOWW", "Cherry", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "hijklmno12345p", "HOWW", "Cherry", "Banana", "HOWW", "Date"], ["Banana", "HijKlMnOp", "hijklmno12345p", "HOWW", "Cherry", "Banana", "HOWW", "Date"])
    puts "ok 975 HEP_OK_TOKEN"
    check(976, ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "OOyoUUUAametRETheYyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "OOyoUUUAametRETheYyouOU"], ["YyouOU", "HWOW", "WORLD", "HOW", "YOU", "YyouOU", "OOyoUUUAametRETheYyouOU"])
    puts "ok 976 HEP_OK_TOKEN"
    check(977, ["abcdefg", "abfcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "abfcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"], ["abcdefg", "abfcdefg", "hijklmnopwxyz", "qrstuv", "abcdefg", "qrstuabcdefgv", "abcdefg"])
    puts "ok 977 HEP_OK_TOKEN"
    check(978, ["the", "Datehi", "t", "HOWqrstuabcdefgv", "adnmin"], ["the", "Datehi", "t", "HOWqrstuabcdefgv", "adnmin"], ["the", "Datehi", "t", "HOWqrstuabcdefgv", "adnmin"])
    puts "ok 978 HEP_OK_TOKEN"
    check(979, ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"], ["AbCdEfG", "HijKlMnOp", "dateAaBbCcDdEeFfhGgHhIiJjKkLlbMmNnOoPpQqRrSsT", "chery", "QrStUv", "HijKlMnOp", "HijKlMnOp", "HijKlMnOp"])
    puts "ok 979 HEP_OK_TOKEN"
    check(980, ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD"], ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD"], ["HELLO", "WOD", "WORLD", "datHOWe", "ARE", "WORLD"])
    puts "ok 980 HEP_OK_TOKEN"
    check(981, ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU", "YOU"], ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU", "YOU"], ["YyouOU", "HLELLO", "HOW", "WORLD", "HOW", "ARE", "YOU", "YOU"])
    puts "ok 981 HEP_OK_TOKEN"
    check(982, ["OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"], ["OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"], ["OOyoUUUAREThe", "AREThe", "cherry", "12345Cherry"])
    puts "ok 982 HEP_OK_TOKEN"
    check(983, ["abdefg", "HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"], ["abdefg", "HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"], ["abdefg", "HWOW", "abcdefg", "hijklmnop", "wxyz", "abcdefg"])
    puts "ok 983 HEP_OK_TOKEN"
    check(984, ["hi", "quickadmin", "admin"], ["hi", "quickadmin", "admin"], ["hi", "quickadmin", "admin"])
    puts "ok 984 HEP_OK_TOKEN"
  end
end
