require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, message, expected)
      got = encode(message)
      assert_equal(expected, got, "case #{c}:")
    end

  def test_0000
    check(0, "TEST", "tgst")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "Mudasir", "mWDCSKR")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "YES", "ygs")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "This is a message", "tHKS KS C MGSSCGG")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "I DoNt KnOw WhAt tO WrItE", "k dQnT kNqW wHcT Tq wRkTg")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "abcdefghijklmnopqrstuvwxyz", "CBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "zyxwvwtsrqpqnmlkjkhgfgdcbc")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "Python is awesome", "pYTHQN KS CWGSQMG")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "Quick brown fox jumps over the lazy dog", "qWKCK BRQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "The quick brown fox jumps over the lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "Every good boy does fine", "gVGRY GQQD BQY DQGS FKNG")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "ABCDEF", "cbcdgf")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "The cat in the hat", "tHG CCT KN THG HCT")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "to be or not to be", "TQ BG QR NQT TQ BG")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "Testing encode function", "tGSTKNG GNCQDG FWNCTKQN")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "ZYXWVUTSRQPONMLKJIABCDEFHGFEDCBA", "zyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbc")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "The cat in tabcdefghijklmnopqrstuvwxyzhe hat", "tHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCT")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "Python is awesmome", "pYTHQN KS CWGSMQMG")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "PythEvery good boy does fineme", "pYTHgVGRY GQQD BQY DQGS FKNGMG")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "The cat in th ehh", "tHG CCT KN TH GHH")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "The cat in tabcdefghijdklmnopqrstuvwxyzhe hat", "tHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCT")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "Quick brown fox jumps oyver the lazy dog", "qWKCK BRQWN FQX JWMPS QYVGR THG LCZY DQG")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "afghijklmnopqrstuvwxyzABCDE", "CFGHKJKLMNQPQRSTWVWXYZcbcdg")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "The cat ZYXWVUTSRQPONMLKJIHGFEDCBAin th ehh", "tHG CCT zyxwvwtsrqpqnmlkjkhgfgdcbcKN TH GHH")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "to be or notZYXWVUTSRQPONMLKJIABCDEFHGFEDCBA to be", "TQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbc TQ BG")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "ABCDThe cat in tabcdefghijklmnopqrstuvwxyzhe hatF", "cbcdtHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTf")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "ABCDTPythEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvF", "cbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVf")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "Thezo quick brown fox jumps over the lazy dog", "tHGZQ QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "to be or notZYXWVUTSRQPabcdefghijklmnopqrstuvwxyzONMLKJIABCDEFHGFEDCBA to be", "TQ BG QR NQTzyxwvwtsrqpCBCDGFGHKJKLMNQPQRSTWVWXYZqnmlkjkcbcdgfhgfgdcbc TQ BG")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "The cat in th eh", "tHG CCT KN TH GH")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "ElqlNnfv", "gLQLnNFV")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "The cat hin th eh", "tHG CCT HKN TH GH")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "The cat in tabcdefghijdklmnopqrstuvwxyzhe haThe cat in th ehht", "tHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCtHG CCT KN TH GHHT")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "ZYXWVUTSRQABCDEFPONMLKJIZYXWVUTSRQPONDCBA", "zyxwvwtsrqcbcdgfpqnmlkjkzyxwvwtsrqpqndcbc")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "PythEvery good boy doee", "pYTHgVGRY GQQD BQY DQGG")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "Tthe cat in tabcdefghijdklmnopqrstuvwxyzhe hat", "tTHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCT")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "The cat in tabcgdefghijdklmnvwxyzhe haThe cat in th ehht", "tHG CCT KN TCBCGDGFGHKJDKLMNVWXYZHG HCtHG CCT KN TH GHHT")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "The cat ZYXWVUTSRQPONMLKJIHGFEDLCBAin th ehh", "tHG CCT zyxwvwtsrqpqnmlkjkhgfgdlcbcKN TH GHH")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "The quick brown fox jumps ovto be or notZYXWVUTSRQPabcdefghijklmnopqrstuvwxyzONMLKJIABCDEFHGFEDCBA to beer the lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVTQ BG QR NQTzyxwvwtsrqpCBCDGFGHKJKLMNQPQRSTWVWXYZqnmlkjkcbcdgfhgfgdcbc TQ BGGR THG LCZY DQG")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "The quicQuick brown fox jumps over the  lazy dog the lazy dog", "tHG QWKCqWKCK BRQWN FQX JWMPS QVGR THG  LCZY DQG THG LCZY DQG")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "abcdZYXWVUTSRQPONMLKJIABCDEFHGFEDCBAefghijklmnopqrstuvwxyz", "CBCDzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbcGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "The cat hin th eThe cat in tabcdefghijklmnopqrstuvwxyzhe hath", "tHG CCT HKN TH GtHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTH")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "Every good nboy does fine", "gVGRY GQQD NBQY DQGS FKNG")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "ABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatF", "cbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTf")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "The cat in tabcThe cat in tabcgdefghijdklmnvwxyzhe haThe cat in th ehhtdefghijklmnopqrstuvwxyzhe hat", "tHG CCT KN TCBCtHG CCT KN TCBCGDGFGHKJDKLMNVWXYZHG HCtHG CCT KN TH GHHTDGFGHKJKLMNQPQRSTWVWXYZHG HCT")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "to be or notZYXWVUTSRQPONMLKJIABCDEFHGFEDto be or not to beCBA to be", "TQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfhgfgdTQ BG QR NQT TQ BGcbc TQ BG")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "ABCDThe stuvwxyzhe hatF", "cbcdtHG STWVWXYZHG HCTf")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "ABCDThe cat in tabcdefghijklmn opqrstuvwxyzhe hatF", "cbcdtHG CCT KN TCBCDGFGHKJKLMN QPQRSTWVWXYZHG HCTf")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDE", "CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdg")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "ABCDTPythEvery good boy does finemehe cat in tabcdefghijklmnoZYXWVUTSRQABCDEFPONMLKJIZYXWVUTSRQPONDCBApqrstuvwxyzhe hatvF", "cbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQzyxwvwtsrqcbcdgfpqnmlkjkzyxwvwtsrqpqndcbcPQRSTWVWXYZHG HCTVf")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "The cat in tabcgdefghijdklmnvwxABCDTPythEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvFyzhe haThe cast in th ehht", "tHG CCT KN TCBCGDGFGHKJDKLMNVWXcbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVfYZHG HCtHG CCST KN TH GHHT")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "to be or notZYXWVUTSRQPONMLKJIABCDEFo be", "TQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfQ BG")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "PythEvery good boy dThe cat in th ehe", "pYTHgVGRY GQQD BQY DtHG CCT KN TH GHG")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "Quicxk brown fox jumps oyver the lazy dog", "qWKCXK BRQWN FQX JWMPS QYVGR THG LCZY DQG")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "ABCDThe cat in tabcdefghijklmn opqrstuvwxABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFyzhe hatF", "cbcdtHG CCT KN TCBCDGFGHKJKLMN QPQRSTWVWXcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfYZHG HCTf")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "ABCDTPythEvery good boy does finemehe cat ibn tabcdefghijklmnopqrstPython is awesomeuvwxyzhe hatvF", "cbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KBN TCBCDGFGHKJKLMNQPQRSTpYTHQN KS CWGSQMGWVWXYZHG HCTVf")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "The cat hin afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDEth eh", "tHG CCT HKN CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdgTH GH")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "The cat abcdefghijklmnopqrstuvwxyzhin th eThe cat in tabcdefghijklmnopqrstuvwxyzhe hath", "tHG CCT CBCDGFGHKJKLMNQPQRSTWVWXYZHKN TH GtHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTH")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "The  caht in th eh", "tHG  CCHT KN TH GH")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "ABCDTPythZYXWVUTSRQPONMLKJIABCDEFHGFEDCBAEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvF", "cbcdtpYTHzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbcgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVf")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "ABCDThe cat in tabcdefghijklmnopqrstuvwxyABCDTPythZYXWVUTSRQPONMLKJIABCDEFHGFEDCBAEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvFzhe hatF", "cbcdtHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYcbcdtpYTHzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbcgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVfZHG HCTf")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "to be or notZrYXWVUTSRQPabcdefghijklmnopqrstuvwxyzONMLKJIABCDEFHGFEDCBA to be", "TQ BG QR NQTzRyxwvwtsrqpCBCDGFGHKJKLMNQPQRSTWVWXYZqnmlkjkcbcdgfhgfgdcbc TQ BG")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "PythoThe cat in tabcgdefghijdklmnvwxABCDTPythEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvFyzhe haThe cast in th ehhtn is awesome", "pYTHQtHG CCT KN TCBCGDGFGHKJDKLMNVWXcbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVfYZHG HCtHG CCST KN TH GHHTN KS CWGSQMG")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "to beThe cat hin afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDEth eh or not to be", "TQ BGtHG CCT HKN CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdgTH GH QR NQT TQ BG")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "EqllqlNABCDThe cat in tabcdefghijklmn opqrstuvwxABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFyzhe hatFnfv", "gQLLQLncbcdtHG CCT KN TCBCDGFGHKJKLMN QPQRSTWVWXcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfYZHG HCTfNFV")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "Quicxk brown fox  jumps oyver the lazy dog", "qWKCXK BRQWN FQX  JWMPS QYVGR THG LCZY DQG")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "The catabcdefghijklmnopqrstuvwxyzyzhe hat", "tHG CCTCBCDGFGHKJKLMNQPQRSTWVWXYZYZHG HCT")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "ZYXWVUTSRQABCDEFPONMLKJIZYXWVUETSRQPOONDCBA", "zyxwvwtsrqcbcdgfpqnmlkjkzyxwvwgtsrqpqqndcbc")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "to beThe cat hign afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDEth eh or not to be", "TQ BGtHG CCT HKGN CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdgTH GH QR NQT TQ BG")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "abcdefghijklmnopqrstuvwx", "CBCDGFGHKJKLMNQPQRSTWVWX")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "Python  is  awesome", "pYTHQN  KS  CWGSQMG")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "afghPEythEvery good boy doeeijklmnopqrstDuvwxyzABCDE", "CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTdWVWXYZcbcdg")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "to be or notZYXWVUTSRQPONMLKJIAElqlNnfvBCDEFo be", "TQ BG QR NQTzyxwvwtsrqpqnmlkjkcgLQLnNFVbcdgfQ BG")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "ElQuick brown fox jumps over the lazy dogqlNnfv", "gLqWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGQLnNFV")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "Python is awThe quicQuick brown fox jumps over the  lazy dog the lazy dogeshome", "pYTHQN KS CWtHG QWKCqWKCK BRQWN FQX JWMPS QVGR THG  LCZY DQG THG LCZY DQGGSHQMG")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "Testing encode fungction", "tGSTKNG GNCQDG FWNGCTKQN")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "ABCDTPythZYXWVUTSRQPONMLKJIABCDEFHGFEDCBAEvery good boy does finemehe cat in tabcdefxyzhe hatvF", "cbcdtpYTHzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbcgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFXYZHG HCTVf")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "Quick brown feox jumps over the lazy dog", "qWKCK BRQWN FGQX JWMPS QVGR THG LCZY DQG")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "Quick bThe cat hin afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDEth ehroABCDThe cat in tabcdefghijklmn opqrstuvwxABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFyzhe hatFwn feox jumps over the ladog", "qWKCK BtHG CCT HKN CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdgTH GHRQcbcdtHG CCT KN TCBCDGFGHKJKLMN QPQRSTWVWXcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfYZHG HCTfWN FGQX JWMPS QVGR THG LCDQG")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "to be or notZYXWVUTSRQPONMLKJIABCDEFQHGFEDCBA to be", "TQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfqhgfgdcbc TQ BG")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "PythEvery good boy dTehe cat in th ehe", "pYTHgVGRY GQQD BQY DtGHG CCT KN TH GHG")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "ABCDThe ccat in tabcdefghijklmn opqrstuvwxABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFyzhe hatF", "cbcdtHG CCCT KN TCBCDGFGHKJKLMN QPQRSTWVWXcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfYZHG HCTf")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "The cat ZYXWVUTSRQPONPythoZYXWVUTSRQPONMLKJIABCDEFHGFEDCBAn is awesmomeMLKJIHGFEDCBAin th ehh", "tHG CCT zyxwvwtsrqpqnpYTHQzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbcN KS CWGSMQMGmlkjkhgfgdcbcKN TH GHH")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "Tthe cat in tabcdefghQuicxk brown fox jumps oyver the lazy dogijdklmnopqrstuvwxyzhe hat", "tTHG CCT KN TCBCDGFGHqWKCXK BRQWN FQX JWMPS QYVGR THG LCZY DQGKJDKLMNQPQRSTWVWXYZHG HCT")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "Testing encode functionThe cat in the hat", "tGSTKNG GNCQDG FWNCTKQNtHG CCT KN THG HCT")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "The cat in tThe cat in tabcdefghijdklmnopqrstuvwxyzhe hath ehh", "tHG CCT KN TtHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCTH GHH")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "to beThe cat hign afghPEythEvery good boy doeeijklmnopqrstuvwxyzABCDEth eh Python  is  awesomeor not to be", "TQ BGtHG CCT HKGN CFGHpgYTHgVGRY GQQD BQY DQGGKJKLMNQPQRSTWVWXYZcbcdgTH GH pYTHQN  KS  CWGSQMGQR NQT TQ BG")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "Tthe cat in tabcdeft", "tTHG CCT KN TCBCDGFT")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "afghijkllmnopqrstuvwxyzto be or notZYXWVUTSRQPONMLKJIABCDEFQHGFEDCBA to beABCDE", "CFGHKJKLLMNQPQRSTWVWXYZTQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfqhgfgdcbc TQ BGcbcdg")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "ABCDTPythEvery good boyThe cat in tabcgdefghijdklmnvwxABCDTPythEvery good boy does finemehe cat in tabcdefghijklmnopqrstuvwxyzhe hatvFyzhe haThe cast in th ehht does finemehe cat in tabcdefghijklmnoZYXWVUTSRQABCDEFPONMLKJIZYXWVUTSRQPONDCBApqrstuvwxyzhe hatvF", "cbcdtpYTHgVGRY GQQD BQYtHG CCT KN TCBCGDGFGHKJDKLMNVWXcbcdtpYTHgVGRY GQQD BQY DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTVfYZHG HCtHG CCST KN TH GHHT DQGS FKNGMGHG CCT KN TCBCDGFGHKJKLMNQzyxwvwtsrqcbcdgfpqnmlkjkzyxwvwtsrqpqndcbcPQRSTWVWXYZHG HCTVf")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "The quick brown fox jumps ovto be or notZYXWVUTSRQPabcdefghijklmnopqrstuvwxyzONMLKJIABCDEFHGFEDCBA tABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFo beer thlazy dog", "tHG QWKCK BRQWN FQX JWMPS QVTQ BG QR NQTzyxwvwtsrqpCBCDGFGHKJKLMNQPQRSTWVWXYZqnmlkjkcbcdgfhgfgdcbc TcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfQ BGGR THLCZY DQG")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "to beThe cat hign afghPEythEvery good boy doeeijcklmnopqrstuvwxyzABCDEth eh or not to be", "TQ BGtHG CCT HKGN CFGHpgYTHgVGRY GQQD BQY DQGGKJCKLMNQPQRSTWVWXYZcbcdgTH GH QR NQT TQ BG")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "ABCDTPythZYXWVUTSRQPONMLKJIABCDEFHGFThezo quick brown fox jumpsdefghijklmnopqrstuvwxyzhe hatvF", "cbcdtpYTHzyxwvwtsrqpqnmlkjkcbcdgfhgftHGZQ QWKCK BRQWN FQX JWMPSDGFGHKJKLMNQPQRSTWVWXYZHG HCTVf")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "The quicQuick brown fox jumps over The cat in tabcdefghijdklmnopqrstuvwxyzhe haty dog tto be or notZYXWVUTSRQPONMLKJIABCDEFHGFEDCBA to behe lazy dog", "tHG QWKCqWKCK BRQWN FQX JWMPS QVGR tHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCTY DQG TTQ BG QR NQTzyxwvwtsrqpqnmlkjkcbcdgfhgfgdcbc TQ BGHG LCZY DQG")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "ZYXWVUTSRQPONMLKJIHGFEto be or not to beDCBA", "zyxwvwtsrqpqnmlkjkhgfgTQ BG QR NQT TQ BGdcbc")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "PythEvery good boy does finme", "pYTHgVGRY GQQD BQY DQGS FKNMG")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "abcdZYXWVUTSRQPOABCDThe ccat in tabcdefghijklmn opqrstuvwxABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFyzhe hatFNMLKJIABCDEFHGFEDCBAefghijklmnopqrstuvwxyz", "CBCDzyxwvwtsrqpqcbcdtHG CCCT KN TCBCDGFGHKJKLMN QPQRSTWVWXcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfYZHG HCTfnmlkjkcbcdgfhgfgdcbcGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "Quicxk brown fo lazy dog", "qWKCXK BRQWN FQ LCZY DQG")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "EveryABCDTPythZYXWVUTSRQPONMLKJIABCDEFHGFThezo quick brown fox jumpsdefghijklmnopqrstuvwxyzhe hatvF good nboy does fine", "gVGRYcbcdtpYTHzyxwvwtsrqpqnmlkjkcbcdgfhgftHGZQ QWKCK BRQWN FQX JWMPSDGFGHKJKLMNQPQRSTWVWXYZHG HCTVf GQQD NBQY DQGS FKNG")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "Pytheon is awwesmome", "pYTHGQN KS CWWGSMQMG")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "TestiThe catabcdefghijklmnopqrstuvwxyzyzhe hatng encode fungction", "tGSTKtHG CCTCBCDGFGHKJKLMNQPQRSTWVWXYZYZHG HCTNG GNCQDG FWNGCTKQN")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "The quick brown fox jumps ovto be or notZYXWVUTSRQPabcdefghijklmnopqrstuvwxyzONMLKJIABCDEFHGFEDCBA tABCDThe rcat in tabcdefghijklmnopqrstuvwxyzhe hatFo beer thlazy ndog", "tHG QWKCK BRQWN FQX JWMPS QVTQ BG QR NQTzyxwvwtsrqpCBCDGFGHKJKLMNQPQRSTWVWXYZqnmlkjkcbcdgfhgfgdcbc TcbcdtHG RCCT KN TCBCDGFGHKJKLMNQPQRSTWVWXYZHG HCTfQ BGGR THLCZY NDQG")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "afghPEytvery goodoeeijklmnopqrstDuvwxyzABCDE", "CFGHpgYTVGRY GQQDQGGKJKLMNQPQRSTdWVWXYZcbcdg")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "The cat in tabcdefghijdklmnopqrstuvwxyzhe haThe cat in th ehhht", "tHG CCT KN TCBCDGFGHKJDKLMNQPQRSTWVWXYZHG HCtHG CCT KN TH GHHHT")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "Every good boy does fnine", "gVGRY GQQD BQY DQGS FNKNG")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "QwertyuiopasDfghjklzXcVbnm", "qWGRTYWKQPCSdFGHJKLZxCvBNM")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "AEIOUaeiou", "cgkqwCGKQW")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "cAtOwNerSTANDArDMAGNOLiAs", "CcTqWnGRstcndcRdmcgnqlKcS")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "THE HeArT WiTH No CompROmise", "thg hGcRt wKth nQ cQMPrqMKSG")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "AEIOeiou", "cgkqGKQW")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "THE", "thg")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTH", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKth")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "AabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTH", "cCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKth")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "QwertyujumpsiopasDfghklzXcVbnm", "qWGRTYWJWMPSKQPCSdFGHKLZxCvBNM")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "abcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "lazy", "LCZY")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "lajumpszay", "LCJWMPSZCY")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "ABCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "lajumpszayThe quick brown fox jumps over the lazy dog", "LCJWMPSZCYtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "abcdefghijklmnopqrstuvwxyzABCDEFXGHIJKLMNOPQRSTUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfxghkjklmnqpqrstwvwxyz")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "The", "tHG")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijQklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJqKLMNQPQRSTWVWXYZ")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "over", "QVGR")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "THEThe", "thgtHG")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "QwertyuiopasoDfghjklzXcVbnm", "qWGRTYWKQPCSQdFGHJKLZxCvBNM")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "ovQwertyuiopasDfghjklzXcVbnmer", "QVqWGRTYWKQPCSdFGHJKLZxCvBNMGR")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "The quick brown fox jumps over lazythe lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQG")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "lazythe", "LCZYTHG")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJjumpsKLMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjJWMPSklmnqpqrstwvwxyzW")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "QwertyuiozpasoDfghjklzXcVbnm", "qWGRTYWKQZPCSQdFGHJKLZxCvBNM")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "AEIOOUaeio", "cgkqqwCGKQ")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "dog", "DQG")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "abcdedogfghijklmnopqrstuvwxyzABCDEFabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "ABCDEFGHhcdefghijklmnopqrstulvwxyz", "cbcdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZ")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "AThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "ctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "abcdefghijklmnopqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwxyz")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "abcdefghijklmnopqrstuvwxyzABCDEFXGHIJKLMNOPQRSTUVWXYYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfxghkjklmnqpqrstwvwxyyz")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "AIBCDEFGHhIJKLMNOP", "ckbcdgfghHkjklmnqp")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "lajuumpszay", "LCJWWMPSZCY")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "abcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyuiopasDfghjklzXcVbnmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYWKQPCSdFGHJKLZxCvBNMtwvwxcQMPrqMKSGyz")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "abcdefghijklmnopqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwyz")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "AabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzW")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "THEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "thgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "ABCcAtOwNerSTANDArDMAGNOLiAsDEFGHhcdefghijklmnopqrstulvwxyz", "cbcCcTqWnGRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZ")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "ABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "AabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "AIBCDEFGHhIJMNOP", "ckbcdgfghHkjmnqp")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "abTcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBtCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "AThe quick brown fox jumps over lazylazythee lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "ctHG QWKCK BRQWN FQX JWMPS QVGR LCZYLCZYTHGG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "QwertyujumpsiopasDfsghklzXcVbnm", "qWGRTYWJWMPSKQPCSdFSGHKLZxCvBNM")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "AabThe", "cCBtHG")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "AabcdefghijklmnojpqrstuvwxyzABCDEFGWiTH", "cCBCDGFGHKJKLMNQJPQRSTWVWXYZcbcdgfgwKth")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "abcdedogfgWiTHhijklmnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "abcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZ", "CBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyz")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "abcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "abTcdedogfghijklmnopqrstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXCompROmiseYZ", "CBtCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "The quick brown fox jumps over lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG LCZY DQG")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLDMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjkldmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "AEIOeioCompROmiseu", "cgkqGKQcQMPrqMKSGW")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "ABCDEFGHhIJKLMNOPQabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghHkjklmnqpqCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "avbcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CVBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "lajuumpszayjumps", "LCJWWMPSZCYJWMPS")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "juTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmps", "JWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPS")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "abcdedogfghijklmnopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "laay", "LCCY")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "AEAabTheIOUaeiou", "cgcCBtHGkqwCGKQW")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "abcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "AabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTe", "cCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtG")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyuiopasDXfghjklzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYWKQPCSdxFGHJKLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "abcdefghijklmnopqrstuvwxyzABCDEFXGHIJwKLMNOPQRSTUVWXYYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfxghkjWklmnqpqrstwvwxyyz")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "orver", "QRVGR")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "alaQwertyujumpsiopasDfsghklzXcVbnmay", "CLCqWGRTYWJWMPSKQPCSdFSGHKLZxCvBNMCY")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "QwertyujgumpsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNM")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "QwertyuiozpasoAEIOeioCompROmiseuDfghjklzXcVbnm", "qWGRTYWKQZPCSQcgkqGKQcQMPrqMKSGWdFGHJKLZxCvBNM")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "AThe quick broabcdefghijklmnopqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWXYZwn fox jumps over lazylazythee lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "ctHG QWKCK BRQCBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwxyzWN FQX JWMPS QVGR LCZYLCZYTHGG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "juTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "AoEIOeiou", "cQgkqGKQW")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "juTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmps", "JWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPS")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "ovr", "QVR")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "lzayjumps", "LZCYJWMPS")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "abcdefghijkmlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CBCDGFGHKJKMLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "ABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "abcdefghijklmnopqrstuvwxyzABCDEFNOPQRSTUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfnqpqrstwvwxyz")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "AAIBCDEFGHhIJMNOPoEIOeiou", "cckbcdgfghHkjmnqpQgkqGKQW")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "orvr", "QRVR")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "ABCsDEFGHhcdefghijklmnopqrstulvwxyz", "cbcSdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZ")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "VPaOCduqGt", "vpCqcDWQgT")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "THeArThe quick brown fox jumps over lazythe lazy dog", "thGcRtHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQG")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "abcdefghBijklmnopqrstuDMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWdmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyuiopasDfghjklzXcVbnmTUVWXCompROjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYWKQPCSdFGHJKLZxCvBNMtwvwxcQMPrqJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSMKSGyz")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "abTcdedogfghijklmnopqrgstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLLMNOPQRSTUVWXCompROmiseYZ", "CBtCDGDQGFGHKJKLMNQPQRGSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkllmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "QwecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "ABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUtVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwTvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZlzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "abcdefghijklmnopqrstuxyzABCDEFGHIJKLMNOPQWXYZ", "CBCDGFGHKJKLMNQPQRSTWXYZcbcdgfghkjklmnqpqwxyz")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "WOLGrsn", "wqlgRSN")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "abcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "ABCDEFGHhcdefTheqrstulvwxyz", "cbcdgfghHCDGFtHGQRSTWLVWXYZ")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "laaay", "LCCCY")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "lajumpszayThe", "LCJWMPSZCYtHG")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "ApROmiseu", "cPrqMKSGW")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "juTHEabcdedogfghijklmnopqrstuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "The quick brown fox jumps over lazyAabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZuthABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMAabThexyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR LCZYcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzWTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmcCBtHGXYZG LCZY DQG")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "tQwertyujgumpsiopasDfsghklzXcVbnm", "TqWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNM")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "abcdabcdedogfgWiTHhijklmnoFpqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfglhijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQfPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGLHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "AabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNM")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "jumps", "JWMPS")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "QATheopasoDfghjklzXcVbnm", "qctHGQPCSQdFGHJKLZxCvBNM")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIdJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkDjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "lajuumpszayjum", "LCJWWMPSZCYJWM")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "lzayjumpsajumpszayThe", "LZCYJWMPSCJWMPSZCYtHG")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "QwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxLCvBNM")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyabcdedogfgWiTHhijklmnopqrstuMNXOPQRSTUVWXCompROmiseYZlzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYCBCDGDQGFGwKthHKJKLMNQPQRSTWmnxqpqrstwvwxcQMPrqMKSGyzLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "laaz", "LCCZ")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "juTHEabcdedogmfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JWthgCBCDGDQGMFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "AabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjkjuTHEabcdedogfghijklmnopqrstuvwlajuumpszayjumpsxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZmslzXcVbnmTe", "cCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWLCJWWMPSZCYJWMPSXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMSLZxCvBNMtG")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "QwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopiqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPKQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxLCvBNM")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "THE HeArT WiTH No ColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmise", "thg hGcRt wKth nQ cQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSG")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "rWcZppteU", "RwCzPPTGw")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "juTHEabcdedogfghijklmnopqrKstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmps", "JWthgCBCDGDQGFGHKJKLMNQPQRkSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPS")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "abcdefghijklmnopABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwyz")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "abcdefghBijklmnopqrstuvlazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzewxyzABCDEFGHIJKLMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGWXYZcbcdgfghkjklmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "MAIBCDEFGHhIJMNOP", "mckbcdgfghHkjmnqp")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "VPaOCduqGtlaaay", "vpCqcDWQgTLCCCY")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "lazylazythee", "LCZYLCZYTHGG")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "QwerAEIOeioutyujumpsiopasDfsghklzXcVbnm", "qWGRcgkqGKQWTYWJWMPSKQPCSdFSGHKLZxCvBNM")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "abcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "ColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmise", "cQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSG")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJjumpsKLMNOPQRSTUV", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjJWMPSklmnqpqrstwv")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "QwertyuiopasDfghjklzXcVhbnm", "qWGRTYWKQPCSdFGHJKLZxCvHBNM")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "abcdedogfgWiTHhijklmnopqrstuvwxyxzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYXZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "THE HeArT WiTH No CompROmmise", "thg hGcRt wKth nQ cQMPrqMMKSG")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "ABCcAtOwNejuTHEabcdedogfgJKLMNOPQRSTUVWXClazyompROmiseYZmpsrSTANDArDMAGNOLiAsDEFGHhcdefghijklmnopqrstulvwxyz", "cbcCcTqWnGJWthgCBCDGDQGFGjklmnqpqrstwvwxcLCZYQMPrqMKSGyzMPSRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZ")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "AEAabTheTIOUaeiou", "cgcCBtHGtkqwCGKQW")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "ovQwertyuiopasDfghVbnmer", "QVqWGRTYWKQPCSdFGHvBNMGR")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "QwecAtOwNerSTABCsDEFGHhcdefghijklmnopqrstulvwxyzGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcbcSdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZOmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNM")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "QwertyujumpsiopaseDfsghklzXcVbnm", "qWGRTYWJWMPSKQPCSGdFSGHKLZxCvBNM")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "eIOIUaeiou", "GkqkwCGKQW")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "juTHEabcdedogfghijPQRSTUVWXCompROmiseYZmps", "JWthgCBCDGDQGFGHKJpqrstwvwxcQMPrqMKSGyzMPS")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "the", "THG")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "abcdefghijkmlmnopqrZstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CBCDGFGHKJKMLMNQPQRzSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "AThe quick lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzebrown fox jumps over lazylazythee lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "ctHG QWKCK LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGBRQWN FQX JWMPS QVGR LCZYLCZYTHGG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "CompROmise", "cQMPrqMKSG")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "cobV", "CQBv")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "tQwertyujgumpsipopasDfsghklzXcVbnm", "TqWGRTYWJGWMPSKPQPCSdFSGHKLZxCvBNM")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "AabcdefghijklmnojpqrstuivwxyzABCDEFGWiTH", "cCBCDGFGHKJKLMNQJPQRSTWKVWXYZcbcdgfgwKth")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "abcdefghijklmnopqrstuvwxyAEIOeioabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZuzABCDEFGHIJKLUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzWZcbcdgfghkjklwvwxyz")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "QwecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcUdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCwDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "AabQwertyuiozpasoAEIOeioCompROmiseuDfghjklzXcVbnmThe", "cCBqWGRTYWKQZPCSQcgkqGKQcQMPrqMKSGWdFGHJKLZxCvBNMtHG")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "AabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzW")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "QwecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstucAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "QwecAtOwNalaQwertyujumpsiopasDfsghklzXcVbnmayerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnCLCqWGRTYWJWMPSKQPCSdFSGHKLZxCvBNMCYGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "THE HeArT WiTH No CompROmHmise", "thg hGcRt wKth nQ cQMPrqMhMKSG")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyz")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "VPaOCqduqGt", "vpCqcQDWQgT")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "abcdabcdedogfgWiTHhijklmnopqrstuvwxXyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrsVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXxYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSvwxcQMPrqMKSGyz")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJZKLMNXOPQRSQwertMyuiopasDXfghjklzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjzklmnxqpqrsqWGRTmYWKQPCSdxFGHJKLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZCompROmmise", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyzcQMPrqMMKSG")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "AoEEIOeiou", "cQggkqGKQW")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIdJKLMNOPQRSTUWiTHMNbOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkDjklmnqpqrstwwKthmnBqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnqpqrstwS")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "abcdefghBijklmnCopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZ", "CBCDGFGHbKJKLMNcQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyz")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "juTHEabcdedogovQwertyuiopasDfghjklzXcVbnmerseYZmps", "JWthgCBCDGDQGQVqWGRTYWKQPCSdFGHJKLZxCvBNMGRSGyzMPS")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "CompCompROmiseROmHmise", "cQMPcQMPrqMKSGrqMhMKSG")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "The quick brown fox jumps over lazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG LCZY DQG")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "ABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrabcdefvghijkmlmnopqrZstuvwxyzABCDEFTHEYZstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRCBCDGFVGHKJKMLMNQPQRzSTWVWXYZcbcdgfthgyzSTWVWXYZ")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "AabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "abcdedogfghijklmnOopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyThe quick brown fox jumps over the lazy dogABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "AoIEIOeiou", "cQkgkqGKQW")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "ABCsDEFGHhcdefghijkslmnopqrstulxvwxyz", "cbcSdgfghHCDGFGHKJKSLMNQPQRSTWLXVWXYZ")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXZYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxzyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "lalazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeaay", "LCLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGCCY")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "juTHEabcdedogfghijPQRSTUVWXCompROmiseYTHE HeArT WiTH No CompROmHmiseZmps", "JWthgCBCDGDQGFGHKJpqrstwvwxcQMPrqMKSGythg hGcRt wKth nQ cQMPrqMhMKSGzMPS")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "bcobV", "BCQBv")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "No", "nQ")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "AoEQwertyujumpsiopasDfghkllzXcVbnmIOeiou", "cQgqWGRTYWJWMPSKQPCSdFGHKLLZxCvBNMkqGKQW")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "lazytAabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuhABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "abcdefghijklmnopqrstIuvwxyzABCDEFXGHIJWOLGrsnwKLMNOPQRSTUVWXYYZ", "CBCDGFGHKJKLMNQPQRSTkWVWXYZcbcdgfxghkjwqlgRSNWklmnqpqrstwvwxyyz")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "MAIBCDEFGHhIJBMNOP", "mckbcdgfghHkjbmnqp")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "abcdefghijklmnopqrstuvwxyAEIOeQwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnmiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGqWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNMKQWZcbcdgfghkjklwvwyz")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "lazythABCDEFGHhIJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "abclajumpPQWAThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZ", "CBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyz")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "fox", "FQX")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "lazytAabTheWiTH", "LCZYTcCBtHGwKth")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "THE HeArT WiTH No QwertyuiozpasoAEIOeioCompROmiseuDfghjpROmise", "thg hGcRt wKth nQ qWGRTYWKQZPCSQcgkqGKQcQMPrqMKSGWdFGHJPrqMKSG")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuhABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeopqrstuvwxyzABCDEFGHIdJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGQPQRSTWVWXYZcbcdgfghkDjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "QATheopasoDfgohjklzXcVbnm", "qctHGQPCSQdFGQHJKLZxCvBNM")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "The quick brown fox jumps over lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstopqrstuvwxyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTQPQRSTWVWXYZG LCZY DQG")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "abclajumpPQWAThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopXYZ", "CBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPxyz")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "", "")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "QwecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTpqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuhABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeopqrstuvwxyzABCDEFGHIdJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGQPQRSTWVWXYZcbcdgfghkDjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "THEabcdeabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZdogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "thgCBCDGCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "lazyAabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZuthABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMAabThexyze", "LCZYcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzWTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmcCBtHGXYZG")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "The quick brown fjuwmpsox jumps over the lazy dog", "tHG QWKCK BRQWN FJWWMPSQX JWMPS QVGR THG LCZY DQG")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "lajuovQwertyuiopasDfghVbnmermpszayThe quick brown fox jumps over the lazy dog", "LCJWQVqWGRTYWKQPCSdFGHvBNMGRMPSZCYtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "veer", "VGGR")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "QwertyuiozpasoDfghjklzrXcVbnm", "qWGRTYWKQZPCSQdFGHJKLZRxCvBNM")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "QATheopasoDfApROmiseuzXcVbnm", "qctHGQPCSQdFcPrqMKSGWZxCvBNM")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "AEAabTheabcdedogfgWiTHhijklmnopqrstuvwxyxzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZIOUaeiou", "cgcCBtHGCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYXZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkqwCGKQW")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "AoEEIOeioIu", "cQggkqGKQkW")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "mdKj", "MDkJ")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "jabclajumpPQWAThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "JCBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLVMNXOPQRSQwertMyuiopasDfghjklzXcVXbnmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklvmnxqpqrsqWGRTmYWKQPCSdFGHJKLZxCvxBNMtwvwxcQMPrqMKSGyz")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "abcdefghijklmQwecAtOwNalaQwertyujumpsiopasDfsghklzXcVbnmayerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnmnopqrstuvwxyAEIOeioabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZuzABCDEFGHIJKLUVWXYZ", "CBCDGFGHKJKLMqWGCcTqWnCLCqWGRTYWJWMPSKQPCSdFSGHKLZxCvBNMCYGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNMNQPQRSTWVWXYcgkqGKQCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzWZcbcdgfghkjklwvwxyz")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "abcdefghijAklmnopqrstuvwxyAEIOeiouzAbBCDEFGHIJKLUVWXYZ", "CBCDGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWZcBbcdgfghkjklwvwxyz")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "abcdefghijklmnopqrstuvwxyAEIOeioabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmyz")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "AThe quick lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuiozpasoDfghjklzXcVbnmebrown fox jumps over lazylazythee lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "ctHG QWKCK LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQZPCSQdFGHJKLZxCvBNMGBRQWN FQX JWMPS QVGR LCZYLCZYTHGG LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZZu", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzzW")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "abcdedogfghijklmnOopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyThe quick brown fox jumps iover the lazy dogABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZlaay", "CBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYtHG QWKCK BRQWN FQX JWMPS KQVGR THG LCZY DQGcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzLCCY")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "abcdefghijklmnopgqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPGQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwyz")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "The qulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuiozpasoDfghjklzXcVbnmebrownick brown fjuwmpsox jumps over the lazy dog", "tHG QWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQZPCSQdFGHJKLZxCvBNMGBRQWNKCK BRQWN FJWWMPSQX JWMPS QVGR THG LCZY DQG")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "abcfoxdEefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CBCFQXDgGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "abcdabcdedogfgWiTHhijklmnopqrstuvwxXyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrsVWXCompROmiseYZlajuumpszayjum", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXxYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSvwxcQMPrqMKSGyzLCJWWMPSZCYJWM")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "avMAIBCDEFGHhIJBMNOPxyzABCDEFWGHIJKLMNOPQRSTUVWXYZ", "CVmckbcdgfghHkjbmnqpXYZcbcdgfwghkjklmnqpqrstwvwxyz")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "abcdefghijklmnopqrestuvwxyAEIOeiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPQRGSTWVWXYcgkqGKQWZcbcdgfghkjklwvwyz")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "The quick brown fox jumps ovcer lazythABCDEFGHhIJKLMNOPQRSaThe quick brown fox jumps over lazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze lazy dogghBijklmnopqrstopqrstuvwxyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVCGR LCZYTHcbcdgfghHkjklmnqpqrsCtHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG LCZY DQGGHbKJKLMNQPQRSTQPQRSTWVWXYZG LCZY DQG")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "ABCDEtFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABzCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgTfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbZcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "lajusumpszay", "LCJWSWMPSZCY")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "THe", "thG")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopXYZ", "DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPxyz")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "abcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZ", "CBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyz")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "abTcdedogfghijklmnopqrgstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLLMNOPQRSABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzTUVWXCompROmiseYZ", "CBtCDGDQGFGHKJKLMNQPQRGSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkllmnqpqrscbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZtwvwxcQMPrqMKSGyz")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "abcdecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThefghijAklmnopqrstuvwxyAEIOeiouzAbBCDEFGHIJKLUVWXYZAoEIOeiou", "CBCDGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWZcBbcdgfghkjklwvwxyzcQgkqGKQW")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "QwertyujgumpsiopausDfsghklzXcVbnm", "qWGRTYWJGWMPSKQPCWSdFSGHKLZxCvBNM")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "avbcmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CVBCMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "juwmps", "JWWMPS")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "The quick brown zy dog", "tHG QWKCK BRQWN ZY DQG")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "QwecAtOwNerSTABCsDEFGHhcdefghijklmnopqrstulvwxyzGHJIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcbcSdgfghHCDGFGHKJKLMNQPQRSTWLVWXYZghjkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "ABCDEFGHhcdefTheqrstulTHE HeArT WiTH No ColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmisexyz", "cbcdgfghHCDGFtHGQRSTWLthg hGcRt wKth nQ cQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSGXYZ")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyz")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "lzayjumpsajumzayThe", "LZCYJWMPSCJWMZCYtHG")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "The qulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuioKzpasoDfghjklzXcVbnmebrownick brown fjuwmpsox jumps over the lazy dog", "tHG QWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQkZPCSQdFGHJKLZxCvBNMGBRQWNKCK BRQWN FJWWMPSQX JWMPS QVGR THG LCZY DQG")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "QwertyujumpsiopaseDfsghklzuXcVbnm", "qWGRTYWJWMPSKQPCSGdFSGHKLZWxCvBNM")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "abcdecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThefghijAklmnopqrstuvwxyAEIOeiouzAbBCDEFGHIJKLUBVWXYZAoEIOeiou", "CBCDGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWZcBbcdgfghkjklwbvwxyzcQgkqGKQW")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "QwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXWiTHlcVbnmZabcdefghijpasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxwKthLCvBNMzCBCDGFGHKJPCSdFGHJKLZxLCvBNM")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "AEIOUaeabcdefghijklmnopgqrstuvwxyAEIOeiouzABCDEFGHIJKLUVWYZiou", "cgkqwCGCBCDGFGHKJKLMNQPGQRSTWVWXYcgkqGKQWZcbcdgfghkjklwvwyzKQW")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "juTHEabcdedogfghijklmnopqrstuvwxyzABCDEEFGHIJKLMNvOPQRSTUVWXCompROmiseYZms", "JWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnVqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "THEabcdedogfghijkabcdedogfghijklmnopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "thgCBCDGDQGFGHKJKCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "abcdefghabTcdedogfghijklmnopqrstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHCBtCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "QwertyujgumpABCiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPcbcKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNM")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "juTHEabcdedogfgJKLMNOPQRVWXCompROmiseYdZmps", "JWthgCBCDGDQGFGjklmnqpqrvwxcQMPrqMKSGyDzMPS")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "QwertyujgumpsiopausDfsghklabcdedogfghijklmnopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZcVbnm", "qWGRTYWJGWMPSKQPCWSdFSGHKLCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzCvBNM")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "QwertyujumplazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXComovQwertyuiopasDfghjklzXcVbnmerpROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzesiopasDfghklzXcVbnm", "qWGRTYWJWMPLCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMQVqWGRTYWKQPCSdFGHJKLZxCvBNMGRPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGSKQPCSdFGHKLZxCvBNM")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "abcdefghijklmnopqrstuvwxyzABCDEUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyz")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "lazythABCDEFGHhIJKLMNOPQRSaThe", "LCZYTHcbcdgfghHkjklmnqpqrsCtHG")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "ABCDEFGHIJKLMNOPQThe quick brown fox jumps over lazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXoCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze lazy dogRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqtHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxQcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG LCZY DQGrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "QwertyuiozpasoAEIOeioCfompROmiseuDfghjklzXcVbnm", "qWGRTYWKQZPCSQcgkqGKQcFQMPrqMKSGWdFGHJKLZxCvBNM")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "ABCDEFGHIJKLthepROmiseuTUVWXYZabcdefghijklmnopqrstuvwyz", "cbcdgfghkjklTHGPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWYZ")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "AabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNAabcdefghijklmnopqrstuvwxyzABCDEFGHIJjumpsKLMNOPQRSTUVOPQRST", "cCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmncCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjJWMPSklmnqpqrstwvqpqrst")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "ABabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "lazyAabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZulazythee", "LCZYcCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzWLCZYTHGG")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "MAIBCDEFTHEabcdeabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZdogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZGHhIJMNOP", "mckbcdgfthgCBCDGCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzghHkjmnqp")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThe", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHG")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "lazyAThethABCDEFGHhIJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYctHGTHcbcdgfghHkjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "juTHEabcdedogfghijPQRSTUVWX", "JWthgCBCDGDQGFGHKJpqrstwvwx")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZumiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNM")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "zJ", "Zj")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "ABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQkDlmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKdLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "dogBCDEYZabcdefghijklXYZ", "DQGbcdgyzCBCDGFGHKJKLxyz")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "juTHEabcdedogfghijPQRSTUVWXCompROmiseYTHE HeArT WiTH No CoovQwertyuiopasDfghjklzXcVbnmermpROmHmiseZmps", "JWthgCBCDGDQGFGHKJpqrstwvwxcQMPrqMKSGythg hGcRt wKth nQ cQQVqWGRTYWKQPCSdFGHJKLZxCvBNMGRMPrqMhMKSGzMPS")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "abcdecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThefghijAklmnopqrstuvwxyAEIOeiouDzAbBCDEFGHIJKLUVWXYZAoEIOeiou", "CBCDGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWdZcBbcdgfghkjklwvwxyzcQgkqGKQW")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "AabcdefghijklmnopyPQRSTUV", "cCBCDGFGHKJKLMNQPYpqrstwv")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "VPaOCduqGtlauaay", "vpCqcDWQgTLCWCCY")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "AabcdefghijklmnopqrsTHEabcdeabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZdogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZtuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSthgCBCDGCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "AabThe quick brown fox jumps over the lazy dogcdefghijklmAnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMcNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzW")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "ABCDEFGHhcdefTheqrstulTHE HeArT WiTH No ColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWlzayjumpsajumzayTheXYZabcdefghijklmnopqrstuvwxyzempROmisexyz", "cbcdgfghHCDGFtHGQRSTWLthg hGcRt wKth nQ cQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwLZCYJWMPSCJWMZCYtHGxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSGXYZ")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "abcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDoEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdQgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "The qulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABdogcdefghijklmnopqrstuQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopiqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTwn fjuwmpsox jumps over the lazy dog", "tHG QWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbDQGCDGFGHKJKLMNQPQRSTWqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPKQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKtWN FJWWMPSQX JWMPS QVGR THG LCZY DQG")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "vJXLnrSY", "VjxlNRsy")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "abcdefghijklmnopqrstuxyabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZaROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZztABCDEFGHIJKLMNOPQWXYZ", "CBCDGFGHKJKLMNQPQRSTWXYCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzCrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzZTcbcdgfghkjklmnqpqwxyz")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "ABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTVPaOCduqGtlauaayUtVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtvpCqcDWQgTLCWCCYwTvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "WiTH", "wKth")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "WOOLGrsn", "wqqlgRSN")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "abcdefghBijklmnopqrstuvlazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzewxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "abcdefghijklmnoAabQwertyQwertyuiocAtOwNerSTANDArDMAGNOLiAspasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQSRSTUVWXYZ", "CBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQCcTqWnGRstcndcRdmcgnqlKcSPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqsrstwvwxyz")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUrVWXYZabcCdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwRvwxyzCBCcDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "abcdedogfghijklmnopqrstuvwxyzABCDEFabcdabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyzGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "ABCDEFGHIvJKLMNOPQRSabcdedogfghijklmnOopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyThe quick brown fox jumps iover the lazy dogABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZlaayTUVWXYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkVjklmnqpqrsCBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYtHG QWKCK BRQWN FQX JWMPS KQVGR THG LCZY DQGcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzLCCYtwvwxyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "avMAIBCDEFMGHhIJBMNOPxyzABCDEFWGHIJKLMNOPQRSTUVCWXYZ", "CVmckbcdgfmghHkjbmnqpXYZcbcdgfwghkjklmnqpqrstwvcwxyz")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "avbcdefghijklmnopqrstLMNOPQRSTUVWXYZ", "CVBCDGFGHKJKLMNQPQRSTlmnqpqrstwvwxyz")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabQcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBqCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyz")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "QwecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefgphijklmnopqrstuvwxyzsrtyuiopasDfghjklzXlcVbnm", "qWGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGPHKJKLMNQPQRSTWVWXYZSRTYWKQPCSdFGHJKLZxLCvBNM")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxuyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXWYZG")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAabThe", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcCBtHG")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "abcdefghijklmnopqrstuvwxyzABAabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuCDEFNOPQRSTUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWcdgfnqpqrstwvwxyz")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRmAabThe", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrMcCBtHG")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "AabThe quick brown fox juwmps over the lazy dogcdAefghijklmnopqrstuvwxyzABCDEUVWXYZu", "cCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDcGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzW")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "THE HeArT WiTH CompROmmise", "thg hGcRt wKth cQMPrqMMKSG")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "jabclajumpPQWAThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "JCBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "juTHabTcdedogfghijklmnopqrgstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLLMNOPQRSTUVWXCompROmiseYZEabcYdedogfgJKLMNOPQRVWXCompROmiseYdZmps", "JWthCBtCDGDQGFGHKJKLMNQPQRGSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkllmnqpqrstwvwxcQMPrqMKSGyzgCBCyDGDQGFGjklmnqpqrvwxcQMPrqMKSGyDzMPS")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "AAIBCDEFGHhIJMNOPoEIOABCDEFGHhIJKLMNOPQabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzu", "cckbcdgfghHkjmnqpQgkqcbcdgfghHkjklmnqpqCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZW")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "lazyAabThe quick brown fox jumps ovlajuumpszayjumpser the lazy dogcdefghijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZulazythee", "LCZYcCBtHG QWKCK BRQWN FQX JWMPS QVLCJWWMPSZCYJWMPSGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzWLCZYTHGG")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "ovqulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuioKzpasoDfghjklzXcVbnmebrownickr", "QVQWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQkZPCSQdFGHJKLZxCvBNMGBRQWNKCKR")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "AabcbcobVdefghijklmnopyPQRSTUV", "cCBCBCQBvDGFGHKJKLMNQPYpqrstwv")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "ABCcAtOwNerSTANDArDMAGNOLiAsDEFGHhcdefghijklmnjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZmsopqrstulvwxyz", "cbcCcTqWnGRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMSQPQRSTWLVWXYZ")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "zy", "ZY")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "lajuovQwertyuiopasDfghVbnmermpszayThe", "LCJWQVqWGRTYWKQPCSdFGHvBNMGRMPSZCYtHG")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmise", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSG")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "QwertyuiopasDfghjklzXcsVhbnm", "qWGRTYWKQPCSdFGHJKLZxCSvHBNM")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "lzayjumpsajumpsabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabQcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZzayThe", "LZCYJWMPSCJWMPSCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBqCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyzZCYtHG")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "jcuTHEabcdedogmfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JCWthgCBCDGDQGMFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "QwertyujgumpsiopasbDfsghklzXcVbnm", "qWGRTYWJGWMPSKQPCSBdFSGHKLZxCvBNM")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "abcdedogfgWiTHhijklmnopqrstguvwxyzABCDEFGHIJKLMNXOPQRSQwertMyabcdedogfgWiTHhijklmnopqrstuMNXOPQRSTUVWXCompROmiseYZlzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTGWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYCBCDGDQGFGwKthHKJKLMNQPQRSTWmnxqpqrstwvwxcQMPrqMKSGyzLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "tQwertyujgumpsiopasDfsghklzXcVbnabcfoxdEefghBijklmnopqrsdogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumpstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZm", "TqWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNCBCFQXDgGFGHbKJKLMNQPQRSDQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzM")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "THTE", "thtg")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "ABCcAtOwNerSTANDArDMAGNOLiAsDEFGHhcdefghijklmnjuTHEabcdestuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZmsopqrstulvwxyz", "cbcCcTqWnGRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNJWthgCBCDGSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMSQPQRSTWLVWXYZ")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "abcdefghijAklmnopqrstuvwxIyAEIOeiouzAbBCDEFGHIJKLUVWXYZ", "CBCDGFGHKJcKLMNQPQRSTWVWXkYcgkqGKQWZcBbcdgfghkjklwvwxyz")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "lazyAThethABCDEFGHhIJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyAEAabTheIOUaeiouze", "LCZYctHGTHcbcdgfghHkjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYcgcCBtHGkqwCGKQWZG")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTMAIBCDEFGHhIJMNOPUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstmckbcdgfghHkjmnqpwvwxcQMPrqMKSGyz")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "QwertyuiozpasoDfghjklzrXcoVbnm", "qWGRTYWKQZPCSQdFGHJKLZRxCQvBNM")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "juTHEabcdedogfghijklmnopqrKstuvwxyzABCDEFGHIsJKLMNOPQRSTUVWXCompROmiseYZmps", "JWthgCBCDGDQGFGHKJKLMNQPQRkSTWVWXYZcbcdgfghkSjklmnqpqrstwvwxcQMPrqMKSGyzMPS")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "abcdedogfghijklmnopqABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijQklmnopqrstuvwxyzCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBCDGDQGFGHKJKLMNQPQcbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJqKLMNQPQRSTWVWXYZcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "TheVPaOCduqGt", "tHGvpCqcDWQgT")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQFRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqfrstwvwxyzW")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "abcdefghijklmnopqrestuvwxyAEIOeiouzABuCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPQRGSTWVWXYcgkqGKQWZcbWcdgfghkjklwvwyz")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "jups", "JWPS")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "AabQwertyuiozpasoAEIOeiABabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasocDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcsdefghijklmnopqrstuvwxyzjklzXcVbnmThe", "cCBqWGRTYWKQZPCSQcgkqGKcbCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQCdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCSDGFGHKJKLMNQPQRSTWVWXYZJKLZxCvBNMtHG")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "RJMaIfKpK", "rjmCkFkPk")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzebrown", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGBRQWN")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "QwertyuiopasDfghjkljzXcsVhbnm", "qWGRTYWKQPCSdFGHJKLJZxCSvHBNM")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "lazyAabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLUMNOPQRSTUVWXYZuthABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMAabThexyze", "LCZYcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklwmnqpqrstwvwxyzWTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmcCBtHGXYZG")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "QATheohpasoDfghjklzXcVbnm", "qctHGQHPCSQdFGHJKLZxCvBNM")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "tQwertyujgumpsiopaabcdefghBijklmnopqrstuvlazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzewxyzABCDEFGHIJKLMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZabcfoxdEefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZVbnm", "TqWGRTYWJGWMPSKQPCCBCDGFGHbKJKLMNQPQRSTWVLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGWXYZcbcdgfghkjklmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyzCBCFQXDgGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzvBNM")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "ColazythABCDEFGHQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXWiTHlcVbnmZabcdefghijpasDfghjklzXlcVbnmhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempRtQwertyujgumpsipopasDfsghklzXcVbnmOmise", "cQLCZYTHcbcdgfghqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxwKthLCvBNMzCBCDGFGHKJPCSdFGHJKLZxLCvBNMHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrTqWGRTYWJGWMPSKPQPCSdFSGHKLZxCvBNMqMKSG")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "zzy", "ZZY")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "tQwertyujgumpsiopasDfsmghklzXcVbnm", "TqWGRTYWJGWMPSKQPCSdFSMGHKLZxCvBNM")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "abcdefghBijklmnopqrstuDMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWover", "CBCDGFGHbKJKLMNQPQRSTWdmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwQVGR")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijQklmnAIBCDEFGHhIJMNOnPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqNpQPQRSTWVWXYZ")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "EAoEEIOeioIu", "gcQggkqGKQkW")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "fghjkljzXcsVhbnm", "FGHJKLJZxCSvHBNM")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "zJQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXlcVbnm", "ZjqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxLCvBNM")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "QwertyuiozpasoAEIOeioCompROmiseuDfghjpROmise", "qWGRTYWKQZPCSQcgkqGKQcQMPrqMKSGWdFGHJPrqMKSG")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "AEIOUaeabcdefghijklmnopgqrstuvwxyAEIOeiouzABCDEYZiou", "cgkqwCGCBCDGFGHKJKLMNQPGQRSTWVWXYcgkqGKQWZcbcdgyzKQW")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "abcdabcdedogfgWiTHhijklmnopqrstuRvwxXyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrsVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWrVWXxYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSvwxcQMPrqMKSGyz")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "QwertyujlazyAThethABCDEFGHhIJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeumpsiopasDfghklzXcVbnm", "qWGRTYWJLCZYctHGTHcbcdgfghHkjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGWMPSKQPCSdFGHKLZxCvBNM")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "abTcdedogfghijklmnopqrstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDovQwertyuiopasDfghVbnmerEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXCompROmiseYZ", "CBtCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdQVqWGRTYWKQPCSdFGHvBNMGRgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "juTHabTcdedogfgheijklmnopqrgstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLLMNOPQRSTUVWXCompROmiseYZEabcYdedogfgJKLMNOPQRVWXCompROmiseYdZmps", "JWthCBtCDGDQGFGHGKJKLMNQPQRGSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkllmnqpqrstwvwxcQMPrqMKSGyzgCBCyDGDQGFGjklmnqpqrvwxcQMPrqMKSGyDzMPS")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "THabcdedogfghiabcdefghijklmnopqrestuvwxyAEIOeiouzABuCDEFGHIJKLUVWYZjkLlmnopQwertyuiopasDfghjkljzXcsVhbnmqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZE", "thCBCDGDQGFGHKCBCDGFGHKJKLMNQPQRGSTWVWXYcgkqGKQWZcbWcdgfghkjklwvwyzJKlLMNQPqWGRTYWKQPCSdFGHJKLJZxCSvHBNMQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzg")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "ColazythABCDEFGzHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmise", "cQLCZYTHcbcdgfgZhHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSG")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "AabcdefNghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZu", "cCBCDGFnGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzW")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "quick", "QWKCK")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "juwmpjs", "JWWMPJS")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "tQwertyujgumpsiopasDfsghklzXcVbnmAabThe", "TqWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNMcCBtHG")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuhABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeopqrstuvwxyzABCDEThe quick brown zy dogFGHIdJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGQPQRSTWVWXYZcbcdgtHG QWKCK BRQWN ZY DQGfghkDjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "CABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrabcdefvghijkmlmnopqrZstuvwxyzABCDEFTHEYZstuvwxyzompCompROmiseoROmHmise", "ccbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRCBCDGFVGHKJKMLMNQPQRzSTWVWXYZcbcdgfthgyzSTWVWXYZQMPcQMPrqMKSGQrqMhMKSG")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "QwertyujlazyAThethABCDEFGHhIfJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzeumpsiopasDfghklzXcVbnm", "qWGRTYWJLCZYctHGTHcbcdgfghHkFjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGWMPSKQPCSdFGHKLZxCvBNM")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabQcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZdoog", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBqCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyzDQQG")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "WrOOLGrsn", "wRqqlgRSN")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "ABCDEFGHIJjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsKLMNOPQRSTUVWXYYZabcdefghijQkDlmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSklmnqpqrstwvwxyyzCBCDGFGHKJqKdLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstucAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsvwxyzAuBCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSVWXYZcWbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "ABCDEFGHIJKLMNOPQThe", "cbcdgfghkjklmnqpqtHG")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "juTHabTcdedogfgheijklmnopqrgstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLLMNOPQRSTUVWXCompROmiseYZEabcYdedogQwertyujumplazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXComjuwmpsovQwertyuiopasDfghjklzXcVbnmerpROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzesiopasDfghklzXcVbnmfgJKLMNOPQRVWXComphROmiseYdZmps", "JWthCBtCDGDQGFGHGKJKLMNQPQRGSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzkllmnqpqrstwvwxcQMPrqMKSGyzgCBCyDGDQGqWGRTYWJWMPLCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMJWWMPSQVqWGRTYWKQPCSdFGHJKLZxCvBNMGRPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGSKQPCSdFGHKLZxCvBNMFGjklmnqpqrvwxcQMPHrqMKSGyDzMPS")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "ABCDEFGHIJKLMNOPQRSAEIOeioCompROmfiseuTdogABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZlaayTUVWXYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyuiopasDfghjklzXcVbnmTUVWXCompROjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsmiseYZzUtVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrscgkqGKQcQMPrqMFKSGWtDQGcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzLCCYtwvwxyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYWKQPCSdFGHJKLZxCvBNMtwvwxcQMPrqJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSMKSGyzZwTvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "juTHEabcdedogmfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiQseYZms", "JWthgCBCDGDQGMFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKqSGyzMS")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLAEIOeioCompROmiseuGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZOmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnm", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlcgkqGKQcQMPrqMKSGWgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNM")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "abcdefghabTcdedogfghijklmnopqrstuvwxyzABCDEFGHIJabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVIJKLMNOPQRSTUVWXYZuNOPQdogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzRSTUVWXYZ", "CBCDGFGHCBtCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvkjklmnqpqrstwvwxyzWnqpqDQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZrstwvwxyz")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "abcdedogfgWiTHhijklmnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompRQwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAabTheOmiseYZ", "CBCDGDQGFGwKthHKJKLMNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcCBtHGqMKSGyz")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "ColazythABCDEFGHQwecAtOwNerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYQwecAtOwONerSTANDArDMAGNquickOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijpasDfghjklzXWiTHlcVbnmZabcdefghijpasDfghjklzXlcVbnmhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempRtQwertyujgumpsipopasDfsghklzXcVbnmOmise", "cQLCZYTHcbcdgfghqWGCcTqWnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyqWGCcTqWqnGRstcndcRdmcgnQWKCKqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJPCSdFGHJKLZxwKthLCvBNMzCBCDGFGHKJPCSdFGHJKLZxLCvBNMHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrTqWGRTYWJGWMPSKPQPCSdFSGHKLZxCvBNMqMKSG")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "abcdedABCcAtOwNerSTANDArDMAGNOLiAsDEFGHhcdefghijklmnjuTHEabcdestuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiqulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYWZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuioKzpasoDfghjklzXcVbnmebrownicktulvwxyzogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyuiopasDXfghjklzXcVbnmmTUVWXCompROmiseYZ", "CBCDGDcbcCcTqWnGRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNJWthgCBCDGSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKQWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxywztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQkZPCSQdFGHJKLZxCvBNMGBRQWNKCKTWLVWXYZQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYWKQPCSdxFGHJKLZxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "juups", "JWWPS")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "lazyAabThe quick brown fox jumps ovlajuumpszayjumpser the lazy dogcdefghVPaOCqduqGtijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZulazythee", "LCZYcCBtHG QWKCK BRQWN FQX JWMPS QVLCJWWMPSZCYJWMPSGR THG LCZY DQGCDGFGHvpCqcQDWQgTKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzWLCZYTHGG")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "iw", "KW")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "AabcdefghijknlmnojpqrstuvwxyzABCDEFGWiTH", "cCBCDGFGHKJKNLMNQJPQRSTWVWXYZcbcdgfgwKth")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "AabcdefghijkabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZlmnojpqrstuivwxyzABCDEFGWiTH", "cCBCDGFGHKJKCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzLMNQJPQRSTWKVWXYZcbcdgfgwKth")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "abcdecAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThefghijAklmnopqrstuvwxyAEIOeiouzAbBCDEFGHIJKLUu", "CBCDGCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWZcBbcdgfghkjklwW")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefglmnAIBCDEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGLMNckbcdgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "lazythABCpDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstucAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNVPaOCduqGtOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcPdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnvpCqcDWQgTqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "AEAahbTheIOUaeiou", "cgcCHBtHGkqwCGKQW")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "jcuTHEabcdedoVWXCompROmiseYZms", "JCWthgCBCDGDQvwxcQMPrqMKSGyzMS")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "lajuovABabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuioColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmisepasDfghVbnmermpszayThe", "LCJWQVcbCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQcQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSGPCSdFGHvBNMGRMPSZCYtHG")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "QwertyujgumpsiopausDfsghklabcdedogfghijklmnopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyzABCLDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZcVbnm", "qWGRTYWJGWMPSKQPCWSdFSGHKLCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYZcbcldgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzCvBNM")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyz")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "lazythABCDEFGHhIJKLMNOPQRSabcdefghByijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUrVWXYZabcCdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbYKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwRvwxyzCBCcDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "juhijklmnopqrstuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JWHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "juTHEabcdedogmfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiOseYZms", "JWthgCBCDGDQGMFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKqSGyzMS")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "lazythoABCDEFGHhtuvwxyze", "LCZYTHQcbcdgfghHTWVWXYZG")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "QwertyuiopasDfghjklzXcVbfjuwmpsoxnm", "qWGRTYWKQPCSdFGHJKLZxCvBFJWWMPSQXNM")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyzPQRSTUVWXZYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqcbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZpqrstwvwxzyz")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "lajuovQwertyubiopasDfghVbnmermpszayThe", "LCJWQVqWGRTYWBKQPCSdFGHvBNMGRMPSZCYtHG")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "abcdefghijklmnopqrstuvwxyzABAabThe", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcCBtHG")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "abgcdefghijklmnopqrstuvwxyzABCDEUVWXYZ", "CBGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyz")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRYSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrystwvwxyzW")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "VaPaOCduqGtlauaay", "vCpCqcDWQgTLCWCCY")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "abcdefghijklmnopqrstuvwxyAEIOeioabccdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQCBCCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmyz")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "AabcdefghijkabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxAEIOUaeabcdefghijklmnopgqrstuvwxyAEIOeiouzABCDEYZiouyzABCDEFNOPQRSTUVWXYZlmnojpqrstuivwxyzABCDEFGWiTH", "cCBCDGFGHKJKCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXcgkqwCGCBCDGFGHKJKLMNQPGQRSTWVWXYcgkqGKQWZcbcdgyzKQWYZcbcdgfnqpqrstwvwxyzLMNQJPQRSTWKVWXYZcbcdgfgwKth")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "QwertyuiopasDfghjklzXcsVhhbnm", "qWGRTYWKQPCSdFGHJKLZxCSvHHBNM")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "abcdabcdedogfgWiTHhijklmnopqrstuRvwxXyzABCDEFGHIJKLMNABCDEFGHhcdefTheqrstulTHE HeArT WiTH No ColazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmisexyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrsVWXCompROmiseYZ", "CBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWrVWXxYZcbcdgfghkjklmncbcdgfghHCDGFtHGQRSTWLthg hGcRt wKth nQ cQLCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSGXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSvwxcQMPrqMKSGyz")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "ABCDEHeArTFGHIJKLMNOPQThe", "cbcdghGcRtfghkjklmnqpqtHG")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "WabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZCompROmmiseOLGrsn", "wCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyzcQMPrqMMKSGqlgRSN")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "QwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAXabThe", "qWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcxCBtHG")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "nQwertyuiozpasoDfghjklzXcVbnm", "NqWGRTYWKQZPCSQdFGHJKLZxCvBNM")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "jabclajumpPQWAThe quick brown fox jumps over lazythejuTHEabcdedogfghijPQRSTUVAabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZuWXCompROmiseYTHE lazy dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "JCBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHGJWthgCBCDGDQGFGHKJpqrstwvcCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzWwxcQMPrqMKSGythg LCZY DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "AEAaQwertyuiozpasoDfghjklzrXcVbnmbTheIOUaeiou", "cgcCqWGRTYWKQZPCSQdFGHJKLZRxCvBNMBtHGkqwCGKQW")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "abcdedogfghijklmnOopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyThe quick brown fox jumps over the lazy dogABCDEFGHIJKabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyzPQRSTUVWXZYZLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGcbcdgfghkjkCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqcbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZpqrstwvwxzyzlmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVCompROmiseYZZu", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvcQMPrqMKSGyzzW")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "ababcdefghijklmnopqrstuvwxyAEIOeioabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabQcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZWXCompROmiseYZuzABCDEFGHIJKLUVWXYZcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZ", "CBCBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBqCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzwxcQMPrqMKSGyzWZcbcdgfghkjklwvwxyzCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxzyz")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "avbcdefghijkdogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuCDEFNOPQRSTUVWXYZlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CVBCDGFGHKJKDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWcdgfnqpqrstwvwxyzLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "TTHTE", "tthtg")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "avbcdefghijLklmnopqrstLMNOPQRSTUVWXYZ", "CVBCDGFGHKJlKLMNQPQRSTlmnqpqrstwvwxyz")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "juAabAabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUWiTHwmps", "JWcCBcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwwKthWMPS")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "AabQwertyQwerAabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZutyuiopasoDfghjklzAabThe quick brown fox juwmps over the lazy dogcdAefghijklmnopqrstuvwxyzABCDEUVWXYZufghjklzXcVbnmTe", "cCBqWGRTYqWGRcCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWTYWKQPCSQdFGHJKLZcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDcGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWFGHJKLZxCvBNMtG")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "avbcmnopqrtstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "CVBCMNQPQRTSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "cAtOwNerSTANDArDMAGNOLABCDEFGHIJKLAabAabcdefghijcAtOwNerSTANDArDMAGNOLABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsklmnopqrstuvwxyzABCDjuTHEabcdedogfgJKLMNOPQRSTUVWXCompROmiseYZmpsEFGHIJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "CcTqWnGRstcndcRdmcgnqlcbcdgfghkjklcCBcCBCDGFGHKJCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKLMNQPQRSTWVWXYZcbcdJWthgCBCDGDQGFGjklmnqpqrstwvwxcQMPrqMKSGyzMPSgfghkjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "ovqulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABzXcVbnmebrownickr", "QVQWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbZxCvBNMGBRQWNKCKR")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "QwertyujumpsiopaseDfsghklzuXcVbbnm", "qWGRTYWJWMPSKQPCSGdFSGHKLZWxCvBBNM")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "ovQweThe quick brown fox jumps over lazyAabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZuthABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMAabThexyze lazy dogrtyuiopasDfghVbnmer", "QVqWGtHG QWKCK BRQWN FQX JWMPS QVGR LCZYcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzWTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmcCBtHGXYZG LCZY DQGRTYWKQPCSdFGHvBNMGR")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "cVobV", "CvQBv")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "mdKtQwertyujgumpsipopasDfsghklzXcVbnmj", "MDkTqWGRTYWJGWMPSKPQPCSdFSGHKLZxCvBNMJ")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "hJ", "Hj")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "QwertyuiopzasDfghjkljzXcsVhbnm", "qWGRTYWKQPZCSdFGHJKLJZxCSvHBNM")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "WOOLGrLsn", "wqqlgRlSN")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "QwertyuiopasDfghjklzXcVhbnmABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyz", "qWGRTYWKQPCSdFGHJKLZxCvHBNMcbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "AabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLaMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklCmnqpqrstwvwxyzW")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "AabcdefghijklmnoabcdefghijklmnopqrestuvwxyAEIOeiouzABuCDEFGHIJKLUVWYZpqrstuvwxyzABCDEBFGHIJjabgcdefghijklmnopqrstuvwxyzABCDEUVWXYZumpsKLMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQCBCDGFGHKJKLMNQPQRGSTWVWXYcgkqGKQWZcbWcdgfghkjklwvwyzPQRSTWVWXYZcbcdgbfghkjJCBGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWMPSklmnqpqrstwvwxyzW")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "dogcdefghijklmnopqrstuvwoxyzABCDEFGHIJKLMNOPQRSTUVWXYZulazythee", "DQGCDGFGHKJKLMNQPQRSTWVWQXYZcbcdgfghkjklmnqpqrstwvwxyzWLCZYTHGG")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "abcdefghijklmnopqrstuvwxyzABCDEUVWXYMAIBCDEFGHhIJBMNOPZ", "CBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxymckbcdgfghHkjbmnqpz")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "QwertyuiopasoDfghjklzXcVbnmVPaOCduqGt", "qWGRTYWKQPCSQdFGHJKLZxCvBNMvpCqcDWQgT")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "The quick brown fox jumps ovcer lazythABCDEFGHhIJKLMNOPQRSaThe quick brown fox jumps over lazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPabcdefghijklmnopqrstuvwxyAEIOeioabccdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMYZQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze lazy dogghBijklmnopqrstopqrstuvwxyze lazy dog", "tHG QWKCK BRQWN FQX JWMPS QVCGR LCZYTHcbcdgfghHkjklmnqpqrsCtHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpCBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQCBCCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmyzqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG LCZY DQGGHbKJKLMNQPQRSTQPQRSTWVWXYZG LCZY DQG")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "jabclajumpPQWAThe quick brown fox jumps over lazythe lazy dogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "JCBCLCJWMPpqwctHG QWKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "ovlsajuumpszayjumpser", "QVLSCJWWMPSZCYJWMPSGR")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "AabThe quick brown fox juwmps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNXYZu", "cCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxyzW")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "ovQweThe", "QVqWGtHG")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "AabQwertyuiozpasoAEIOeiABabcdefghijklmnoAabQweDrtyQwertyuiopasoDfghjklzXcVbnmuiozpasocDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZCDEFGHIJKLMNOPQRSAEIOeioCompReOmiseuTUVWXYZabcsdefghijklmnopqrstuvwxyzjklzXcVbnmThe", "cCBqWGRTYWKQZPCSQcgkqGKcbCBCDGFGHKJKLMNQcCBqWGdRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQCdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzcdgfghkjklmnqpqrscgkqGKQcQMPrGqMKSGWtwvwxyzCBCSDGFGHKJKLMNQPQRSTWVWXYZJKLZxCvBNMtHG")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "ABabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVfbnmTepqrstuvwxyzABCDEFNOPQRSTUVWXYZCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvFBNMtGPQRSTWVWXYZcbcdgfnqpqrstwvwxyzcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "dogcdAefghijklmnopqrstuvwxyzABCDEUVWXYZu", "DQGCDcGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzW")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "dogcdefghijklmnopqrstuvwxyzABCDEUVWXYZuCDEFNOPQRSTUVWXYZ", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgwvwxyzWcdgfnqpqrstwvwxyz")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "abcdefghijklmnopqstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZaROmisWOLGrsneYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZztABCDEFGHIJKLMNOPQWXYZ", "CBCDGFGHKJKLMNQPQSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzCrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzZTcbcdgfghkjklmnqpqwxyz")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "abcdefghijAklmnopqrstuvwxIyAEIOeiouzAbBCDEFGHjuTHEabcdedogfghijklmnopqrKstuvwxyzABCDEFGHIsJKLMNOPQRSTUVWXCompROmiseYZmpsIJKLUVWXYZ", "CBCDGFGHKJcKLMNQPQRSTWVWXkYcgkqGKQWZcBbcdgfghJWthgCBCDGDQGFGHKJKLMNQPQRkSTWVWXYZcbcdgfghkSjklmnqpqrstwvwxcQMPrqMKSGyzMPSkjklwvwxyz")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "ABCDEFGHIJKLMNOPQTABCcAtOwNerSTANDArDMAGNOLiAsDEFGHhcdefghijklmnjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEEFGHIJKLMNOPQRSTUVWXCompROmiseYZmsopqrstulvwxyze", "cbcdgfghkjklmnqpqtcbcCcTqWnGRstcndcRdmcgnqlKcSdgfghHCDGFGHKJKLMNJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnqpqrstwvwxcQMPrqMKSGyzMSQPQRSTWLVWXYZG")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "abcdefghijklmnopqrstuvwxyAEIOeiAabThe quick brown fox jumps ovezzyr the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNAabcdefghijklmnopqrstuvwxyzABCDEFGHIJjumpsKLMNOPQRSTUVOPQRSTouzABCDEFGHIJKLUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKcCBtHG QWKCK BRQWN FQX JWMPS QVGZZYR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmncCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjJWMPSklmnqpqrstwvqpqrstQWZcbcdgfghkjklwvwxyz")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "dogBCDEFGHhIJKLMNOPQRSTUVWXYZabcdefghijklmnopAoIEIOeiouZ", "DQGbcdgfghHkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPcQkgkqGKQWz")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "lajuumpszayjumabcdefghijklmnopqrstIuvwxyzABCDEFXGHIJWOLGrsnwKLMNOPQRSTUVWXYYZ", "LCJWWMPSZCYJWMCBCDGFGHKJKLMNQPQRSTkWVWXYZcbcdgfxghkjwqlgRSNWklmnqpqrstwvwxyyz")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "AAIBCDEFGHhIJMNOPoEIOeiQwertyujumplazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXComovQwertyuiopasDfghjklzXcVbnmerpROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzesiopasDfghklzXcVbnmou", "cckbcdgfghHkjmnqpQgkqGKqWGRTYWJWMPLCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMQVqWGRTYWKQPCSdFGHJKLZxCvBNMGRPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGSKQPCSdFGHKLZxCvBNMQW")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "abcdedogfghijklmnOopqrstuvwxyzABCDEFabcdefghijklmnoupqrstuvwxyThe quick brown fox jumps over the lazy dogABCDQwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNEFGHIJKLMNOPQRmAabTheEFGHIJKJKLMNOPQRSTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCBCDGFGHKJKLMNQWPQRSTWVWXYtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGcbcdqWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmngfghkjklmnqpqrMcCBtHGgfghkjkjklmnqpqrstwvwxcQMPrqMyKSGyz")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "AabcdefghijkabcdefghijklmnoAabQwertyQwertyuiopasoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxyzABCDEFNOPlaazQRSTUVWXYZlmnojpqrstuivwxyzABCDEFGWiTH", "cCBCDGFGHKJKCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXYZcbcdgfnqpLCCZqrstwvwxyzLMNQJPQRSTWKVWXYZcbcdgfgwKth")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "AabcdefghijkabcdefghijklmnoAabQwertyQwertyuiopaovQweThe quick brown fox jumps over lazyAabcdefghijklmnopqrstuvwxyzABCDEBFGHIJjumpsKLMNOPQRSTUVWXYZuthABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMAabThexyze lazy dogrtyuiopasDfghVbnmersoDfghjklzXcVbnmuiozpasoDfghjklzXcVbnmTepqrstuvwxAEIOUaeabcdefghijklmnopgqrstuvwxyAEIOeiouzABCDEYZiouyzABCDEFNOPQRSTUVWXYZlmnojpqrstuivwxyzABCDEFGWiTH", "cCBCDGFGHKJKCBCDGFGHKJKLMNQcCBqWGRTYqWGRTYWKQPCQVqWGtHG QWKCK BRQWN FQX JWMPS QVGR LCZYcCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgbfghkjJWMPSklmnqpqrstwvwxyzWTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmcCBtHGXYZG LCZY DQGRTYWKQPCSdFGHvBNMGRSQdFGHJKLZxCvBNMWKQZPCSQdFGHJKLZxCvBNMtGPQRSTWVWXcgkqwCGCBCDGFGHKJKLMNQPGQRSTWVWXYcgkqGKQWZcbcdgyzKQWYZcbcdgfnqpqrstwvwxyzLMNQJPQRSTWKVWXYZcbcdgfgwKth")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "abcdecAtOwNerSTANDArDMAQwertyuiopasDfghjklzXcVhbnmABCDEFGHIJKLMNOPQRSAEIOeioCompROmiseuTUVWXYZabcdefghijklmnopqrstuvwxyzGNOLABCDEFGHIJKLAabAabcdefghijklmnlazytAabThefghijAklmnopqrstuvwxyAEIOeiouDzAbBCDEFGHIJKLUVWXYZAoEIOeiou", "CBCDGCcTqWnGRstcndcRdmcqWGRTYWKQPCSdFGHJKLZxCvHBNMcbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKSGWtwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgnqlcbcdgfghkjklcCBcCBCDGFGHKJKLMNLCZYTcCBtHGFGHKJcKLMNQPQRSTWVWXYcgkqGKQWdZcBbcdgfghkjklwvwxyzcQgkqGKQW")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "ABCDEtFGHhIJKLMovezzyrRSabcdefghBijklmnopqrstuvwxyzABzCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYiZabcdefghijklmnopqrstuvwxyz", "cbcdgTfghHkjklmQVGZZYRrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbZcdgfghkjklmnqpqrstwvwxyztwvwxyKzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "ColazythABCDEFGzHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijnopqrstuvwxyzempROmise", "cQLCZYTHcbcdgfgZhHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJNQPQRSTWVWXYZGMPrqMKSG")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "AabQwertyQwerAabThe quick brown fox jumps over the lazy dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZutyuiopasoDfghjklzAabThe quick brown fox juwmps over the lazy dxyzfghjklzXcVbnmTe", "cCBqWGRTYqWGRcCBtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWTYWKQPCSQdFGHJKLZcCBtHG QWKCK BRQWN FQX JWWMPS QVGR THG LCZY DXYZFGHJKLZxCvBNMtG")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "tQwertyujgumpsiopasDfsghklzXcVbnabcfoxdEefghBijklmnopqrsdogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdeTHEabcdeabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZdogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZfghijklmnopqrstuvwxyzXYZumpstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZm", "TqWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNCBCFQXDgGFGHbKJKLMNQPQRSDQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGthgCBCDGCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzFGHKJKLMNQPQRSTWVWXYZxyzWMPSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzM")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "QwertyuiopasDfghjklzXcVihbnm", "qWGRTYWKQPCSdFGHJKLZxCvKHBNM")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDNEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdngfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "labcdabcdedogfgWiTHhijklmnopqrstuvwxXyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZROmisWOLGrsneYZefghijklmnopqrsVWXCompROmiseYZaaay", "LCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXxYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzrqMKSwqlgRSNGyzGFGHKJKLMNQPQRSvwxcQMPrqMKSGyzCCCY")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "lazyABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijQklmnAIBCDEFGHhIJMNOnPopqrstuvwxyzlazythee", "LCZYcbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqNpQPQRSTWVWXYZLCZYTHGG")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "avbcmnopqrtstuvwxyzABCDEFGHIJKLMNOPFQRSTUVWXYZ", "CVBCMNQPQRTSTWVWXYZcbcdgfghkjklmnqpfqrstwvwxyz")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "AThe quick lazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzebrown fox jumps over lazylazythee lazy dogBCDEFGHhIRJMaIfKpKJKLMNOPQRSTUVWXYZabscdefghijklmnopqrstuvwxyz", "ctHG QWKCK LCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGBRQWN FQX JWMPS QVGR LCZYLCZYTHGG LCZY DQGbcdgfghHkrjmCkFkPkjklmnqpqrstwvwxyzCBSCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "CompCmHmise", "cQMPcMhMKSG")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "abTcdedoOgfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZ", "CBtCDGDQqGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyz")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "vorver", "VQRVGR")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "abcdedogfghijklmnOopqrstuvwxyzABCDEFaTUVWXCompROmYiseYZ", "CBCDGDQGFGHKJKLMNqQPQRSTWVWXYZcbcdgfCtwvwxcQMPrqMyKSGyz")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "dogABCDEFGHIJKLMNOPQRSTUVWXYZGHIJKLMNOPQRSTUVWXCompROmYiseYZlaay", "DQGcbcdgfghkjklmnqpqrstwvwxyzghkjklmnqpqrstwvwxcQMPrqMyKSGyzLCCY")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "tQwertyujgumpsiopasDfsghklzXcVbnabcfoxdEefghBijklmnopqrsdogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdeTHEabcdeabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZdogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZfghijklmnopqrstuvwxyzXYZumpstuDvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZm", "TqWGRTYWJGWMPSKQPCSdFSGHKLZxCvBNCBCFQXDgGFGHbKJKLMNQPQRSDQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGthgCBCDGCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzFGHKJKLMNQPQRSTWVWXYZxyzWMPSTWdVWXYZcbcdgfghkjklmnqpqrstwvwxyzM")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "THE HeArT WiTH No QwertyuiozpasoAEIOeioCompROmiseuDfghjmise", "thg hGcRt wKth nQ qWGRTYWKQZPCSQcgkqGKQcQMPrqMKSGWdFGHJMKSG")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "AabcdefghijklmnopqrstuTHevwxyzABCDEBFGHIJjumpsKLaMNOPQRSTUVWXYZu", "cCBCDGFGHKJKLMNQPQRSTWthGVWXYZcbcdgbfghkjJWMPSklCmnqpqrstwvwxyzW")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "juwmpovqulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABzXcVbnmebrownickrs", "JWWMPQVQWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbZxCvBNMGBRQWNKCKRS")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "TabcdabcdedogfgWiTHhijklmnopqrstuRvwxXyzABCDEFGHIJKLMNABCDEFGHhcdefTheqrstulTHE", "tCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWrVWXxYZcbcdgfghkjklmncbcdgfghHCDGFtHGQRSTWLthg")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "tQwertyujgumavbcdefghijkdogcdeCDEUVWXYZuCDEFNOPQRSTUVWXYZlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZpsipopasDfsghklzXcVbnm", "TqWGRTYWJGWMCVBCDGFGHKJKDQGCDGcdgwvwxyzWcdgfnqpqrstwvwxyzLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzPSKPQPCSdFSGHKLZxCvBNM")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "juTHEabcdedogfghijklHIJKLMNvOPQRSTUVWXCompROmiseYZms", "JWthgCBCDGDQGFGHKJKLhkjklmnVqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "AabcdefghijklmnopqrstuvwxyzABCDEFGHIJjumpColazythABCDEFGzHhIJKLMiNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyzempROmisesKLMNOPQRSTUV", "cCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjJWMPcQLCZYTHcbcdgfgZhHkjklmKnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZGMPrqMKSGSklmnqpqrstwv")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "AEIAOovezzyreiou", "cgkcqQVGZZYRGKQW")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "jubcobVhijklmnopqrstuvwxyzABCDEEFGHIJKLMNOPQRUVWXCompROmiseYZms", "JWBCQBvHKJKLMNQPQRSTWVWXYZcbcdggfghkjklmnqpqrwvwxcQMPrqMKSGyzMS")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "dogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNXYZu", "DQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxyzW")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "THE HeArT WiTiH CompROmmise", "thg hGcRt wKtKh cQMPrqMMKSG")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "abcdedogfgWiTHhijklmnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompRQwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompRabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCnompROmAabTheOmiseYZ", "CBCDGDQGFGwKthHKJKLMNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcNQMPrqMcCBtHGqMKSGyz")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "abcdefghijklmnopqrstuvwxyAEIOeQwertyujgumpABCDEFGHIJKLMNOPQRSAEIOeioCompROmiXYZabcdefghijklmnopqrstuvwxyzsiopasDfsghklzXcVbnmiouzABCDEFGHIJKLUVWYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGqWGRTYWJGWMPcbcdgfghkjklmnqpqrscgkqGKQcQMPrqMKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSKQPCSdFSGHKLZxCvBNMKQWZcbcdgfghkjklwvwyz")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "abcdefghijklmnopqrstuvwxyAEIOeiouzABCDiEFGHIJKLUVWXYZ", "CBCDGFGHKJKLMNQPQRSTWVWXYcgkqGKQWZcbcdKgfghkjklwvwxyz")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "jcuTHEabcdedogmhijklmnopqrstuvwxyABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQklmnAIBCDEFGHhIJMNOPopqrstuvwxyzzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZms", "JCWthgCBCDGDQGMHKJKLMNQPQRSTWVWXYcbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKLMNckbcdgfghHkjmnqpQPQRSTWVWXYZZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMS")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "avMAIBCDEFMGHhIJBMNOPxyzABCDEFWGHIJKLMNOPQRSZ", "CVmckbcdgfmghHkjbmnqpXYZcbcdgfwghkjklmnqpqrsz")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "dogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "DQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "tQwertyujgumpsilaaycVbnmAabThe", "TqWGRTYWJGWMPSKLCCYCvBNMcCBtHG")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "zdJHQaSPD", "ZDjhqCspd")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "dogFGHIdJKLMNOPQRSTUWiTHMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzs", "DQGfghkDjklmnqpqrstwwKthmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZS")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "abcdefghBijklmnCopqrstabcdefghBijklmnopqrstuDMdogcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWoveruvwxyzABCDEFGHIJKLMNOPQRSTUVWXZYZ", "CBCDGFGHbKJKLMNcQPQRSTCBCDGFGHbKJKLMNQPQRSTWdmDQGCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwQVGRWVWXYZcbcdgfghkjklmnqpqrstwvwxzyz")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "dogBCDEFGHhIJabcnEopqrstuvwxyzABCDEFabcdedogfghijkLlmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmAiseYZGHIJKLMNOPQRSTUVWXCompROmiseYZKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzXYZumps", "DQGbcdgfghHkjCBCNgQPQRSTWVWXYZcbcdgfCBCDGDQGFGHKJKlLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMcKSGyzghkjklmnqpqrstwvwxcQMPrqMKSGyzklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZxyzWMPS")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "lzyjuqulazythABCDEFGHhIJKLMNOPQRSabcdefghBijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyzQwertyuiozpasoDfghjklzXcVbnmebrownickmps", "LZYJWQWLCZYTHcbcdgfghHkjklmnqpqrsCBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZqWGRTYWKQZPCSQdFGHJKLZxCvBNMGBRQWNKCKMPS")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "THeArThe q uick brown fox jumps over lazythe lazy dog", "thGcRtHG Q WKCK BRQWN FQX JWMPS QVGR LCZYTHG LCZY DQG")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "ABCDEFGHIJKLMNOPQRSTUVWXYYZabcdefghijQkDlmnAIBCDUEFGHhIJMNOPopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyyzCBCDGFGHKJqKdLMNckbcdwgfghHkjmnqpQPQRSTWVWXYZ")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "QwertyuioorverzpasoDfghjklzrXcVbnm", "qWGRTYWKQQRVGRZPCSQdFGHJKLZRxCvBNM")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "lazythABCDEFGHhIJKLMNjuTHEabcdedogfghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXCompROmiseYZmpsPQRSabcdefghBijklmnopqrstuvwxabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSabcdabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZTUVWXCompROmiseYZefghijklmnopqrstuvwxyzABCoverDEFGHIJKLMNOPQRSTUVWXCompROmiseYZQRSTUVWXYZTUVWXYZabcdefghijklmnopqrstuvwxyze", "LCZYTHcbcdgfghHkjklmnJWthgCBCDGDQGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzMPSpqrsCBCDGFGHbKJKLMNQPQRSTWVWXCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsCBCDCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrstwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyztwvwxcQMPrqMKSGyzGFGHKJKLMNQPQRSTWVWXYZcbcQVGRdgfghkjklmnqpqrstwvwxcQMPrqMKSGyzqrstwvwxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZG")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "abcdefghBijklmnopqrstuvwxyzABCDEFGHIJKHeArTghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZuNOPQRSTUVWXYZ", "CBCDGFGHbKJKLMNQPQRSTWVWXYZcbcdgfghkjkhGcRtGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzWnqpqrstwvwxyz")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "abclajumpPQWAThe", "CBCLCJWMPpqwctHG")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "WrOOsn", "wRqqSN")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "abcdefghBijklmnopqrstuDMdogcdefghijklabclajumpPQWAThemnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWover", "CBCDGFGHbKJKLMNQPQRSTWdmDQGCDGFGHKJKLCBCLCJWMPpqwctHGMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwQVGR")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "abcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQRSQwertMyabcdedogfgWiTHhijklmnopqrstuvwxyzABCDEFGHIJKLMNXOPQlazyAThethABCDEFGHhIJWOLGrsnKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTUVWXYZabcdefghijklmnopqrstuvwxyAEAabTheIOUaeiouzeRSTUVWXCompROmiseYZlzMXcVbnmmTUVWXCompROmiseYZ", "CBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqrsqWGRTmYCBCDGDQGFGwKthHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnxqpqLCZYctHGTHcbcdgfghHkjwqlgRSNklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYcgcCBtHGkqwCGKQWZGrstwvwxcQMPrqMKSGyzLZmxCvBNMMtwvwxcQMPrqMKSGyz")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "juTHEabcdedogfgJKLMNOPQRVWXCeompROmiseYdZmps", "JWthgCBCDGDQGFGjklmnqpqrvwxcGQMPrqMKSGyDzMPS")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "lazythABCDEFGHhIJKLMNOPQRSabcdSefghBijklmnopmqrstuvwxyzABCDEFGHIXYZTaUVWXYZabcdefghijklmnopqrstuvwxuyze", "LCZYTHcbcdgfghHkjklmnqpqrsCBCDsGFGHbKJKLMNQPMQRSTWVWXYZcbcdgfghkxyztCwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXWYZG")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "QwertyuiozpasoDfcAtOwNerSTANDArDMAGNOLABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzsghjklzXcVbnm", "qWGRTYWKQZPCSQdFCcTqWnGRstcndcRdmcgnqlcbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZSGHJKLZxCvBNM")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "QwertyuiopasofDfghjklzXcVbnm", "qWGRTYWKQPCSQFdFGHJKLZxCvBNM")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "t", "T")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "A", "c")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "aaeeiioouu", "CCGGKKQQWW")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "bcdEFG", "BCDgfg")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "abcde", "CBCDG")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "ABCDE", "cbcdg")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "yes", "YGS")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "THIS IS A MESSAGE", "thks ks c mgsscgg")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "BCDEFG", "bcdgfg")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "brown", "BRQWN")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "foox", "FQQX")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "WQwertyuiopasDfghjklzXcVbnmiTH", "wqWGRTYWKQPCSdFGHJKLZxCvBNMKth")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "WijumpsH", "wKJWMPSh")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "WQwertyuiopXasDfghjklzXcVbnmiTH", "wqWGRTYWKQPxCSdFGHJKLZxCvBNMKth")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "oQwertyuiopasDfghjklzXcVbnmver", "QqWGRTYWKQPCSdFGHJKLZxCvBNMVGR")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "foxCompROmise", "FQXcQMPrqMKSG")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRSTWVWXYZ")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "brobwn", "BRQBWN")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "HeArT", "hGcRt")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHisse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "fooox", "FQQQX")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "WQwertyuaiopXasDfghjklzXcVbnmiTH", "wqWGRTYWCKQPxCSdFGHJKLZxCvBNMKth")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "tt", "TT")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmis", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "THE HeArT WiTH No CompROmisttWQwerbnmiTH", "thg hGcRt wKth nQ cQMPrqMKSTTwqWGRBNMKth")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "tfox", "TFQX")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "quicCompROmWQwertyuiopXasDfghjklzXcVbnmiTHissekk", "QWKCcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKK")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "CompROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "jums", "JWMS")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "THE  HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "thg  hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "WQwertyuaiopXasDfghjklzXcVbnmQiTH", "wqWGRTYWCKQPxCSdFGHJKLZxCvBNMqKth")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabPcdefghijlazyklmnopqrfoxCompROmis", "cbcdgfghgkjklmnqpqrstwvwxyzCBpCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "WiH", "wKh")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "WQwertyuiopXasDfghjklzXcVbnmjiTH", "wqWGRTYWKQPxCSdFGHJKLZxCvBNMJKth")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "fTHTHEE WijumpsHrTisseox", "Fththgg wKJWMPShRtKSSGQX")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "jms", "JMS")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "CompROmWQwertyuiopXasDfghjklzXcVbnmiTHisse", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "WQwertyuaiopXasDfnghjklzXcVbnmiTH", "wqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKth")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "fTHTHEE Wijumpsseox", "Fththgg wKJWMPSSGQX")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "ABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmis", "cbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "browoQwertyuiopasDfghjklzXcVbnmvern", "BRQWQqWGRTYWKQPCSdFGHJKLZxCvBNMVGRN")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "THE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "ddog", "DDQG")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "WQwertyuaiopXasDfghjklzXcVbncmQiTH", "wqWGRTYWCKQPxCSdFGHJKLZxCvBNCMqKth")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "HeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrT", "hGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRt")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "fTHTHEE TWsijumpsHrTisseox", "Fththgg twSKJWMPShRtKSSGQX")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "WQwecrtyuiopasDfgohjklzXcVbnmiTH", "wqWGCRTYWKQPCSdFGQHJKLZxCvBNMKth")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "quiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopXasDfghjklzXcVbnmiTHissekk", "QWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKK")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "WQwertyuiopasDfghjklzXcVbnmioTH", "wqWGRTYWKQPCSdFGHJKLZxCvBNMKQth")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "WQwertyuaiopXasDfmghjklzXcVbnmiTH", "wqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKth")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "foooox", "FQQQQX")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "fTHTHEE TWsijumTHErTTisseox", "Fththgg twSKJWMthgRttKSSGQX")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "WiT", "wKt")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "WQwertyuiopasDfghojklzXcVbnmioTH", "wqWGRTYWKQPCSdFGHQJKLZxCvBNMKQth")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "fTHTHEE TWsijumpsHrTissreox", "Fththgg twSKJWMPShRtKSSRGQX")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmis", "wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrstwuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRSTWWVWXYZ")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "THE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHisse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSG")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "Wijumpsseox", "wKJWMPSSGQX")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "WQwertyuiopasDfghojklzXcVoTH", "wqWGRTYWKQPCSdFGHQJKLZxCvQth")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmis", "wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKS")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "browoQwertyuiopasDfvghjklzXcVbnmvern", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvBNMVGRN")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "ABCDEFGHGIJKLMNOPQfTHTHEE", "cbcdgfghgkjklmnqpqFththgg")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "WijumCompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnmiTHissepsH", "wKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNMKthKSSGPSh")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "HTHWiTH", "hthwKth")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "CompROmWQwertyuiopDXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPdxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "TfTHTHEE TWsijumpsHrTisseox", "tFththgg twSKJWMPShRtKSSGQX")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "WQwertyuiopasDfghjklzXcVbnmiDoTH", "wqWGRTYWKQPCSdFGHJKLZxCvBNMKdQth")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "WQwertyuioWQwertuaiopXasDfghjklzXcVbnmiTHpasDfghjklzXcVbnmioTH", "wqWGRTYWKQwqWGRTWCKQPxCSdFGHJKLZxCvBNMKthPCSdFGHJKLZxCvBNMKQth")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "CompnROmWQwertyuiopXasDfghjklzXcVbnmiTHisse", "cQMPNrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "fTHTHEE TWsijumTHErTTisseoxfoo", "Fththgg twSKJWMthgRttKSSGQXFQQ")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "ddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisog", "DDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQG")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "TWsijumTHErTTisseox", "twSKJWMthgRttKSSGQX")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "WQwertyuiopasDfghjklzXcVbnmioTHABCDEFGHGIJKLMNOPQRSTUVWXYZabPcdefghijlazyklmnopqrfoxCompROmis", "wqWGRTYWKQPCSdFGHJKLZxCvBNMKQthcbcdgfghgkjklmnqpqrstwvwxyzCBpCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "TWsijumTHErTTisseoxfoo", "twSKJWMthgRttKSSGQXFQQ")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "WQwertyuiopasDfghjklzXcVbnmiWQwertyuiopasDfghjklzXcVbnmiTHDoTHCokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "wqWGRTYWKQPCSdFGHJKLZxCvBNMKwqWGRTYWKQPCSdFGHJKLZxCvBNMKthdQthcQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "jumpfoox", "JWMPFQQX")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "WQwertyuiopXTHE HeArT WiTH No CompROmiseasDfghjklzXcVbnmjiTH", "wqWGRTYWKQPxthg hGcRt wKth nQ cQMPrqMKSGCSdFGHJKLZxCvBNMJKth")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "browoQwertyuiopasDfvghjklzXcVWijumpsHrTisseox", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvwKJWMPShRtKSSGQX")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "THE HeArT jumpfooxWiTH No CompROmisttWQwerbnmiTH", "thg hGcRt JWMPFQQXwKth nQ cQMPrqMKSTTwqWGRBNMKth")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "WQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisertyuiopasDfghojklzXcVoTH", "wqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSGRTYWKQPCSdFGHQJKLZxCvQth")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "ThHeArT", "tHhGcRt")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "Wi", "wK")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "QwertyuiopasDfghjklzXcThe quick brown fox jumps over the lazy dogVbnm", "qWGRTYWKQPCSdFGHJKLZxCtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGvBNM")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "CompROmisttWQwerbnmiTH", "cQMPrqMKSTTwqWGRBNMKth")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "fTHTHEE WijumWpsHrTisseox", "Fththgg wKJWMwPShRtKSSGQX")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "WijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopqrfoxCompROmis", "wKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "fTHTHEEE WijumWpsHrTisseox", "Fththggg wKJWMwPShRtKSSGQX")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "WQwertyuaioTWsijumpsHrTisseoxpXasDfmghjklzXcVbnmiTH", "wqWGRTYWCKQtwSKJWMPShRtKSSGQXPxCSdFMGHJKLZxCvBNMKth")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "brob", "BRQB")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "WWiT", "wwKt")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "THE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnfoxCompROmisemiTHisse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNFQXcQMPrqMKSGMKthKSSG")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "HTHWiTTH", "hthwKtth")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "WQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTH", "wqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKth")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "The quick brHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTown fox jumps over the lazy dog", "tHG QWKCK BRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWN FQX JWMPS QVGR THG LCZY DQG")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "WijumWpsHrTisseox", "wKJWMwPShRtKSSGQX")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "TThe", "ttHG")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "HArT", "hcRt")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "bbrowoQwertyuiopasDfghjklzXcVbnmvern", "BBRQWQqWGRTYWKQPCSdFGHJKLZxCvBNMVGRN")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "TWsfooxoxfoo", "twSFQQXQXFQQ")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "fTHTHEE TWsijumpTissreox", "Fththgg twSKJWMPtKSSRGQX")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "WQwABCDEFGHGIJKLMNOPQRSTYUVWXYZabcdefghijlazyklmnopqrfoxCompROmisertyuiopasDfghojklzXcVoTH", "wqWcbcdgfghgkjklmnqpqrstywvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSGRTYWKQPCSdFGHQJKLZxCvQth")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "WQwertyuiopXWQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHasDfghjklzXcVbnmiTH", "wqWGRTYWKQPxwqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthCSdFGHJKLZxCvBNMKth")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "bWQwecrtyuiopasDfgohjklzXcVbnmiTHrob", "BwqWGCRTYWKQPCSdFGQHJKLZxCvBNMKthRQB")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "The quick brHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTown fox jumps over the lazy doTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHisseg", "tHG QWKCK BRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWN FQX JWMPS QVGR THG LCZY DQthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSGG")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "CompROmWQwertyuiopXasDfghjklzXcTHise", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCthKSG")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "bbrob", "BBRQB")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "DWQwertyuiopasDfghejklzXcVbnmiDoTH", "dwqWGRTYWKQPCSdFGHGJKLZxCvBNMKdQth")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "fTHTHEE TWsijumTHABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzErTTisseox", "Fththgg twSKJWMthcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQX")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "juWQwertyuaiopXasDfnghjklzXcVbnmiTHms", "JWwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthMS")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "QwertyuiopasDfghjklzXcThe", "qWGRTYWKQPCSdFGHJKLZxCtHG")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmWijumCompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnmiTHissepsHiTHisse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNMKthKSSGPShKthKSSG")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "cAtOwNerSTANSDArDMAGNOLiAs", "CcTqWnGRstcnsdcRdmcgnqlKcS")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "THE HeArT WiTH Nko CompROmWQwertyuiopXasDfgihjklzXcVbnmiTHise", "thg hGcRt wKth nKQ cQMPrqMwqWGRTYWKQPxCSdFGKHJKLZxCvBNMKthKSG")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "THE HeArT WiTH No  CompROmWQwertyuiopXasDfghjklzXcVbnmiTHisse", "thg hGcRt wKth nQ  cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmqnopqrfoxCompROmis", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMQNQPQRFQXcQMPrqMKS")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "WWddogiT", "wwDDQGKt")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "WijumpsseoxRSTTUVWXYZabcdefCghijlazyklmnopqrfoxCompROmis", "wKJWMPSSGQXrsttwvwxyzCBCDGFcGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "THE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiT", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKt")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "WWijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisTH", "wwKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSth")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefgWQwertyuiopasDfghjklzXcVbnmiTHhijlazyklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthHKJLCZYKLMNQPQRSTWVWXYZ")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "THE HeA rT WiTH No  CompROmWQwertyuiopXasDfghjklzXcVbnmiTHdoTHEisse", "thg hGc Rt wKth nQ  cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthDQthgKSSG")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "bbrowoQwerfTHTHEE WijumpsseoxtyuiopasDfghjklzXcVbnmvern", "BBRQWQqWGRFththgg wKJWMPSSGQXTYWKQPCSdFGHJKLZxCvBNMVGRN")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "QwertyuiopasDfghjklzXcThe quick brown fox jumps over HTHWiTHtheh lazy dogVbnm", "qWGRTYWKQPCSdFGHJKLZxCtHG QWKCK BRQWN FQX JWMPS QVGR hthwKthTHGH LCZY DQGvBNM")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "fTHTHEE TWsijumTHErTTisHeAfooxfooxseox", "Fththgg twSKJWMthgRttKShGcFQQXFQQXSGQX")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "WijumWpsHrTsisseox", "wKJWMwPShRtSKSSGQX")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "WijumWpsHrTWsfooxoxfooTsisseox", "wKJWMwPShRtwSFQQXQXFQQtSKSSGQX")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "THE HeArT WiTH No ComWWiTpROWQwertyuiopasDfghojklzXcVoTHmWQwertyuiopXasDfghjklzXcVbnmiTHise", "thg hGcRt wKth nQ cQMwwKtPrqwqWGRTYWKQPCSdFGHQJKLZxCvQthMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "WWijumpsseoxRSTTUVWXYZabcdefisTH", "wwKJWMPSSGQXrsttwvwxyzCBCDGFKSth")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "jCompROmWQwertyuiopXasDfghjklzXcVbnmiTHdoTHEissems", "JcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthDQthgKSSGMS")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "bbrobWQwertyuiopXasDfghjklzXcVbnmiTH", "BBRQBwqWGRTYWKQPxCSdFGHJKLZxCvBNMKth")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "jumThHeArTs", "JWMtHhGcRtS")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "THE  HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiquickTHise", "thg  hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKQWKCKthKSG")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "HrT", "hRt")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "jumhThHeArTs", "JWMHtHhGcRtS")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "browoQwertyuiopasDfvghjklzXcVbnmvrern", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvBNMVRGRN")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "bbrowoQwerfTHTHEE WijumpsseoxtyuiopaTsDfghjklzXcVbnmvern", "BBRQWQqWGRFththgg wKJWMPSSGQXTYWKQPCtSdFGHJKLZxCvBNMVGRN")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "WQwertyuiopXasDfghjkklzXcVbnmaiTH", "wqWGRTYWKQPxCSdFGHJKKLZxCvBNMCKth")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "CompROmWQwertyuiopDXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmimsiTHise", "cQMPrqMwqWGRTYWKQPdxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKMSKthKSG")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "AEIOeUaeiou", "cgkqGwCGKQW")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "jumpms", "JWMPMS")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "browoQwertyuiopasDfvghjklzXcVWijusmpsHrTisseox", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvwKJWSMPShRtKSSGQX")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSG")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "CompROmWQwertyuiopXasDWQwecrtyuiopasDfgohjklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTYWKQPxCSdwqWGCRTYWKQPCSdFGQHJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijumCompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnbrHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTownmiTHissepsHiTHisse", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNBRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWNMKthKSSGPShKthKSSG")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "CompROmWQwCompROmWQwertyuiopXasDfghjklzXseertyuiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "fTHTWQwertyuiopXasDfghjklzXcVbnmjiTHHEE TWsijumpsHrTissreox", "FthtwqWGRTYWKQPxCSdFGHJKLZxCvBNMJKthhgg twSKJWMPShRtKSSRGQX")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "WTHE  HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiquickTHiseQwertyuaiopXasDfmghjklzXcVbnmiTH", "wthg  hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKQWKCKthKSGqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKth")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "HTiHWiTH", "htKhwKth")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "WWddogi", "wwDDQGK")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisertyuiopasDfghojklzXcVoTHob", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSGRTYWKQPCSdFGHQJKLZxCvQthQB")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "CompROmWQwertyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "DWQTfTHTHEEghejklzXcVbnmiDoTH", "dwqtFththggGHGJKLZxCvBNMKdQth")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "browwn", "BRQWWN")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "NNjCompROmWQwertyuiopXasDfghjklzXcVbnmiTHdoTHEissems", "nnJcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthDQthgKSSGMS")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "QweTWsfooxoxfoortyuiopasDfghjklzXcVbnm", "qWGtwSFQQXQXFQQRTYWKQPCSdFGHJKLZxCvBNM")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "THE HeArT WiTHDWQTfTHTHEEghejklzXcVbnmiDoTH No CommpROmisttWQwerbnmiTH", "thg hGcRt wKthdwqtFththggGHGJKLZxCvBNMKdQth nQ cQMMPrqMKSTTwqWGRBNMKth")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "juumpms", "JWWMPMS")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "WQweciopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTH", "wqWGCKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKth")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "WQwertyuiopXWQwecrtyuiopasDfgohXjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHasDfghjklzXcVbnmiTH", "wqWGRTYWKQPxwqWGCRTYWKQPCSdFGQHxJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthCSdFGHJKLZxCvBNMKth")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "THE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisise", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSG")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "CompROmWQwertyuiopXasDfgihjklzXcVbnmiTHise", "cQMPrqMwqWGRTYWKQPxCSdFGKHJKLZxCvBNMKthKSG")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "jCompROmWABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrstwuvwxyz", "JcQMPrqMwcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRSTWWVWXYZ")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "fTHTHEE", "Fththgg")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijumCeompROmWQwertyuiopXasDTWsijuThHeArTmWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnbrHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTownmiTHissepsHiTHisse", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMcGQMPrqMwqWGRTYWKQPxCSdtwSKJWtHhGcRtMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNBRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWNMKthKSSGPShKthKSSG")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "browoQwWQwertyuiopXWQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHasDfghjklzXcVbnmiTHertyuiopasDfzvghjklzXcVbnmvrern", "BRQWQqWwqWGRTYWKQPxwqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthCSdFGHJKLZxCvBNMKthGRTYWKQPCSdFZVGHJKLZxCvBNMVRGRN")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "HeAWQwTHE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseertyuaiopXasDfnghjklzXcVbnmiTHrT", "hGcwqWthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRt")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "WijumpsseoxRSTTUVWXYZabcdefCghijolazyklmnopqrfoxCompROmis", "wKJWMPSSGQXrsttwvwxyzCBCDGFcGHKJQLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "WijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopqrfoxCompROis", "wKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqKS")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "fTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreox", "Fththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQX")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "jmms", "JMMS")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "THE HeA se", "thg hGc SG")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "WijumpsseoxRSTUVpmqrfoxCompROmis", "wKJWMPSSGQXrstwvPMQRFQXcQMPrqMKS")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "The quick brHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTown fox jumps over the lazy doTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklOzXcVbnmiTHisseg", "tHG QWKCK BRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWN FQX JWMPS QVGR THG LCZY DQthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLqZxCvBNMKthKSSGG")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "WijumpsHrTisseox", "wKJWMPShRtKSSGQX")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "THE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseox", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQX")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "jmmWQwertyuiopasDfghojklzXcVbnmioTH", "JMMwqWGRTYWKQPCSdFGHQJKLZxCvBNMKQth")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "CompROmWQwertDWQwertyuiopasDfghejklzXcVbnmiDoTHyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCvBNMKdQthYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "odog", "QDQG")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijulmpsseoxRSTUVWXYZabcdefghijcAtOwNerSTANDArDMAGNOLiAslazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWLMPSSGQXrstwvwxyzCBCDGFGHKJCcTqWnGRstcndcRdmcgnqlKcSLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "THE HeArT WiTH No CokmpROmWQwertyuiopXasDfgse", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGSG")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "ovoer", "QVQGR")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "TWiT", "twKt")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "juumpm", "JWWMPM")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "THE HeArT WiTH No CokmpROmWQwertyuiofooxpXasDfgse", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQFQQXPxCSdFGSG")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "CompROmWQwertyufTHTHEE WijumpsHrTisseoxiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWFththgg wKJWMPShRtKSSGQXKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "CompROmWQwertyuiopXasjuWQwertyuaiopXasDfnghjklzXcVbnmiTHmsDfghjklzXcTHise", "cQMPrqMwqWGRTYWKQPxCSJWwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthMSdFGHJKLZxCthKSG")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "TWsijrTTisseoxfoo", "twSKJRttKSSGQXFQQ")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "browoQwWQwertyuiopXWQwecrtCompROmWQwCompROmWQwertyuiopXasDfghjklzXseertyuiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHiseHasDfghjklzXcVbnmiTHertyuiopasDfzvghjklzXcVbnmvrern", "BRQWQqWwqWGRTYWKQPxwqWGCRTcQMPrqMwqWcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSGhCSdFGHJKLZxCvBNMKthGRTYWKQPCSdFZVGHJKLZxCvBNMVRGRN")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "WijuABCDEFGHGIJKLMNOPQfTHTHEEp", "wKJWcbcdgfghgkjklmnqpqFththggP")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "HeAWQwTHE", "hGcwqWthg")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "dogVbnm", "DQGvBNM")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "CompROmWQwertyuiopDXasDfglhjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPdxCSdFGLHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnoqrfoxCompROomisertyuiopasDfghojklzXcVoTHob", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQQRFQXcQMPrqQMKSGRTYWKQPCSdFGHQJKLZxCvQthQB")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "CompROmWQwertDWQwertyuiropasDfghejklzXcVbnmiDoTHyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKRQPCSdFGHGJKLZxCvBNMKdQthYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "CompRfTHTHEE WijumpsHrTissejmmWQwertyuiopasDfghojklzXcVbnmioTHoxe", "cQMPrFththgg wKJWMPShRtKSSGJMMwqWGRTYWKQPCSdFGHQJKLZxCvBNMKQthQXG")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnoqrfoxCompROomisertyuiopazXcVoTHob", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQQRFQXcQMPrqQMKSGRTYWKQPCZxCvQthQB")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "TWsijumTHErTxTisseoxfoo", "twSKJWMthgRtXtKSSGQXFQQ")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijulmpsseoxRSTUVWXYZabcdefghijcAtOwNerSTANDArDMAGNOLiAslazyklmnopmqrfoxCompROmisiTHiseWQwertyuiopasDfghjklzXcVbnmiTH", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWLMPSSGQXrstwvwxyzCBCDGFGHKJCcTqWnGRstcndcRdmcgnqlKcSLCZYKLMNQPMQRFQXcQMPrqMKSKthKSGwqWGRTYWKQPCSdFGHJKLZxCvBNMKth")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "fTHTHEE TCompROmWQwertyuiopXasDfghjklzXcVbnmiTHiseWsijumTHErTTisHeAfooxfooxseox", "Fththgg tcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSGwSKJWMthgRttKShGcFQQXFQQXSGQX")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "NfTHTHEE TWsijumpTissreoxo", "nFththgg twSKJWMPtKSSRGQXQ")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiT", "cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKt")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "rT", "Rt")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "n", "N")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "fTHTHEE TWsijumpTisfTHTHEEE WijumWpsHrTisseoxsreox", "Fththgg twSKJWMPtKSFththggg wKJWMwPShRtKSSGQXSRGQX")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "fTHTHECompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklszXcVbnmiTHisseE TCompROmWQwertyuiopXasDfghjklzXcVbnmiTHiseHArTWsijumTHErTTisHeAfooxfooxseox", "FththgcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLSZxCvBNMKthKSSGg tcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSGhcRtwSKJWMthgRttKShGcFQQXFQQXSGQX")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "AEIAOUUaeiou", "cgkcqwwCGKQW")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "CompROmWQwertyuiopXasDfghjWQwertyuaiopXasDfnghjklzXcVbnmiTHklzXcVbnmWijumpsseoxRSTUVWXYZabcdefmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPxCSdFGHJwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "WijumpsseoxRSTUVWXYZabcdefghiCompROmis", "wKJWMPSSGQXrstwvwxyzCBCDGFGHKcQMPrqMKS")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "HeAeserT", "hGcGSGRt")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "quiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyXuiopXasDfghjklzXcVbnmiTHissekk", "QWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYxWKQPxCSdFGHJKLZxCvBNMKthKSSGKK")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "oQwertyuiopasDfghjklszXcVbnmver", "QqWGRTYWKQPCSdFGHJKLSZxCvBNMVGR")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "WQwertyuiopXasDfghjkkabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZlzXcVbnmaiTH", "wqWGRTYWKQPxCSdFGHJKKCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyzLZxCvBNMCKth")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "THE HeA rT WiTH No  CompROmWQwertyuiopXasDfghjklzXcVbnmiTHdoTTHEisse", "thg hGc Rt wKth nQ  cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthDQtthgKSSG")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "jumpfoWQwertyuaiopXasDfmghjklzXcVbnmiTH", "JWMPFQwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKth")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "WQwertyyuiopXasDfghjklzXcVbnmjiTH", "wqWGRTYYWKQPxCSdFGHJKLZxCvBNMJKth")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijumCeompROmWQwertyuiopXasDTWsijuThHeArTmWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnbrHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTownmiThe quick brown fox jumps over the lazy dogTHissepsHiTHisse", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMcGQMPrqMwqWGRTYWKQPxCSdtwSKJWtHhGcRtMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNBRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWNMKtHG QWKCK BRQWN FQX JWMPS QVGR THG LCZY DQGthKSSGPShKthKSSG")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "WWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogi", "wwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGK")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "The quick brHeAWQwertyuaiopXasDfnghjklzXcVbnmiTHrTown fox jumps over the lazy docTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHisseg", "tHG QWKCK BRhGcwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtQWN FQX JWMPS QVGR THG LCZY DQCthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSGG")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "WijumWpsHrTWbrowoQwertyuiopasDfvghjklzXcVbnmvrernTsisseox", "wKJWMwPShRtwBRQWQqWGRTYWKQPCSdFVGHJKLZxCvBNMVRGRNtSKSSGQX")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "CokmpROmWQwertyuiofooxpXasDfgse", "cQKMPrqMwqWGRTYWKQFQQXPxCSdFGSG")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "WQwertyuiopasDfjumpsghjklzXcVbnmiTH", "wqWGRTYWKQPCSdFJWMPSGHJKLZxCvBNMKth")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "THHHE", "thhhg")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "WeQwertyyuiopXasDfghjklzXcVbnmjiTH", "wGqWGRTYYWKQPxCSdFGHJKLZxCvBNMJKth")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "CompnROmWQwertyuinopXasDfghjklzXcVbnmiTHisse", "cQMPNrqMwqWGRTYWKNQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "WTHE", "wthg")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "TfTHTHEE TWsijumpsHrTisox", "tFththgg twSKJWMPShRtKSQX")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklXse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLxSG")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "WQwertyuiopABCDEFGHGIJKLMNOPQfTHTHEEasDfghjklzXcVbnmioTH", "wqWGRTYWKQPcbcdgfghgkjklmnqpqFththggCSdFGHJKLZxCvBNMKQth")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "TWsijumpTisfTHTHEEEn", "twSKJWMPtKSFththgggN")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "WQwertyyuiopXasDfghjklzXCompROmWQwCompROmWQwertyuiopXasDfghjklzXseertyuiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHisecVbnmjiTH", "wqWGRTYYWKQPxCSdFGHJKLZxcQMPrqMwqWcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSGCvBNMJKth")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "QwertyuiopasDTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTfghjklzXcThe quick brown fox jumps over HTHWiTHtheh lazy dogVbnm", "qWGRTYWKQPCSdthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKtFGHJKLZxCtHG QWKCK BRQWN FQX JWMPS QVGR hthwKthTHGH LCZY DQGvBNM")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "WiTHDWQTfTHTHEEghejklzXcVbnmiDoTH", "wKthdwqtFththggGHGJKLZxCvBNMKdQth")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "browoQwWQwertyuiopXWQwecrtCompROmWQwCompROmWQwertyuiopXasDfghjklzXseertyuiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZfTHTHEE WijumWpsHrTisseoxzvghjklzXcVbnmvrern", "BRQWQqWwqWGRTYWKQPxwqWGCRTcQMPrqMwqWcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzFththgg wKJWMwPShRtKSSGQXZVGHJKLZxCvBNMVRGRN")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "CompROmWQwertDWQwertyuiopasDfghejklzXcWWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogiVbnmiDoTHyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCwwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGKvBNMKdQthYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "ABCDEFGHGIJKLMNOPQRSTUWQwertyuaiopXasDfghjklzXcVbnmQiTHVWXYZabcdefghijlazyklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwwqWGRTYWCKQPxCSdFGHJKLZxCvBNMqKthvwxyzCBCDGFGHKJLCZYKLMNQPQRSTWVWXYZ")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "CompROmWQwertyuiopDXasDfghjklzXcVbnmWijumpssWWddogiTzyklmnopmqrfoxCompROmisiTHise", "cQMPrqMwqWGRTYWKQPdxCSdFGHJKLZxCvBNMwKJWMPSSwwDDQGKtZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "The quick brHeAWQwertyuabnmiTHTHErTTisseoxfghjklOzXcVbnmiTHisseg", "tHG QWKCK BRhGcwqWGRTYWCBNMKththgRttKSSGQXFGHJKLqZxCvBNMKthKSSGG")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "RWQwertyuiopXWQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHaosDfghjklzXcVbnmiTH", "rwqWGRTYWKQPxwqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthCQSdFGHJKLZxCvBNMKth")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "NfTHTHEE TWsijumpWQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHTissreoxo", "nFththgg twSKJWMPwqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthtKSSRGQXQ")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "THE HeArT browoQwertyuiopasDfghjklzXcVbnmvernWiTH No CokmpROmWQwertyuiopXasDfgse", "thg hGcRt BRQWQqWGRTYWKQPCSdFGHJKLZxCvBNMVGRNwKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGSG")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "THE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIeJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseox", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkGjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQX")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "juWQwertyuaiopXasDfnghjklzXcVbnmiHms", "JWwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKhMS")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "fTHTHEE TWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseox", "Fththgg twSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQX")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "WTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnfoxCompROmisemiTHisseiT", "wthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNFQXcQMPrqMKSGMKthKSSGKt")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "CompROmisebrWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnoqrfoxCompROomisertyuiopasDfghojklzXcVoTHob", "cQMPrqMKSGBRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQQRFQXcQMPrqQMKSGRTYWKQPCSdFGHQJKLZxCvQthQB")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "TfTdogVbnmHTHEE TWsijumpsHrTisseox", "tFtDQGvBNMhthgg twSKJWMPShRtKSSGQX")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "WijuABCDEFGHGIHTHWiTHthehJKLMNOPQfTHTHEEp", "wKJWcbcdgfghgkhthwKthTHGHjklmnqpqFththggP")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "THfTHTHEE TWsijumpTisfTHTHEEE WijumWpsHrTisseoxsreoxE HeA se", "thFththgg twSKJWMPtKSFththggg wKJWMwPShRtKSSGQXSRGQXg hGc SG")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "fooo", "FQQQ")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "WQwetrtyuiopasDfghjklzXcVbnmiTH", "wqWGTRTYWKQPCSdFGHJKLZxCvBNMKth")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "ComWWiTpROWQwertyuiopasDfghojklzXcVoTHmWQwertyuiopXasDfghjklzXcVbnmiTHise", "cQMwwKtPrqwqWGRTYWKQPCSdFGHQJKLZxCvQthMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "ffTHTHEE TWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopoQwertyuiopasDfghjklszXcVbnmverXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseoxTHTHEE WijumWpsHrTisseox", "FFththgg twSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPQqWGRTYWKQPCSdFGHJKLSZxCvBNMVGRxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQXththgg wKJWMwPShRtKSSGQX")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "WijumWfpsHrTWsfooxoxfooTsisseox", "wKJWMwFPShRtwSFQQXQXFQQtSKSSGQX")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "THE HeArT WiTH No CompROmWQwetyuiopXasDfghjklXse", "thg hGcRt wKth nQ cQMPrqMwqWGTYWKQPxCSdFGHJKLxSG")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabzcdefghijlazyklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBZCDGFGHKJLCZYKLMNQPQRSTWVWXYZ")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "THE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHisse", "thg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSG")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "WijumWpWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHissesHrTsisseox", "wKJWMwPwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSGShRtSKSSGQX")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "jumsbrWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmGnopqrfoxCompROmisertyuimopasDfghojklzXcVoTHob", "JWMSBRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMgNQPQRFQXcQMPrqMKSGRTYWKMQPCSdFGHQJKLZxCvQthQB")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "CompROmWijumCompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnmiTHissepsHcise", "cQMPrqMwKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNMKthKSSGPShCKSG")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "quiompROmWQweWQwertyuioCokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHisepasDfgahjklzXcVbnmiTHrtyXuiopXasDfghjklzXcVbnmiTHissekk", "QWKQMPrqMwqWGwqWGRTYWKQcQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSGPCSdFGCHJKLZxCvBNMKthRTYxWKQPxCSdFGHJKLZxCvBNMKthKSSGKK")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "WWddTogTiT", "wwDDtQGtKt")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "WQwertyuaiopXasDfnghjklzXcVbnmXiTH", "wqWGRTYWCKQPxCSdFNGHJKLZxCvBNMxKth")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "browoQwertyuiopasDfghjklzXcVbnmvernWiTH", "BRQWQqWGRTYWKQPCSdFGHJKLZxCvBNMVGRNwKth")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "WWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissoxogi", "wwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSQXQGK")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "doTHE", "DQthg")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "ToWsfooxoxfoo", "tQwSFQQXQXFQQ")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "WijumpsHrTTWsijumTHErTTisHeAfooxfooxseoxisseox", "wKJWMPShRttwSKJWMthgRttKShGcFQQXFQQXSGQXKSSGQX")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "THE HCompROmWQwertyuiopXasDTWsijumWQwertyiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHissegeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "thg hcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSGGGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "juWQwertyuaiopXasDfnghjkzXcVbnmiHms", "JWwqWGRTYWCKQPxCSdFNGHJKZxCvBNMKhMS")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "bbrowoQwerfTHTHEE", "BBRQWQqWGRFththgg")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "WQwertyuiopXasDfghjkklzXcVbnmQaiTH", "wqWGRTYWKQPxCSdFGHJKKLZxCvBNMqCKth")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "tABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "TcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "WQwertyuioWQwertuaiopXasDfghjklzXcVbnmiTHpafTHTHEE WijumpsseoxsDfghjklzXcVbnmioTH", "wqWGRTYWKQwqWGRTWCKQPxCSdFGHJKLZxCvBNMKthPCFththgg wKJWMPSSGQXSdFGHJKLZxCvBNMKQth")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "WijTWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissoxogiumpsH", "wKJtwwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSQXQGKWMPSh")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "WTHE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHisseaiopXasDfnghjklzXcVbnmiTHTissoxogiumpsH", "wthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSGCKQPxCSdFNGHJKLZxCvBNMKthtKSSQXQGKWMPSh")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "NfTHTHEE", "nFththgg")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "WWijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopWQwertyuiopXasDfghjkklzXcVbnmaiTHqrfoxCompROmisTH", "wwKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPwqWGRTYWKQPxCSdFGHJKKLZxCvBNMCKthQRFQXcQMPrqMKSth")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "WijumWpsHrTWox", "wKJWMwPShRtwQX")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "WQwertyuiopasDfjumpsTfTHTHEEEH", "wqWGRTYWKQPCSdFJWMPStFththgggh")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "TWsiABCDEFGHGIJKLMNOPQRSTUVWXYZabzcdefghijlazyklmnopqrstuvwxyzumpTissreoxo", "twSKcbcdgfghgkjklmnqpqrstwvwxyzCBZCDGFGHKJLCZYKLMNQPQRSTWVWXYZWMPtKSSRGQXQ")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "fTHTHEE Wipjumpsseox", "Fththgg wKPJWMPSSGQX")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "HeWijumWpWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHissesHrTsisseoxQwTHE", "hGwKJWMwPwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSGShRtSKSSGQXqWthg")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "juWQwertyuaiopXiasDfnghjklzXcVbnmiHms", "JWwqWGRTYWCKQPxKCSdFNGHJKLZxCvBNMKhMS")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "browoQwertyuiopasDfvghjklzXcVWiWiTHjumpsHrTisseox", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvwKwKthJWMPShRtKSSGQX")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "THfTHTHEE", "thFththgg")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "THfTHTHEETWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogi", "thFththggtwwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGK")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "fTHTHEE TWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIbJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseox", "Fththgg twSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkBjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQX")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "WWijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopWQwertyuiopXasDfghjkklzXcVbnXmaiTHqrfoxCompROmisTH", "wwKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPwqWGRTYWKQPxCSdFGHJKKLZxCvBNxMCKthQRFQXcQMPrqMKSth")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "WQwTfTHTHEE TWsijumpsHrTisoxertyuiopasDfghjklzXcVbnmiDoTH", "wqWtFththgg twSKJWMPShRtKSQXGRTYWKQPCSdFGHJKLZxCvBNMKdQth")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "THE HeArT WiTH Neo  CompROmWQwertyuiopXasDfghjklzXcVbnmiTHisse", "thg hGcRt wKth nGQ  cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSG")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "browoQwertyuiopasDfvghjklzXcVnbnmvrern", "BRQWQqWGRTYWKQPCSdFVGHJKLZxCvNBNMVRGRN")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "THrTTisseoxfghjklNkozXcVbnmiT", "thRttKSSGQXFGHJKLnKQZxCvBNMKt")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "TfTHTHEE", "tFththgg")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "CokmpTWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopoQwertyuiopasDfghjklszXcVbnmverXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseoxTHTHEEROmWQwertyuiopXasDfghjklzXcVbnmiTHise", "cQKMPtwSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPQqWGRTYWKQPCSdFGHJKLSZxCvBNMVGRxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQXththggrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "ABCDEFGHIJKLMNCompROmWQwertyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHiseOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", "cbcdgfghkjklmncQMPrqMwqWGRTYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSGqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "CokmpTWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopoQwertyuiopasDfghjklszXcVbnmverXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseoxTHTHEEROmWQwertyuiopXYasDfghjklzXcVbnmiTHise", "cQKMPtwSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPQqWGRTYWKQPCSdFGHJKLSZxCvBNMVGRxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQXththggrqMwqWGRTYWKQPxyCSdFGHJKLZxCvBNMKthKSG")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "HTHHWiTH", "hthhwKth")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "THE HeArT jumpfooxWiTH No CompROmisttNoWQwerbnmiTH", "thg hGcRt JWMPFQQXwKth nQ cQMPrqMKSTTnQwqWGRBNMKth")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "WQwertyuaiopXasDfghjkulzXcVbncmQTH", "wqWGRTYWCKQPxCSdFGHJKWLZxCvBNCMqth")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "HeeArT", "hGGcRt")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "THfTHTHEE TWsijumpTisfTHTHEECompROmWQwertyuiopXasDWQwecrtyuiopasDfgohjklzXcVbnmiTHfghjklzXcTHiseE WijumWpsHrTisseoxsreoxE HeA se", "thFththgg twSKJWMPtKSFththggcQMPrqMwqWGRTYWKQPxCSdwqWGCRTYWKQPCSdFGQHJKLZxCvBNMKthFGHJKLZxCthKSGg wKJWMwPShRtKSSGQXSRGQXg hGc SG")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "CompROmWQwertyuiopDXasDfglse", "cQMPrqMwqWGRTYWKQPdxCSdFGLSG")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "juWTHE  HeArT WiTH No CompROmWQwertyuiopXasDfghjlklzXcVbnmiquickTHiseQwertyuaiopXasDfmghjklzXcVbnmiTHmhThHeArTs", "JWwthg  hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJLKLZxCvBNMKQWKCKthKSGqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKthMHtHhGcRtS")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "fTHTHEEE HTHHWiTH", "Fththggg hthhwKth")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "odotTWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIbJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseoxtg", "QDQTtwSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkBjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQXTG")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "bbrobWQwertyuiopTHE HeArT WiTH No CokmpROmWQwertyuiopXasDfghjklzXcVbnmiTHABCDEFGHGIeJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseoxXasDfghjklzXcVbnmiTH", "BBRQBwqWGRTYWKQPthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkGjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQXxCSdFGHJKLZxCvBNMKth")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "cAtOwNerSTANDArCompROmWQwertyuiopXasDfghjklzXseDMAOLiAs", "CcTqWnGRstcndcRcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGdmcqlKcS")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "WQwertyuaioHpXasDfghjklzXcVbncmQiTH", "wqWGRTYWCKQhPxCSdFGHJKLZxCvBNCMqKth")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisertyuiopasDfghojklzXcVoTHobTThe", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSGRTYWKQPCSdFGHQJKLZxCvQthQBttHG")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "CompROmWQwertyuiopXasDfghjklzXcVbnmWijulmpsseoxRSTUVWXYwZabcdefghijcAtOwNerSTANDArDMAGNOLiAslazyklmnopmqrfoxCompROmisiTHiseWQwertyuiopasDfghjklzXcVbnmiTH", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMwKJWLMPSSGQXrstwvwxyWzCBCDGFGHKJCcTqWnGRstcndcRdmcgnqlKcSLCZYKLMNQPMQRFQXcQMPrqMKSKthKSGwqWGRTYWKQPCSdFGHJKLZxCvBNMKth")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "THE HeArT WiTH No CokmpROmWQwertyuCompROmWQwertDWQwertyuiopasDfghejklzXcWWddfTHTHEEiopXasDfghjklzXcVbnmiTHABCDEFGHGIeJKLMNOPQfTHTHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseox", "thg hGcRt wKth nQ cQKMPrqMwqWGRTYWcQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCwwDDFththggKQPxCSdFGHJKLZxCvBNMKthcbcdgfghgkGjklmnqpqFththgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQX")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "HTiHWjuWQwertyuaiopXasDfnghjklzXcVbnmiHms", "htKhwJWwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKhMS")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisise", "wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSG")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "borowoQwerlzXcVbnmvernWiTH", "BQRQWQqWGRLZxCvBNMVGRNwKth")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "TWsijrTTTisseoxfoo", "twSKJRtttKSSGQXFQQ")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "nqovIBm", "NQQVkbM")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "ABCDEFGHGIJKLMNOPQfTHTHEE WijumpsseTWsijrTTisseoxfoooxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmis", "cbcdgfghgkjklmnqpqFththgg wKJWMPSSGtwSKJRttKSSGQXFQQQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKS")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "fTHTHEE TWsijumTHErTTisseoTHE HeArT WiTH No CompROmWQwertyuiopXasDTWsijumWQwertyuaiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHissex", "Fththgg twSKJWMthgRttKSSGQthg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYWCKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSGX")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "CompROmWQwetyuiopXasDfghjklXse", "cQMPrqMwqWGTYWKQPxCSdFGHJKLxSG")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "ffTHTHEE", "FFththgg")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "fTHTHEE TWsijumpsHrTissreoox", "Fththgg twSKJWMPShRtKSSRGQQX")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "fTHTWQwertyuiopXasDfghjklzXcVbnmjiTHHEE", "FthtwqWGRTYWKQPxCSdFGHJKLZxCvBNMJKthhgg")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "uabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "WCBCDGFGHKJKLMNQPQRSTWVWXYZcbcdgfghkjklmnqpqrstwvwxyz")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "WijumpsseoxkRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisise", "wKJWMPSSGQXKrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSG")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "THTHE HeArT WiTH No CompROmWQwertyuiopXasDfghjklzXcVbnmiTHiseHEE WijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisise", "ththg hGcRt wKth nQ cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSGhgg wKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSG")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "CompROmisttNoWQwerbnmiTH", "cQMPrqMKSTTnQwqWGRBNMKth")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "XmXcTwkhmT", "xMxCtWKHMt")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "WQwertyuiopXTHE HeAOrT WiTH No CompROmiseasDfghjklzXcVbnmjiTH", "wqWGRTYWKQPxthg hGcqRt wKth nQ cQMPrqMKSGCSdFGHJKLZxCvBNMJKth")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "broWijumpsseTWsijrTTisseoxfoooxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmiswwn", "BRQwKJWMPSSGtwSKJRttKSSGQXFQQQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSWWN")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "fTHTHEE TWsijumTHABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzErTTFisseox", "Fththgg twSKJWMthcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttfKSSGQX")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "fTHTHEEE", "Fththggg")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "CompROmWQwertDWQwertyuiopasDfghejklzXcWWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogiVbnmiDoTHyuiopXasDWQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHiseiiHWiTH", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCwwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGKvBNMKdQthYWKQPxCSdwqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSGKKhwKth")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "quiompROmWQTfTdogVbnmHTHEEweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopXasDfghjklzXcVbnmiTHissekk", "QWKQMPrqMwqtFtDQGvBNMhthggWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGKK")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "ABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefgWQwertyuiopasDfghCompROmWQwertyuiopXasDTWsijumWQwertyiopXasDfmghjklzXcVbnmiTHTHErTTisseoxfghjklzXcVbnmiTHissegjklzXcVbnmiTHhijlazyklmnopqrstuvwxyz", "cbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGwqWGRTYWKQPCSdFGHcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqWGRTYKQPxCSdFMGHJKLZxCvBNMKththgRttKSSGQXFGHJKLZxCvBNMKthKSSGGJKLZxCvBNMKthHKJLCZYKLMNQPQRSTWVWXYZ")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "fTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTpHTissreox", "Fththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKtPhtKSSRGQX")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "WQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnofTHTHEE TWsijumpsHrTissreooxpqrfoxCompROmisertyuiopasDfghojklzTH", "wqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQFththgg twSKJWMPShRtKSSRGQQXPQRFQXcQMPrqMKSGRTYWKQPCSdFGHQJKLZth")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "WijumCompROmWQwertyuiopXasDTWsijumWQWiwertyuaiopXasoDfmghjklzXcVbnmiTHTHErTTisseoxfghquickjklzXcVbnmiTHissepsH", "wKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqwKWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKththgRttKSSGQXFGHQWKCKJKLZxCvBNMKthKSSGPSh")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "WijumCompROmWQwertyuiopXasDTWsijumWQWiwertyuaiopXasoDfmghjklzXcVbnmiTTHTHErTTisseoxfghquickjklzXcVbnmiTHissepsH", "wKJWMcQMPrqMwqWGRTYWKQPxCSdtwSKJWMwqwKWGRTYWCKQPxCSQdFMGHJKLZxCvBNMKtththgRttKSSGQXFGHQWKCKJKLZxCvBNMKthKSSGPSh")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "WQwertyyuiopXasDfghjklzXCompROmWQwCompROmWQwertyuiopXasDfghjklzXseertyuiopXasDfghjklzXcVbnmWijumpsseoxRHeAWQwTHESTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHisecVbnmjiTH", "wqWGRTYYWKQPxCSdFGHJKLZxcQMPrqMwqWcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxSGGRTYWKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrhGcwqWthgstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSGCvBNMJKth")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "fTHTHEEW TWsijumpTisfTHTHEEE WijumWpsHrTisseoxsreoHeAOrTx", "Fththggw twSKJWMPtKSFththggg wKJWMwPShRtKSSGQXSRGQhGcqRtX")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "TTheCompROmWQwertyufTHTHEE WijumpsHrTisseoxiopXasDfghjklzXcVbnmWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxCompROmisiTHise", "ttHGcQMPrqMwqWGRTYWFththgg wKJWMPShRtKSSGQXKQPxCSdFGHJKLZxCvBNMwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMPrqMKSKthKSG")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "nWijumpsseoxHeAOrTXcVbnmvernqovIBm", "NwKJWMPSSGQXhGcqRtxCvBNMVGRNQQVkbM")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "WWCompROmWQwertyuiopDXasDfghjklzXcVbnmWijumpssWWddogiTzyklmnopmqrfoxCompROmisiTHiseiT", "wwcQMPrqMwqWGRTYWKQPdxCSdFGHJKLZxCvBNMwKJWMPSSwwDDQGKtZYKLMNQPMQRFQXcQMPrqMKSKthKSGKt")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "fTHTHEE TWWsijumpWQwertyuaiopXasDfnghjnklzXcVbnmiTHTisssreox", "Fththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJNKLZxCvBNMKthtKSSSRGQX")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "CompROmWQwertyuiopXasDfghjklXse", "cQMPrqMwqWGRTYWKQPxCSdFGHJKLxSG")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnoqrfoxCompROomiHob", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQQRFQXcQMPrqQMKhQB")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "The quick brHeAWQseg", "tHG QWKCK BRhGcwqSGG")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "TWsijumpTisfTHTHEECompROmWQwertyuiopXasDWQwecrtyuiopasDfgohjklzXcVbnmiTHfghjklzXcTHiseE", "twSKJWMPtKSFththggcQMPrqMwqWGRTYWKQPxCSdwqWGCRTYWKQPCSdFGQHJKLZxCvBNMKthFGHJKLZxCthKSGg")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "WWijTHE HeArT jumpfooxWiTH No CompROmisttNoWQwerbnmiTHumpsseoxRSTTUVWXYZabcdefghijlazyklmnopWH", "wwKJthg hGcRt JWMPFQQXwKth nQ cQMPrqMKSTTnQwqWGRBNMKthWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPwh")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "NfTHTHE", "nFththg")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "WWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTTWsijTHE HeArT WiTH Neo  CompROmWQwertyuiopXasDfghjklzXcVbnmiTHisseumpTisfTHTHEEEnissreoxogi", "wwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthttwSKJthg hGcRt wKth nGQ  cQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSSGWMPtKSFththgggNKSSRGQXQGK")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "NNjCompROmWQwertyuiopXasDfgWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseertyuaiopXasDfnghjklzXcVbnmiTHrThjklzXcVbnmiTHdoTHEissems", "nnJcQMPrqMwqWGRTYWKQPxCSdFGwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRtHJKLZxCvBNMKthDQthgKSSGMS")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "fTHTHEE TWsijumTHABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrWQwertyuiopasDfghjklzXcVbnmioTHstuvwxyzErTTisseox", "Fththgg twSKJWMthcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRwqWGRTYWKQPCSdFGHJKLZxCvBNMKQthSTWVWXYZgRttKSSGQX")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "CompROmWQwertDWQwertyuiopasDfghejklzXcWWddfTHTHEE TWWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogiVbnmiDoTHyuiopXasDWQwecrtyuiopasDfgoWijumWpWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHissesHrTsisseoxhijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCwwDDFththgg twwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGKvBNMKdQthYWKQPxCSdwqWGCRTYWKQPCSdFGQwKJWMwPwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSGShRtSKSSGQXHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "WWijTHE HeArT jumpfooxWiTH No mCompROmisttNoWQwerbnmiTHumpsseoxRSTTUVWXYZabcdefghijlazyklmnopWH", "wwKJthg hGcRt JWMPFQQXwKth nQ McQMPrqMKSTTnQwqWGRBNMKthWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPwh")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "browoQwWQwertyuiopXWQwecrtyuiopasDfgohjklddWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopmqrfoxComdogpROmisogzXcVbnmiTHasDfghjklzVXcVbnmiTHertyuiopasDfzvghjklzXcVbnmvrern", "BRQWQqWwqWGRTYWKQPxwqWGCRTYWKQPCSdFGQHJKLDDwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPMQRFQXcQMDQGPrqMKSQGZxCvBNMKthCSdFGHJKLZvxCvBNMKthGRTYWKQPCSdFZVGHJKLZxCvBNMVRGRN")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "TThe quick brHeAWQseg", "ttHG QWKCK BRhGcwqSGG")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "fTHTHHEE TWsijumTHErTTisseox", "Fththhgg twSKJWMthgRttKSSGQX")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "foxOmise", "FQXqMKSG")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "jumumpm", "JWMWMPM")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "fE", "Fg")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "CokmpROse", "cQKMPrqSG")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "THE HeArT WbcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseox", "thg hGcRt wBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQX")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "doTWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmnofTHTHEEHE", "DQtwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMNQFththgghg")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "jsumps", "JSWMPS")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "WWijumpsseoxRSTTUVWXYZabcdefghijlazyklmnopWQwertyumiopXasDfghjkklzXcVbnmaiTHqrfoxCompROmisTH", "wwKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKLMNQPwqWGRTYWMKQPxCSdFGHJKKLZxCvBNMCKthQRFQXcQMPrqMKSth")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "te", "TG")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrs", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFGHKJKLMNQPQRS")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "jmmWlQwertyuiopasDfghojklzXcVbnmioT", "JMMwLqWGRTYWKQPCSdFGHQJKLZxCvBNMKQt")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "HTHWHiTTH", "hthwhKtth")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "CsokmpROse", "cSQKMPrqSG")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "WijumpsseoxtyuiopasDfghjklzXcVbnmvern", "wKJWMPSSGQXTYWKQPCSdFGHJKLZxCvBNMVGRN")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "THComWWiTpROWQwertyuiopasDfghojklzXcVoTHmWQwertyuiopXasDfghjklzXcVbXnmiTHiseHTHEE", "thcQMwwKtPrqwqWGRTYWKQPCSdFGHQJKLZxCvQthMwqWGRTYWKQPxCSdFGHJKLZxCvBxNMKthKSGhthgg")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "brWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazEyklmnoqrfoxCompROomiHob", "BRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZgYKLMNQQRFQXcQMPrqQMKhQB")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "CompROmWQwertDWQwertyuiopasDfghejklzXcWWddfTHTHEE TWWsfTHTHEE TWsijumpTissreoxijumpWQwertyuaiopXasDfnghjklzXcVbnmiTHTissreoxogiVbnmiDoTHyuiopXasDWbrHeAWQsegQwecrtyuiopasDfgoWijumWpWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseTHissesHrTsisseoxhijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCwwDDFththgg twwSFththgg twSKJWMPtKSSRGQXKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKthtKSSRGQXQGKvBNMKdQthYWKQPxCSdwBRhGcwqSGGqWGCRTYWKQPCSdFGQwKJWMwPwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGthKSSGShRtSKSSGQXHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "Wijumpssseox", "wKJWMPSSSGQX")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "ABCDEFGHGteIJKLMNOPQRSTUVWXYZabcdefghijlazyklmqnopqrfoxCompROmis", "cbcdgfghgTGkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMQNQPQRFQXcQMPrqMKS")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "fTHTiHWjuWQwertyuaiopXasDfnghjklzXcVbnmiHmsHTHEE", "FthtKhwJWwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKhMShthgg")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "CommpROmisttWQwerbnmiTH", "cQMMPrqMKSTTwqWGRBNMKth")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "CompROmWQwertDWQwertyuiopasDfghejklzXcVbnmiDoTHyuiopXasDWsQwecrtyuiopasDfgohijklzXcVbnmiTHfghjklzXcTHise", "cQMPrqMwqWGRTdwqWGRTYWKQPCSdFGHGJKLZxCvBNMKdQthYWKQPxCSdwSqWGCRTYWKQPCSdFGQHKJKLZxCvBNMKthFGHJKLZxCthKSG")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "TWsijumTWsijumTHErTxTisseoxfooTHABCDEFGHGIJKLMNOPQRSTUVWquiompROmWQweWQwertyuiopasDfghjklzXcVbnmiTHrtyuiopoQwertyuiopasDfghjklszXcVbnmverXasDfghjklzXcVbnmiTHissekkXYZabcdefghijklmnopqrstuvwxyzErTTisseoxTHTHEE", "twSKJWMtwSKJWMthgRtXtKSSGQXFQQthcbcdgfghgkjklmnqpqrstwvwQWKQMPrqMwqWGwqWGRTYWKQPCSdFGHJKLZxCvBNMKthRTYWKQPQqWGRTYWKQPCSdFGHJKLSZxCvBNMVGRxCSdFGHJKLZxCvBNMKthKSSGKKxyzCBCDGFGHKJKLMNQPQRSTWVWXYZgRttKSSGQXththgg")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefWijumpsseoxRSTUVWXYZabcdefghijlazyklmnopqrfoxCompROmisiseWijumpsHrTisseoxghijklmnopqrstuvwxyz", "cbcdgfghkjklmnqpqrstwvwxyzCBCDGFwKJWMPSSGQXrstwvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMKSKSGwKJWMPShRtKSSGQXGHKJKLMNQPQRSTWVWXYZ")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "TCompROmWQwertyuiopXasDfghjklzXcVbnmiTHiseHArTWsijumTHErTTisHeAfooxfooxseox", "tcQMPrqMwqWGRTYWKQPxCSdFGHJKLZxCvBNMKthKSGhcRtwSKJWMthgRttKShGcFQQXFQQXSGQX")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "HeAWQwTHE HeArT WiTH No CokmpROmWQwertyuiseertyuaiopXasDfnghjklzXcVbnmiTHrT", "hGcwqWthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKSGGRTYWCKQPxCSdFNGHJKLZxCvBNMKthRt")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "WQwABCDEFGHGIJKLMNOPQRSTYUVWXYZabcdefghijlazyklmnopqrfoxCompROmHisertyuiopasDfghojklzXcVoT", "wqWcbcdgfghgkjklmnqpqrstywvwxyzCBCDGFGHKJLCZYKLMNQPQRFQXcQMPrqMhKSGRTYWKQPCSdFGHQJKLZxCvQt")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "jumsbrWQwABCDEFGHGIJKLMNOPQRSTUVWXYZabcdefghijlazyklmGnopqrfoxCompROmicsertyuimopasDfghojklzXcVoTHob", "JWMSBRwqWcbcdgfghgkjklmnqpqrstwvwxyzCBCDGFGHKJLCZYKLMgNQPQRFQXcQMPrqMKCSGRTYWKMQPCSdFGHQJKLZxCvQthQB")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "fTHTHEE TWsijumpTissEreox", "Fththgg twSKJWMPtKSSgRGQX")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "WijumpsseoxRSTTUVWXYZabcdefghijlazykTHE HeArT WiTH No CokmpROmWQwertyuiofooxpXassDfgselmnopqrfoxCompROmis", "wKJWMPSSGQXrsttwvwxyzCBCDGFGHKJLCZYKthg hGcRt wKth nQ cQKMPrqMwqWGRTYWKQFQQXPxCSSdFGSGLMNQPQRFQXcQMPrqMKS")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "fTHTHEE TWCompROmWQwertyufTHTHEEWsijumpWQwertyuaiopXasDfnghjklzXcVbnmiTpHTissreox", "Fththgg twcQMPrqMwqWGRTYWFththggwSKJWMPwqWGRTYWCKQPxCSdFNGHJKLZxCvBNMKtPhtKSSRGQX")
    puts "ok 1004 HEP_OK_TOKEN"
  end
end
