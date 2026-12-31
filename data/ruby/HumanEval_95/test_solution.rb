require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, hash, expected)
      got = check_dict_case(hash)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, { "p" => "pineapple", "b" => "banana" }, true)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, { "p" => "pineapple", "A" => "banana", "B" => "banana" }, false)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, { "p" => "pineapple", "5" => "banana", "a" => "apple" }, false)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, { "Name" => "John", "Age" => "36", "City" => "Houston" }, false)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, { "STATE" => "NC", "ZIP" => "12345" }, true)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, { "fruit" => "Orange", "taste" => "Sweet" }, true)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, {}, false)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "NEW YORK", "INCOME" => "$50,000" }, true)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$50,000" }, true)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new york", "Income" => "$50,000" }, false)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, { "1" => "apple", "2" => "banana", "3" => "cherry" }, false)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, { "orange" => "fruit" }, true)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, { "8" => "banana" }, false)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, { "yellow" => "color" }, true)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, { "2019" => "year" }, false)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, { "PI" => 3.14159 }, true)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000" }, false)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New York", "FIRST_NAME" => "cherry" }, false)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, { "2019" => "yeyar" }, false)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, { "1" => "apple", "2" => "banana", "3" => "cherry", "Income" => "chINCEOMEerry" }, false)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "NK", "INCOME" => "$50,000" }, true)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new york", "Income" => "$50,000" }, false)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "NEW YORK", "INCOME" => "$50,000", "COME" => "$50,0000" }, true)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, { "1" => "apple", "2" => "banana", "3" => "cherry", "Income" => "New York" }, false)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, { "yellow" => "color", "yell" => "clor" }, true)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 36 }, false)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000" }, false)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "INCOME" => "$50,000" }, true)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, { "2" => "banana", "3" => "cherry", "Income" => "New York", "$50,000" => "chrerry", "Inconme" => "bana" }, false)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$50,000", "ageage" => "Dooe" }, true)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "NK", "INCOME" => "$50,000", "1" => 35 }, false)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "LASTNAE" => "new yorAgeIncIomek" }, false)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, { "2" => "banana", "3" => "cherry", "Income" => "New York" }, false)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$50,000", "ageage" => "Dooe", "new yorok" => "8" }, true)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, { "firstName" => "John", "LASTNAME" => "DDOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LASTENAME" => "Anew yorAgek" }, false)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New YorNk", "income" => "$50,000" }, true)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New Yoincomerk", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000" }, true)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, { "firstName" => "John", "Age" => 35, "Income" => "$50,000", "Incomeyeyar" => "JoDooehn" }, false)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "8" => "$0,000" }, false)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, { "firstName" => "Johageage", "Age" => 35, "cItY" => "new york", "Income" => "$50,000" }, false)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 2.9360614575298136, "JohaJgeage" => 3.14159 }, false)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00" }, false)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, { "orange" => "fruuit", "or$50,00ange" => "fruui" }, true)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, { "first_name" => "oJohn", "Last_Name" => "Doe", "city" => "New York" }, false)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000" }, false)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, { "firstName" => "John", "Age" => "bana", "cItY" => "new yorAgek", "Income" => "$50,000", "LASTNAE" => "new yorAgeIncIomek" }, false)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, { "first_name" => "John", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, { "PI" => 1.7300435058060522 }, true)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "chge" => "New YorkLAST_NAME", "New York" => "new york" }, false)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, { "firstName" => "John", "LASTNAME" => "DDOE", "Age" => "D", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, { "firstName" => "John", "LASTNAME" => "DOlast_nameE", "Age" => 35, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 36 }, false)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New York" }, false)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, { "2019" => "firstName", "YorNk" => "firstNam$50,0000e", "NEW YORK" => "fDOlast_nameEirstName" }, false)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, { "orange" => "JoDooehn", "Dooe" => "JoDooehhn" }, false)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000", "YORK" => "$50,00000" }, true)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgekcolor", "Income" => "$50,000" }, false)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "oNew YorNk", "income" => "$50,000", "Newage" => "2,000" }, false)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "income" => "$50,000", "ageage" => "Dooe", "new yorok" => "8" }, true)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "YORK" }, false)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, { "yellow" => "orange" }, true)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000", "John" => "year" }, false)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, { "orange" => "JoDooehn", "Dooe" => "JoDooehhn", "LAST_NAME" => "NK" }, false)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897 }, false)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, { "yellow" => "oDDOErange" }, true)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE" }, false)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "orange" => "INCOMEJohn" }, false)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "" => 35, "fruuit" => 34 }, false)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, { "orange" => "ruuit", "or$50,00ange" => "fruui" }, true)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgekcolor", "Income" => "$50,000", "firstN" => "JohaJgeage", "cItAGEY" => "JJoDooehhnohaJgeage" }, false)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00" }, false)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 2.9360614575298136, "JohaJgeage" => 3.14159, "PPI" => 2.9360614575298136 }, false)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "IP", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit" }, false)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, { "first_name" => "John", "last_name" => "Doe", "age" => 36, "city" => "New YorNk", "income" => "bana" }, true)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124 }, false)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, { "first_name" => "JIncomeyeyarohn", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, { "FIRST_NAME" => "John", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000", "John" => "year" }, false)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "INCOME" => "$50,000", "Age" => 35 }, false)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, { "PI" => 1.7300435058060522, "new yorrk" => 2.2762868739904514 }, false)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, { "first_name" => "John", "Age" => 35, "FIRST_NAME" => "Jane" }, false)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, { "first_name" => "John", "last_name" => "Doe", "age" => 36, "income" => "bana" }, true)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, { "Age" => 35 }, false)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "_FIRST_NAME" => "JNew YorNke", "new yorAgeIncIomekIncome" => "1" }, false)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "I" => 2.7107068449059466 }, false)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, { "firstName" => "Joohn", "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, { "orange" => "fruurit", "or$50,00ange" => "fruui" }, true)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, { "firstName" => "John", "LASTNAME" => "DDOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LASTENAME" => "Anew yorAgek", "IncYorkLASTcity_NAMEPIIome" => "Anenew yorAgeIncIomekw yorAgek", "ageage" => "cItYnew yorAgek" }, false)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, { "orange" => "fruurit", "or$50,00ange" => "fruui", "orYoincomerk$50,00ange" => "fruuritt" }, false)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, { "first_name" => "John", "Last_Name" => "Doe", "city" => "NNew YorkLASTcity_NAMEPIew York", "tfirst_name" => "JohJIncomeyeyarohnn" }, false)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, { "PI" => 1.9949170779000351 }, true)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRfirstNam$50,0000eST_NAME" }, false)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, { "firstName" => "John", "LASTNAME" => "1DOE", "Age" => "D", "Income" => "YorkLASTcity_NAMEPI" }, false)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, { "first_name" => "John", "Last_Name" => "DYorNkoe", "city" => "New York", "FIRST_NAME" => "cherry" }, false)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI" => 0.8622214662877261 }, false)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, { "firstName" => "Joohn", "LASTNAME" => "DOE", "cItY" => "2", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, { "firstName" => "John", "LASTNAME" => "clor", "Age" => "D", "Income" => "YORK" }, false)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, { "2" => "banana", "3" => "cherry", "Income" => "NewYork" }, false)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00" }, false)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124, "NNew YorkLASTcity_NAMEPIew York" => 2.2786871475765835 }, false)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, { "first_name" => "John", "last_name" => "Doe", "income" => "$50,000", "ageage" => "Dooe", "new yorok" => "8" }, true)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, { "2" => "banana", "3" => "cherry", "Income" => "New Yk", "$50,000" => "chrerry", "Inconme" => "bana" }, false)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "$0,000" }, false)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "I" => 2.9360614575298136, "8PI" => 2.2268929884240265, "JohJIncomeyeyarohnn" => 1.9949170779000351 }, false)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, { "firstName" => "Jooohn", "LASTNAME" => "DOE", "cItY" => "2", "IncIome" => "FIRST_NAME", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, { "first_name" => "John", "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit" }, false)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "$0,000", "firslast_nametName" => "cherry" }, false)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, { "1" => "apple", "2" => "banana", "3" => "cherry", "Income" => "chINCEOMEerry", "CITY3" => "cherr" }, false)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, { "orange" => "oDDOErange", "or$50,00ange" => "fruui" }, true)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, { "2" => "banana", "3" => "cherry", "$50,000" => "chrerry", "Inconme" => "bana" }, false)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, { "1" => "apple", "2" => "orange", "3" => "cherry", "Income" => "chINCEOMEerry" }, false)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, { "1" => "apple", "2" => "orange", "3" => "cherry", "Income" => "chINCEOMEOerry" }, false)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, { "Dooe" => "fruuritt", "LAST_NAAME" => "JNew YorNkeJoDooehn" }, false)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, { "PI" => 1.7300435058060522, "cItIY" => 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI" => 0.8622214662877261 }, false)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, { "first_name" => "John", "Age" => 35, "FIRST_NAME" => "Jane", "AAge" => "Jcherrohn" }, false)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "Newor$50,00ange York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incoome" => "oJohn" }, false)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke" => "CITY3" }, false)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "Newor$50,00ange York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incoome" => "oJohn", "" => "oJoh" }, false)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, { "first_name" => "John", "Last_Name" => "DYorNkoe", "FIRST_NAME" => "cherry" }, false)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.1459305021091426, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124 }, false)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, { "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE" }, false)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, { "first_name" => "John", "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit", "fDOlast_nameEirstName" => "NNewYork" }, false)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "COME" => "$50,0000", "YORK" => "Anenew", "Jcherrohn" => "chINCEOMEerryAnenew" }, false)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, { "firstName" => "John", "LASTNAME" => "DDOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, { "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit", "fDOlast_nameEirstName" => "NNewYork" }, false)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LAST_NAME" => "$$50,000" }, false)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New YorNk", "income" => "$50,000", "New Yk" => "$5fruuritt0,000" }, false)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "nenew yorAgeIncIomekw yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, { "FIRST_NAME" => "John", "AGE" => 35, "INCOME" => "$50,000" }, true)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorrk", "CITY" => "DOfDOlast_nameEirstNameE", "CITTY" => 35 }, false)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, { "first_name" => "John", "last_name" => "yorAgeIncIomek", "age" => 35, "city" => "New York", "income" => "$50,000", "New Yk" => 34 }, false)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, { "PI" => 1.7300435058060522, "new yorrk" => 2.2762868739904514, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897 }, false)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "firsnew yorAgektName" => "new yogrAgek", "ccItAGEYItY" => "new yogrAgekk" }, false)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, { "LAST_NAME" => "DOE", "AGE" => 36, "INCOME" => "$50,000", "Age" => 35 }, false)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incoome" => "kNew York" }, false)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek" }, false)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, { "2019" => "", "20new yorrk19" => "Newor$50,00ange" }, false)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, { "2" => "banana", "3" => "cherry", "Income" => "chINCEOMEerry" }, false)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$50,000", "ageage" => "Inconme" }, true)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, { "first_name" => "John", "Last_Name" => "DYorNkoe", "city" => "New York", "FIRST_NAME" => "cherry", "Last_Namme" => "yeyar" }, false)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 2.9360614575298136, "JohaJgeage" => 3.14159, "IIPI" => 1.690316164828218 }, false)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, { "firstName" => "Joohn", "LASTNAME" => "DOE", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, { "firstName" => "John", "Age" => 36, "Income" => "$50,000", "8" => "$0,000" }, false)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Newor$50,00ange" => "NNewYork" }, false)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$0,000", "FIRST_NAME" => "Jane", "1" => 37, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek" }, false)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, { "yellow" => "oraNewnge" }, true)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$0,000", "FIRST_NAME" => "Jane", "1" => 37, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "IncIncYorkLASJanelowome" => "New" }, false)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new york" }, false)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "NewNEWor$50,00ange York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incoome" => "oJohn", "Agee" => "$50,0oNew YorNk00" }, false)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, { "firstName" => "hJohn", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "8" => "$0,000" }, false)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "INCOME" => "$50,000", "IfDOlast_nameEirstNameNCOME" => 35 }, false)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, { "LAST_NAME" => "oJoh", "AGE" => 35, "CITY" => "NK", "INCOME" => "$50,000", "1" => 35 }, false)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, { "or$50,00ange" => "fruui" }, true)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000" }, true)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "FIRST_NAME", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "Anenew" => "INCOMEJJohn" }, false)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "firsnew yorAgektName" => "new yorAgeIncIomekIncome" }, false)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, { "PI" => 1.7300435058060522, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897 }, false)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "INCOME" => "$50,000", "new yorAgek" => "DOYorkLAST_NAMEPI" }, false)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, { "yelelow" => "CyellOME", "yelew" => "New YorkLAST_NAMEPI" }, true)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "IncIome" => "FIRfirstNam$50,0000eST_NAME", "InceIome" => "Last_Namme" }, false)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, { "Dooe" => "fruuritt", "LAST_NAAME" => "JNew YorNkeJoDooehn", "Age" => "ffruuritt" }, false)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "_FIRST_NAME" => "JNew YorNke", "new yorAgeIncIomekIncome" => "1" }, false)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, { "PI" => 1.7300435058060522, "new yorrk" => 2.2762868739904514, "new yrk" => 1.6108425454874835 }, false)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "DDOEIncome" => "$50,00" }, false)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, { "yelelow" => "CyellOME", "yelew" => "NewT_NAMEPI" }, true)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "firsnew yorAgektName" => "new yorAgeIncIomekIncome", "citty" => "Jon" }, false)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, { "first_name" => "John", "Age" => 35, "city" => "NewY York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incom2019e" => "Joh2,000n" }, false)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, { "3" => "cherry", "$50,000" => "chrerry" }, false)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "YorNk00", "CITY" => "Doe", "yogrAgekk" => "Do$$50,000e" }, false)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 36 }, false)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124, "New YorkLAST_NPAMEPI" => 1.3462361524091344 }, false)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn", "first_namme" => "$50,0last_name00" }, false)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, { "PI" => 1.7300435058060522, "cItIY" => 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI" => 0.17904925194593924 }, false)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, { "FIRST_NAME" => "2019n", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000" }, true)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, { "last_name" => "Doe", "income" => "$50,000" }, true)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "firsnew yorAgektName" => "new yogrAgek", "ccItAGEYItY" => "new yogrAgekk" }, false)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, { "last_name" => "Doe", "age" => 35, "city" => "New York", "ageage" => "Inconme" }, true)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, { "Age" => 35, "cItY" => "new york", "Income" => "$50,000" }, false)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yrk" }, false)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$500,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, { "LAST_NAME" => "oJoh", "AGE" => 35, "CITY" => "NK", "1" => 35, "AE" => "new" }, false)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, { "first_name" => "John", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME", "year" => "first_name" }, false)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "Do" => "EDOE" }, false)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, { "firstName" => "Joohn", "LASTNAME" => "DOE", "cItY" => "2", "IncIome" => "FIRST_NAME", "Jon" => "Joohnn" }, false)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, { "firstName" => "Joohn", "LASTNAME" => "DOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LANewY YorkSTNAME" => "OE" }, false)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, { "firstName" => "John", "LASTNAME" => "DDOE", "Income" => "$50,0000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "firsnew", "firstsName" => "YoincomerkD" }, false)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE", "NEW" => "1" }, false)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "LASTNAE" => "new yorAgeIncIomek" }, false)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgekcolor", "yorok" => "Jooohn" }, false)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$500,000", "IncIome" => "FIRST_NAME", "Incomeyeyar" => "AAge" }, false)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, { "firstName" => "John", "Age" => "bana", "cItY" => "new yorAgek", "Income" => "$00", "LASTNAE" => "new yorAgeIncIomek", "Inc" => "JNew" }, false)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => 36 }, false)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, { "FIRST_NAME" => "John", "COME" => "$50,0000", "John" => "year", "yorrk19" => "yellow", "income" => "yelelow" }, false)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "I" => 2.7107068449059466, "CyellOME" => 1.6243371737850312 }, false)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, { "Dooe" => "JoDooehhn" }, false)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, { "firstName" => "John", "LASTNAME" => "DDOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LASTENAME" => "Anew yorAgek", "cItcY" => "DD" }, false)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "nenew yorAgeIncIomekw yorAgek", "Income" => "$50,000NNewYork", "IncIome" => "FIRST_NAME", "eAge" => "Yoincomerk" }, false)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, { "first_name" => "oJohn", "Last_Name" => "DLAST_NAJohnMEe", "city" => "New York" }, false)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, { "LAST_NAME" => "oJoh", "AGE" => 35, "CITY" => "NK", "1" => 34, "AE" => "new" }, false)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50eAge,000", "IncIome" => "Anenew yorAgeIncIomekw yorAgek", "Do" => "EDOE" }, false)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, { "PI" => 1.8117899160754405 }, true)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, { "2019" => "firstName", "YorNk" => "firstNe", "NEW YORK" => "fDOlast_nameEirstName" }, false)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "I" => 2.7107068449059466, "CyellOME" => 1.6243371737850312 }, false)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, { "PI" => 2.7107068449059466 }, true)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, { "first_name" => "John", "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit", "citiy" => "8PI" }, false)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000", "YORK" => "$50,00000", "FIRFIRSTNAMEAME" => "$ryorLast_Namerk50,00000" }, true)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, { "LASTNAME" => "DOcitiyE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000" }, false)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, { "first_name" => "John", "Age" => 35, "city" => "New York", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, { "firstName" => "John", "LASTNAME" => "DODE", "Age" => "D", "cItY" => "new york" }, false)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "CITY" => "Doe", "yogrAgekk" => "Do$$50,000e", "Last_eName" => "JanLast_Namee", "cItIY" => "JafirstsNamee" }, false)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, { "PI" => 2.2762868739904514 }, true)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 1.6108425454874835, "JohaJgeage" => 3.14159, "PPI" => 2.9360614575298136 }, false)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, { "firstName" => "John", "Age" => "D", "Income" => "KYORK" }, false)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlasNew Yoincomerkt_nameEirstNameE" }, false)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, { "first_name" => "IncIomNNew", "Last_Name" => "DYorNkoe", "city" => "New York", "FIRST_NAME" => "OE" }, false)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, { "firstName" => "hJoohhn", "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "IncIomme" => "DOfDOlasNew Yoincomerkt_nameEirstNameE" }, false)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, { "firstName" => "JoDo$$50,000ehageage", "Age" => 35, "cItY" => "new york", "Income" => "$50,000" }, false)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New York", "Income" => "$hJoohhn50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, { "3" => "cherrfirstNy", "$50,000" => "chrerry" }, false)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, { "firstName" => "Johhn", "LASTNAME" => "DOE", "Age" => "D" }, false)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke" => "CITY3", "fruuit" => "2,000", "hJoohhn" => "Johhn" }, false)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, { "firstName" => "hJon", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "8" => "$0,000", "IP" => 36 }, false)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, { "firstName" => "John", "Age" => "IPI", "cItY" => "$50,,000", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "firsnew yorAgektName" => "new yogrAgek", "ccItAGEYItY" => "new yogrAgekk" }, false)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, { "firstName" => "Johhn", "Age" => "D" }, false)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, { "2" => "banana", "3" => "first_name", "2$0,000" => "chery" }, false)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, { "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "$0,000", "firslast_nametName" => "cherry" }, false)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, { "firstName" => "John", "LASTNAME" => "DOlast_nameE", "Age" => 35, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 37 }, false)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, { "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "Joohn" => "DcItYnewOE" }, false)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, { "LASTNAME" => "JNew YorNkeJoDooehn", "Age" => "IPI", "cItY" => "2", "Income" => "$500,000", "IncIome" => "FIRST_NAME", "Incomeyeyar" => "AAge" }, false)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, { "LASTNAME" => "DOE", "Age" => "I", "cItY" => "2", "InceIome" => "Last_Namme" }, false)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, { "first_name" => "oJohn", "Last_Name" => "DLAST_NAJohnMEe" }, false)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, { "first_name" => "IncIomNNew", "city" => "New York", "FIRST_NAME" => "OE" }, false)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, { "firstName" => "John", "Age" => "D", "Income" => "firsnew" }, false)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, { "firstName" => "John", "LASTNAME" => "DOlast_nameOE", "Age" => 35, "cItY" => "new yochrrerryrok", "Income" => "$50,000", "cItIY" => 37 }, false)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, { "PI" => 2.2762868739904514, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897 }, false)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, { "firstName" => "Johon", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek" }, false)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, { "LASTNAME" => "DOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "cItAgee" => "DOEnew yorAgeIncIomekIncome" }, false)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, { "firstName" => "John", "LASTNAME" => "DODE", "cItY" => "new york" }, false)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "FIRST_NAME" => "Jane", "CITY" => "Doe", "yogrAgekk" => "Do$$50,000e", "Last_eName" => "JanLast_Namee", "cItIY" => "JafirstsNamee" }, false)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, { "firstName" => "John", "LASTNAME" => "1DOE", "Age" => "D", "Income" => "YorkLASTcity_NAMEPI", "AoraNewngege" => "JNew YorkLAST_NAMEPIohn" }, false)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "FIRSTNAME", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, { "LASTNAME" => "DOE", "Age" => "DIncIome", "cItY" => "FIRSTNAME", "Income" => "$5DcItYnewOE0", "IencIome" => "FINew YorkLAST_NALast_NammeMEPIRSTNAME" }, false)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, { "firstName" => "John", "LASTNAME" => "DOE", "Income" => "$50,000", "8" => "$0,000", "$50,,000" => "0$50,000" }, false)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "LASTNAE" => "new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek", "IncomNew YorkLAST_NAMEe" => "new yorA$0,000geIncIomrek" }, false)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "FIRST_NAME", "Anew yorAgek" => "FIRSTNNAME" }, false)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, { "Age" => 35, "FIRST_NAME" => "Jane" }, false)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, { "firstName" => "Johnew yorAgekhn", "Age" => "D" }, false)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, { "firstName" => "John", "LASTNAME" => "D", "Age" => "D", "Income" => "YORK" }, false)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, { "first_name" => "John", "Last_Name" => "DYorNkoe", "FIRST_NAME" => "cherry", "Income" => "cyherry" }, false)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "IncIome" => "FIRfirstNam$50,0000eST_NAME" }, false)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "nenew yorAgeIncIomekw 2$0,000yorAgek", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => 36, "cItAGEY" => 36 }, false)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, { "FIRST_NAME" => "John", "AGE" => 35, "CITY" => "NEW YORK", "YORK" => "$50,00000" }, true)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, { "LASTNAME" => "DOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, { "first_name" => "John", "last_name" => "Doe", "age" => 36, "city" => "New YorNk", "income" => "bana", "year" => 37 }, true)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, { "33.803989620075356" => "D", "20.960571956786623" => "I", "-98.15414377148647" => "DOYorkLAST_NAMEPI", "0.8622214662877261" => "Zxdvjbw", "-48.45477875780888" => "yorAgeIncIomek", "2.6189164796316335" => "CqvytR", "2.1459305021091426" => "JafirstsNamee", "-21.558299894752437" => "DOE", "28.79129205112295" => "BEIHSKizc", "1.690316164828218" => "FXwMCxaHo" }, false)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, { "first_name" => "John", "Last_Name" => "color", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "" => 35, "fruuit" => 34 }, false)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "1chery" => "$50,1DOE000" }, false)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, { "LASTNAME" => "DOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "new yorok" => "2019n" }, false)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, { "firstName" => "hJon", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "8" => 36, "IP" => 36 }, false)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, { "PI" => 2.9360614575298136, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk" => 1.7300435058060522 }, false)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "FIRST_NAME" => 36, "cItAGEY" => 36, "ageage" => 36 }, false)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, { "orange" => "JoDooehn", "LAST_NAME" => "NK" }, false)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, { "first_name" => "Jonew yorAgekcolorhn", "Last_Name" => "Doe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "Incoome" => "kNew York" }, false)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, { "LAST_NAME" => "oJoh", "CITY" => "NK", "1" => 35 }, false)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "FIRST_NAME", "IncI$50,0000ome" => "222" }, false)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, { "firstName" => "Jooohn", "LASTNAME" => "DOE", "cItY" => "city", "IncIome" => "FIRST_NAME", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "IncIome" => "FIRfirstNam$500,0000eST_NAME" }, false)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, { "first_name" => "John", "last_name" => "Doe", "age" => 36, "city" => "New YorNk", "income" => "bana", "year" => 38 }, true)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, { "first_name" => "John", "Last_Name" => "Doe" }, false)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, { "first_name" => "John", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,,000" }, false)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$50,000", "ageage" => "Dooe", "new yorok" => "8", "Last_Name" => "chge" }, false)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, { "firstName" => "John", "LASTNAME" => "DOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "I" => "yorAgeIncIomekw" }, false)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, { "LAST_NAME" => "DOE", "INCOME" => "$50,000", "Age" => 37 }, false)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, { "city" => "N8ew York", "FIRST_NAME" => "OE" }, false)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, { "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$5Yoincomerkt_nameEirstNameEcIomek0,000", "ageage" => "Inconme" }, true)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "NewYork", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, { "first_name" => "John", "Last_Name" => "color", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "" => 34, "fruuit" => 34 }, false)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "nJane", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, { "firstName" => "John", "LASTNAME" => "DDOE", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "cItAGEY", "LASTENAME" => "Anew yorAgek" }, false)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, { "1" => "apple", "2" => "banana", "3" => "cherry", "Income" => "hJohn", "22" => "Johhn" }, false)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, { "first_name" => "John", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,,000", "FIRST_NAME" => "Jane", "Anenew" => "oJohn" }, false)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, { "firstName" => "JohaInconmege", "Age" => 35, "cItY" => "new york", "Incom" => "Yoincomerkt_nameEirstNameEcIomek" }, false)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, { "firstName" => "John", "Age" => "D", "Income" => "YORK", "Aege" => "nenew yorAgeIncIomekw yorAgek" }, false)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, { "PI" => 2.9360614575298136, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk" => 1.7300435058060522, "IPI" => 1.9949170779000351 }, false)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Dooe" => "firstNam$50,0000e" }, false)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, { "3" => "cherry", "Income" => "New York", "33" => "8PI" }, false)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, { "firstName" => "Jhohn", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgekcolor", "firstN" => "JohaJgeage", "cItAGEY" => "JJoDooehhnohaJgeage" }, false)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, { "firstName" => "John", "LASTNAME" => "clor", "Age" => "D", "Income" => "YORK", "year" => "Johnew yorAgekhn" }, false)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE" }, false)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "income" => "$50,000", "new yorok" => "8", "DOcitiyE" => 35 }, false)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, { "Age" => 35, "FIRST_NAME" => "yorAgeIncIomekw", "yorok" => "yyorAgeIncIomekw" }, false)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "chery", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "chge" => "New YorkLAST_NAME", "New York" => "new york", "Incomge" => "citty", "Last_eName" => "AGE" }, false)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$0,000", "FIRST_NAME" => "Jane", "1" => 37, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "IncIncYorkLASJanelowome" => "New", "first_rname" => "Nehw YoJohageagek", "FIRS222T_NAME" => "INCOMEJNohn" }, false)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, { "city" => "N8ew York", "FIRST_NAME" => "OE", "citty" => "ONKE" }, false)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => 36, "cItAGEY" => 36, "firrstName" => "chINCEOMEerryAnenew" }, false)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, { "3" => "cherrfirstNy", "$50,000" => "chrerry", "$50,00NewNEWor$50,00ange0" => "age" }, false)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, { "PI" => 2.9360614575298136, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897, "new ryorLast$50,000NNewYork_Namerk" => 1.7300435058060522, "IPI" => 1.9949170779000351, "firstNe" => 3.14159 }, false)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Incyelllowome" => "$5YorNke0,000" }, false)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, { "2" => "banana", "3" => "cherry", "Income" => "chINCEOMEerry", "or$50,00ange" => "bananAGEa" }, false)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn", "FIRSMT_NAME" => "Jan2,000e" }, false)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, { "Dooe" => "fruuritt", "Age" => "ffruuritt", "Anew yorrk" => "1" }, false)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, { "orange" => "Jon", "or$50,00ange" => "fruui" }, true)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, { "first_name" => "John", "Age" => 35, "city" => "YORKNewY York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incom2019e" => "Joh2,000n" }, false)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, { "1" => "apple", "2" => "banana", "3" => "Johhn" }, false)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, { "first_name" => "John", "Age" => 35, "city" => "new chINCEOMEOerryyorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, { "FIRST_NAME" => "Jane", "AAge" => "Jcherrohn" }, false)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, { "first_name" => "John", "Last_Name" => "Dooe", "city" => "NK", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00" }, false)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "INCOME", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE", "NEW" => "1" }, false)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, { "first_name" => "John", "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit", "citiy" => "8PI", "FIRSTNAME" => 38 }, false)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, { "Age" => 35, "Income" => "$50,000" }, false)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 2.9360614575298136, "PPI" => 2.9360614575298136 }, false)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "COME" => "$50,0000", "YORK" => "Anenew", "Jcherrohn" => "chINCEOMEerryAnenew", "chrerry" => "Anennew" }, false)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, { "1" => "apple", "2" => "banana", "3" => "Johhn", "Jonew yorAgekcolorhn" => "JohaInconmege" }, false)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, { "firstName" => "Jhohn", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "YorNk", "cItAGEY" => "JJoDooehhZxdvjbwnohaJgeage" }, false)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yyork", "fcityirstName" => "nAgeeew york" }, false)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "FIRST_NAME" => 36, "LASTE" => "cItY" }, false)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, { "LASTNAME" => "DOE", "cItY" => "2", "IncIome" => "FIRST_NAME", "LASTNAMTE" => "Jonohn", "N8ew York" => "Jocyherrynohn" }, false)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, { "first_name" => "IncIomNNew", "Last_Name" => "DYorNkoe", "FIRST_NAME" => "OE" }, false)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, { "LASTNAME" => "DOE", "Age" => "D", "cItY" => "nenew yorAgeIncIomekw yorAgek", "IncIome" => "FIRST_NAME", "eAge" => "$50,000NNewYorkYoincomerk", "AJan2,000ege" => "DD" }, false)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, { "first_name" => "John", "Age" => 35, "Income" => "$50,,000" }, false)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, { "LASTNAME" => "DOE", "Age" => "D22", "cItY" => "nenew yorAgeIncIomekw yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, { "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "IncIom" => "FINew YorkLAST_NALast_NammeMEPIRSTNAME" }, false)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, { "LASTNAME" => "DOE", "Age" => "I2", "cItY" => "2", "InceIome" => "Last_Namme" }, false)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "LASTN" => "DD" }, false)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, { "2" => "banana", "2$0,000" => "chery" }, false)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, { "Age" => 35, "city" => "New York", "FIRST_NAME" => "nJane", "1" => 36, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIomNNew YorkLASTcity_NAMEPIew Yorke" => "yorAgek" }, false)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, { "LASTNAME" => "DOE", "Age" => "D" }, false)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "Do" => "EDOE", "cItYJocyherrynohn" => "Joohn" }, false)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "ONKE", "Income" => "$50,000" }, false)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME", "cIttY" => "JooohyorAgeIncIomekn" }, false)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2" }, false)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, { "first_name" => "John", "Age" => 36, "city" => "new chINCEOMEOerryyorAgek", "FIRST_NAME" => "Jane" }, false)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, { "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME", "cIttY" => "JooohyorAgeIncIomekn" }, false)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, { "first_name" => "John", "last_name" => "Doe", "age" => 37, "city" => "New YorNk", "income" => "bana" }, true)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "Ag" => "new y" }, false)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "Last_e" => "Yoincomerk" }, false)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, { "Last_Name" => "DYorNkoe", "FIRST_NAME" => "cherry", "Income" => "cyherry" }, false)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124, "New YorkLAST_NPAMEPI" => 1.3462361524091344, "$$50,000" => 2.79480680351591 }, false)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, { "city" => "New York", "FIRST_NAME" => "nJane", "1" => 38, "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, { "LAST_NAME" => "oJoh", "CITY" => "Anew yorrk", "1" => 35 }, false)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new yorrk", "CITY" => "DOfDOlast_nameEirstNameE" }, false)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, { "LASTNAME" => "DOE", "IncIome" => "FIRST_NAMIE", "new yorok" => "2019n" }, false)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, { "LASTNAME" => "DOE", "Age" => "IPI", "IncIome" => "Anenew yorAgeIncIomekw yorAgek", "Do" => "EDOE" }, false)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, { "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "IncomJohhne" => "DEOE" }, false)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 36, "2" => "Yk", "cItIYY" => 35 }, false)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, { "FIRST_NAME" => "2019n", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "COME" => "$50,0000", "LASTNAECOME" => 37 }, true)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorok", "Income" => "$50,000", "cItIY" => 36, "2" => "Yk", "cItIYY" => 35, "cItIYYnew ryorrk" => "Yk2,000" }, false)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, { "LASTNAME" => "DOE", "Age" => "D22", "cItY" => "nenew yorAgeIncIomekw yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "CyellOMEcItY" => "chge", "cIctY" => "DOE33" }, false)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New Yrork", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, { "last_name" => "Doe", "age" => 35, "city" => "AoraNewngegeNew York", "income" => "$5Yoincomerkt_nameEirstNameEcIomek0,000", "ageage" => "Inconme", "LASTENAMEage" => "$5Yoincomerkt_nameEirsttNameEcIomek0,000" }, false)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "1chery" => "$50,1DOE000", "DOEnew yorAgeIncIomekIncome" => "ONKE" }, false)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, { "2" => "banana", "3" => "cherry", "Income" => "chINCEOMEerry", "Incomge" => "new yorAgeIncIomek" }, false)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$50,000", "1" => 36, "Incyellowome" => "INCOMEJohn", "cityyorA$0,000geIncIomrek" => "JJohn" }, false)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, { "Age" => "IPI", "IncIome" => "FIRfirstNam$500,0000eST_NAME" }, false)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, { "firstName" => "JohnoNew YorNk", "LASTNAME" => "DDOE", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "DIncome" => "YorkLASTcity_NAMEPIew" }, false)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, { "LASTNAME" => "DOE", "IncIome" => "FIRST_NAME", "cItAgee" => "DOEnew yorAgeIncIomekIncome" }, false)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, { "firstName" => "John", "LASTNAME" => "DOlast_nameOE", "Age" => 35, "cItY" => "new yochrrerryrok", "cItIY" => 37 }, false)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, { "first_name" => "John", "Age" => 36, "Income" => "$50,,000" }, false)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, { "PI" => 3.14159, "Johageage" => 2.9360614575298136, "JohaJgeage" => 3.14159 }, false)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, { "firstName" => "Johhn" }, false)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "DDOEIncome" => "$50,00" }, false)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, { "first_name" => "John", "Age" => 35, "city" => "new chINCEOMEOerryyorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "Jonew" => "new chINCEOMEOeoDDOErangerryyorAgek" }, false)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jacityne", "Incyellowome" => "INCOMEJohn" }, false)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, { "firstName" => "Johnbana", "Age" => "D", "Income" => "KYORK" }, false)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "DDOEIncome" => "$50,00", "citcy" => "$50,00New YorkLAST_NALast_NammeMEPI0" }, false)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, { "first_name" => "Yk2,000", "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "0$50,00", "Last_Namme" => "fruit", "citiy" => "8PI" }, false)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 1.2679847915686973, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124 }, false)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, { "Last_Name" => "Doe", "Age" => 36, "city" => "New York", "Income" => "$50,000", "Incoome" => "kNew York", "AAge" => "cIttY" }, false)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, { "orange" => "JoDooehn", "okNewrange" => "INCOMEJJohn", "orangae" => "YorkLAST_NALast_NammeMEPI0JoDooehn" }, false)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,$00", "Last_Namme" => "fruit" }, false)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "2", "yogrAgek" => "YorkSTNAME" }, false)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, { "first_name" => "IncIomNNew", "Last_Name" => "DYorNkoe", "city" => "NewCyellOME York", "FIRST_NAME" => "ODOlast_nameOEE" }, false)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, { "first_name" => "John", "Last_Name" => "Doe", "city" => "New York", "FIRST_NAME" => "cherry", "ryorrk" => "Jnohn" }, false)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, { "LASTNAME" => "DOE", "Age" => "yorAgeIncIomekw", "Income" => "$500,000", "IncIome" => "FIRST_NAME", "Incomeyeyar" => "AAge" }, false)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, { "last_name" => "Doe", "age" => 35, "city" => "New York", "income" => "$5Yoincomerkt_namAneneweEirstNameEcIomek0,000", "ageage" => "Inconme" }, true)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "Last_e" => "Yoincomerk" }, false)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, { "first_name" => "John", "Last_Name" => "Doe", "city" => "new yorAgek", "Income" => "$5Yoincomerkt_nameEirstNameEcIomek0,000", "FIRST_NAME" => "Jane", "Dooe" => "firstNam$50,0000e" }, false)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, { "$50,000" => "chrerry", "Inconme" => "bana" }, false)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "new yorAgek", "Income" => "$50,000", "FIRST_NAME" => "Jane", "DDOEIncome" => "$50,00", "citty" => 38 }, false)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, { "2" => "banana", "3" => "cherry" }, false)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "IencIome", "Income" => "$50,00FIRSTNNAME0", "CITY" => "DOfDOlast_nameEirstNambananAGEaeE" }, false)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, { "first_name" => "John", "Last_Name" => "Doe", "new yorrk" => "8" }, false)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, { "2" => "banana", "2$0,000" => "chery", "orYoincomerk$50,00ange" => "yochrrerryrok" }, false)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, { "PI" => 2.9360614575298136, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => -21.558299894752437, "new ryorLast$50,000NNewYork_Namerk" => 1.7300435058060522, "IPI" => 1.9949170779000351 }, false)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new yorAgek", "Income" => "$50,000" }, false)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, { "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => 36, "cItAGEY" => 36, "firrstName" => "w" }, false)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, { "first_name" => "John", "Last_Name" => "Doe", "city" => "NNew YorkLASTcity_NAMEPIew York", "tfirst_name" => "2JohJIncomeyeyarohnn", "Last_Naeme" => "DoYorke" }, false)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, { "firstName" => "yorAgekcolorhnJohhn" }, false)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "Last_eName" => "JanLast_Namee", "cItIY" => "JafirstsNamee" }, false)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, { "firstName" => "hJon", "LASTNAME" => "DOE", "Age" => 35, "8" => 36, "IP" => 36 }, false)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, { "firstName" => "Jooohn", "LASTNAME" => "YorNke", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME" }, false)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "I" => 2.496132463875833, "CyellOME" => 1.6243371737850312 }, false)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, { "1" => "aple", "2" => "banana", "Income" => "chINCEOMEerry", "CITY3" => "cherr" }, false)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, { "orange" => "fruurit", "or$50,00ange" => "fruui", "orYoincomerk$50,00ange" => "fruYoincomerkuritt" }, false)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, { "firstName" => "John", "LASTNAME" => "DDOE", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "cItAGEY" }, false)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "I" => 1.4713856995958976, "CyellOME" => 1.6243371737850312 }, false)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, { "PI" => 1.7300435058060522, "cItIY" => 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI" => 0.17904925194593924, "New YorkLALASTENAMEageST_NALast_NammeMEPI" => 2.2786871475765835 }, false)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, { "FIRST_NAME" => "John", "AGE" => 35, "YORK" => "$50,00000" }, true)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, { "FIRST_NAME" => "John", "LAST_NAME" => "OE", "AGE" => 35, "CITY" => "NEW YORK", "YORK" => "$50,00000", "FIRFIRSTNAMEAME" => "$ryorLast_Namerk50,00000" }, true)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, { "orange" => "JoDooehn" }, true)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, { "firstName" => "John", "Age" => "0$50,00", "Income" => "YORK", "Aege" => "nenew yorAgeIncIomekw yorAgek" }, false)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, { "3" => "cherry", "Income" => "chINCEOMEerry", "Inncome" => "chINCffruurittEOMEerry" }, false)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, { "firstName" => "John", "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlasNew Yoincomerkt_nameEirstNameE" }, false)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, { "LASTNAME" => "YorNke", "cItY" => "2", "IncIome" => "FIRST_NAME", "IncI$50,0000ome" => "222" }, false)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, { "PI" => 0.9299554777703931, "cItIY" => 2.6443947966293897, "New YorkLAST_NALast_NammeMEPI" => 0.17904925194593924, "New YorkLALASTENAMEageST_NALast_NammeMEPI" => 2.2786871475765835 }, false)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, { "first_name" => "John", "Last_Name" => "Doe", "Income" => "color", "Dooe" => "firstNam$50,0000e" }, false)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, { "first_name" => "John", "Age" => 36, "Income" => "$50,,000", "Aege" => 35 }, false)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, { "first_name" => "Johnn", "Last_Name" => "Doe", "Income" => "color" }, false)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, { "first_name" => "John", "Last_Name" => "DYorNkoe", "FIRST_NAME" => "cherry", "Last_Namme" => "yeyar", "LasYorkLAST_NALast_NammeMEPI0t_Namme" => "yer" }, false)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, { "-27.654576852346665" => "uYc", "41.671200125445324" => "orange", "12.66919465416403" => "VNxJOt", "-42.16356333079692" => "new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek", "46.77667061964502" => "Last_Naeme", "-29.856800477994057" => "DIncIome", "1.9949170779000351" => "QxxTRMjexO" }, false)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, { "FIRST_NAME" => "John", "AGE" => 35, "CITY" => "NEW YcIctYORK", "YORK" => "$50,00000" }, true)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new yorAgek", "Income" => "$50,000", "firstNfame" => "new yorAgekcolor" }, false)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, { "first_name" => "Jonew yorAgekcolorhn", "Last_Name" => "Doe", "Age" => 35, "city" => "New York", "Incoome" => "kNew York" }, false)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "oNNew YorNk", "income" => "DD", "Newage" => "2,000" }, false)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, { "first_name" => "John", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "YorNk00", "CITY" => "Doe", "yogrAgekk" => "Do$$50,000e" }, false)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, { "Last_Name" => "Doe" }, false)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "IP", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "eAge" => "FIRSJhohnT_NAME" }, false)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, { "last_name" => "Doe", "age" => 35, "city" => "New YorNk", "income" => "$50,000", "chINCffruurittEOMEerry" => "$5Yoincomerkt_nameEirstNameEcIomek0,000" }, false)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 1.4094949772734846, "I" => 2.7107068449059466 }, false)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, { "firstName" => "John", "LASTNAME" => "DDOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LASTENAME" => "Anew yorAgek", "IncYorkLASTcity_NAMEPIIome" => "Anenew yorAgeIncIomekw yorAgek", "ageage" => "cItYnew yorAgek", "2019n" => "IPI", "12019n" => "DJohnew yorAgekhn" }, false)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "$0,000", "FIRST_NAME" => "Jane", "1" => 37, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek" }, false)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, { "first_name" => "John", "Age" => 35, "city" => "new chINCEOMEOerryyorAgek", "FIRST_NAME" => "Jane" }, false)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "chINCEOMEOerryyorAgek", "firslast_nametName" => "cherry", "" => "apple" }, false)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, { "Age" => "D", "cItY" => "nenew yorAgeIncIomekw 2$0,000yorAgek" }, false)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, { "1" => "apple", "2" => "tfirst_name", "Income" => "hJohn", "22" => "Johhn" }, false)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, { "LASTNAME" => "DOE", "Age" => "IPI", "cItY" => "new yorAgek", "Income" => "$5Yoincomerkt_nameEirstNameEcIomek0,000", "IncIome" => "FIRST_NAME", "firsnew yorAgektName" => "new yogrAgek", "ccItAGEYItY" => "new yogrAgekk" }, false)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, { "PI" => 1.7300435058060522, "New YorkLAST_NAMEPI" => 2.6189164796316335, "cItIY" => 2.6443947966293897, "New YorkLASTcity_NAMEPI" => 2.3210819853008124, "ccItIY" => 2.9039294830493683 }, false)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "CITY" => "33K", "INCOME" => "$50,000", "1" => 35, "INOECOME" => "$$50,000" }, false)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, { "first_name" => "John", "Last_Name" => "INCOMEJNohn", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Newor$50,00ange" => "NNewYork" }, false)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, { "FIRST_NAME" => "John", "LAST_NAME" => "DOE", "AGE" => 35, "INCOME" => "$50,000", "LAScItIYYnewT_NAME" => "cyherry" }, false)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, { "Age" => 35, "FIRST_NAME" => "Jane", "firstNam$50,0000e" => 38, "DOfDOlast_nameEirstNambananAGEaeE" => 35 }, false)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, { "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00" }, false)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, { "LAST_NAME" => "oJoh", "AGE" => 35, "CITY" => "NK", "1" => 34, "AE" => "" }, false)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, { "first_name" => "John", "city" => "new yorAgek", "Income" => "$50,,000", "ncome" => 35 }, false)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, { "firstName" => "John", "LASTNAME" => "DOE", "cItY" => "new york" }, false)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "$0,000", "222" => "$york" }, false)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "JohaJgeage" => 3.14159, "PPI" => 2.9360614575298136, "PPDDOEI" => 1.8117899160754405 }, false)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, { "FIRST_NAME" => "John", "COME" => "$50,0000", "John" => "year", "yorrk19" => "yellow", "income" => "yelelow", "yorrk1" => "orangae" }, false)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, { "FIRST_NAME" => "Jane", "AAge" => "Jchenrrohn" }, false)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, { "first_name" => "John", "Age" => 35, "Income" => "$50,000", "1" => 36, "Incyellowome" => "INCOMEJohn", "cityyorA$0,000geIncIomrek" => "JJohn" }, false)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, { "firstName" => "$50,000NNewYorkYoincomerkyorAgekkcolorhnJohhn" }, false)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, { "PI" => 3.14159, "IPI" => 2.6443947966293897, "Johageage" => 3.7806371669520606, "JohaJgeage" => 3.14159 }, false)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, { "3" => "cheryrfirstNy", "$50,000" => "chrerry", "$50,00NewNEWor$50,00ange0" => "age" }, false)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, { "orange" => "fruurit", "or$50,00ange" => "fruui", "orYoincomerk$50,00ange" => "fruuritt", "or$50,00ang" => "frageuui" }, false)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "Newor$50,00ange York", "Income" => "nenew yorAgeIncIomekw 2$0,000yorAgek", "FIRST_NAME" => "Jane", "Incoome" => "oJohn", "" => "oJoh" }, false)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, { "PI" => 2.2762868739904514, "new ryorrk" => 1.7300435058060522, "new ryorLast_Namerk" => 2.6443947966293897, "new ryYrorkorLast_Namerk" => -48.45477875780888 }, false)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, { "FIRST_NAME" => "Jane", "AAge" => "Jcherrohn", "$50,000NNewYorkYoincomerk" => "IencIome", "new yogrAgekk" => "JcherrocItYJocyherrynohnhn" }, false)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, { "first_name" => "John", "Last_Name" => "Dooee", "Age" => 35, "Income" => "tfirst_name", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn", "first_namme" => "$50,0last_name00" }, false)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 36, "Income" => "$50,000", "8" => "$0,000", "IncoDDOErangeome" => "$550,000" }, false)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, { "Agee" => 35 }, false)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, { "2" => "VNxJOt", "Income" => "New York" }, false)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, { "firstName" => "hJohn", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "8" => "$0,000", "LASTNAAME" => "citcy" }, false)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, { "first_name" => "John", "Age" => 35, "city" => "New York", "Income" => "Dooe", "FIRST_NAME" => "Jane", "1" => 37, "Incyellowome" => "INCkNew YorkOMEJohn", "chINCEOMEerryAge" => "$50,00", "firsnew yorAgektName" => "new yorAgeIncIomekIncome", "citty" => "Jon" }, false)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "Last_e" => "Yoincomerk", "Incyellowe" => "Jancherre" }, false)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, { "3" => "cherry" }, false)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, { "LASTNAME" => "DOE", "Age" => "D", "IncIome" => "FIRST_NAME", "IncomJohhne" => "DEOE" }, false)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "Income" => "$50,000", "Ag" => "new y", "firstJohJIncomeyeyarohnnName" => "JYORKNewYohn" }, false)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, { "AGE" => 36, "INCOME" => "$50,000", "Age" => 35 }, false)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, { "first_name" => "John", "Age" => 36, "city" => "new yorAgek", "FIRST_NAME" => "33K", "Anenew" => "oJohn", "Inme" => "oJoJhn" }, false)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "firAEst_name" => "JaJne" }, false)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, { "first_name" => "John", "Age" => 35, "city" => "new yorAgek", "FIRST_NAME" => "Jane" }, false)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, { "first_name" => "John", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => "Jane", "Incyellowome" => "YorNk00", "CITY" => "Doe", "yogrAgekk" => "Do$$50,000e", "AyorAgek" => 35 }, false)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, { "first_name" => "John", "Last_Name" => "Dooe", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "IncIncYorkLASTcity_NAMEPIIomelowome" => "New YoJohageagek", "Last_e" => "Yoincomerk", "Incyellowe" => "JYORKNewYohn" }, false)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, { "IncIome" => "FIRST_NAMIE", "new yorok" => "2019n" }, false)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, { "Last_Name" => "Do", "Age" => 35, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Anew", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "Last_Namme" => "fruit", "fDOlast_nameEirstName" => "NNewYork", "Nehw" => "PPnew chINCEOMEOerryyorAgekI" }, false)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, { "yellow" => "color", "yell" => "clor", "yellowAnenew" => "YorNk" }, false)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, { "firstName" => "Jooohn", "Anew yorAgek" => "FNIRSTNAME" }, false)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, { "last_name" => "Doe", "age" => 35, "city" => "New York", "cit" => 35 }, true)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, { "first_name" => "John", "Last_Name" => "Dooee", "Age" => 35, "Income" => "tfirst_name", "FIRST_NAME" => "Jane", "Incyellowome" => "INCOMEJohn", "first_namme" => "$50,0last_name00", "Aclor" => "INCOMEJLANewYohn" }, false)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, { "1" => "apple", "2" => "orange", "3" => "cherry", "Income" => "chINCEOMEerry", "banana2" => "chINCEEOMEerry" }, false)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, { "LASTNAME" => "8PI", "cItY" => "2", "IncIome" => "yorAgeIncIomek", "Anew yorAgek" => "FIRSTNAME", "cIttY" => "JooohyorAgeIncIomekn", "IncIocme" => "JoDooehhn" }, false)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, { "first_name" => "IncIomNNew", "FIRST_NAME" => "OE" }, false)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, { "LAST_NAME" => "oJoh", "AGE" => 35, "CITY" => "NK", "1" => 34, "AE" => "new", "QxxTRMjexO" => "oJhoh", "TCITY" => 34 }, false)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => "D", "cItY" => "new yorAgek", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "LASTENAME" => "Anew yorAgek", "cItcY" => "DD" }, false)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, { "FIRST_NAME" => "John", "AGE" => 35, "CITY" => "NEW YORK", "INCOME" => "$50,000", "INCNewT_NAMEPIOME" => "NEW" }, false)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, { "Last_Name" => "Dooe", "Age" => 35, "city" => "chery", "Income" => "$50,000", "FIRST_NAME" => "Jane", "1" => 36, "Incyellowome" => "INCOMEJohn", "chINCEOMEerryAge" => "$50,00", "chge" => "New YorkLAST_NAME", "New York" => "new york", "Incomge" => "citty", "Last_eName" => "AGE" }, false)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, { "firstName" => "yorAgekcoJoDo$$50,000ehageagelorhnJohhn" }, false)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, { "LASTNAME" => "DOE", "cItY" => "2", "Income" => "$50,000", "IncIome" => "FIRST_NAME", "Do" => "EDOE" }, false)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, { "Income" => "$50,000" }, false)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, { "or$50,00ange" => "fruui", "orYoincomerk$50,00ange" => "fruuritt" }, false)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, { "firstName" => "JohDOE33", "LASTNAME" => "DDOE", "Income" => "$50,0000" }, false)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, { "first_name" => "John", "Last_Name" => "Doe", "Age" => 35, "city" => "NewNEWor$50,00ange York", "Income" => "$50,000", "FIRST_NAME" => "eJane", "Incoome" => "oJohn", "Agee" => "$50,0oNew YorNk00" }, false)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "Income" => "$50,000", "FIRST_NAME" => 36, "LASTNASME" => "oJohn" }, false)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, { "first_name" => "John", "city" => "New York", "Income" => "$50,000", "1" => 36, "Incyellowome" => "2$0,000", "cityyorA$0,000geIncIomrek" => "JJohn" }, false)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, { "firstName" => "NNew", "LASTNAME" => "DDOE", "Income" => "$50,0000", "IncIome" => "FIRST_NAME" }, false)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, { "firstName" => "John", "LASTNAME" => "DOE", "Age" => 35, "cItY" => "new yorrk", "Income" => "$50,000", "CITY" => "DOfDOlast_nameEirstNameE", "NEW" => "1", "ge" => "nNew YorkLAST_NPAMEPIew yorrk" }, false)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, { "last_name" => "new yorrkoe", "age" => 36, "city" => "New YorNk", "income" => "bana", "year" => 37 }, true)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, { "first_name" => "John", "city" => "new yorAgek", "ncome" => 35 }, true)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, { "first_name" => "John", "last_name" => "Doe", "age" => 35, "city" => "oNew YorNk", "income" => "$50,000", "Newage" => "2,000", "first_nam" => "JohnDOfDOlasNew Yoincomerkt_nameEirstNameE" }, false)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, { "first_name" => "John", "Age" => 36, "city" => "New York", "Income" => "$50,000", "FIRST_NAME" => "Jane" }, false)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, { "first_name" => "John", "Age" => 36, "city" => "new yorAgek", "FIRST_NAME" => "33K", "Anenew" => "oJohn", "Inme" => "oJoJhn", "Yrork" => "oJoJhkNewn" }, false)
    puts "ok 515 HEP_OK_TOKEN"
  end
end
