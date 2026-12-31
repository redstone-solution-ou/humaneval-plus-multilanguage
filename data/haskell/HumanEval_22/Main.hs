module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Value] -> [Integer] -> IO ()
check c values expected = do
  let result = filterIntegers values
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [IntValue (4), DictValue [], ListValue [], DoubleValue (23.2), IntValue (9), StringValue "adasd"] [4, 9]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [IntValue (3), StringValue "c", IntValue (3), IntValue (3), StringValue "a", StringValue "b"] [3, 3, 3]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [IntValue (1), IntValue (2), IntValue (3), IntValue (4), IntValue (5)] [1, 2, 3, 4, 5]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue []] []
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [], DoubleValue (3.14)] [0, (-10)]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [IntValue (1), StringValue "2", StringValue "3", IntValue (4), IntValue ((-5))] [1, 4, (-5)]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [IntValue (1000000), IntValue ((-1000000)), DoubleValue (1.32), StringValue "-1", StringValue "-2", ListValue [IntValue (1), IntValue (2), StringValue "three"]] [1000000, (-1000000)]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [StringValue "apple", DoubleValue (2.71828), NullValue, BoolValue False, StringValue "watermelon", IntValue (42)] [42]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [IntValue (1), IntValue ((-1)), IntValue (0), IntValue (999)] [1, (-1), 0, 999]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [IntValue (0), IntValue (1), IntValue (2), IntValue (3), IntValue (4), IntValue (5), IntValue (6), IntValue (7), IntValue (8), IntValue (9)] [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-4.6))] []
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [StringValue "hello", StringValue "world", StringValue "how", StringValue "are", StringValue "you"] []
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [BoolValue True, BoolValue False, NullValue, IntValue (0), DoubleValue (3.253739830287621), IntValue ((-10)), StringValue "test", ListValue [], DictValue [], DoubleValue (3.14)] [0, (-10)]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [StringValue "arare", StringValue "world", StringValue "how", StringValue "are", StringValue "you"] []
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "are", StringValue "you", StringValue "hellhelloo", StringValue "how"] []
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-4.6)), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.5)] []
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [DoubleValue (4.6), DoubleValue (7.8), StringValue "aapplebc", DictValue [], ListValue [], DoubleValue (2.5)] []
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [StringValue "apple", DoubleValue (2.71828), NullValue, BoolValue False, StringValue "watermelon", IntValue (42), DoubleValue (2.71828)] [42]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-4.6)), DoubleValue ((-4.6))] []
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-4.6)), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [StringValue "hello", StringValue "how", StringValue "world", StringValue "how", StringValue "test", StringValue "you"] []
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [(StringValue "1.5", StringValue "hellhelloo"), (StringValue "2.5", StringValue "-2"), (StringValue "2.7", StringValue "-2"), (StringValue "3.0", StringValue "-2"), (StringValue "82.08860694438306", StringValue "hello"), (StringValue "-51.08332919278058", StringValue "Guxr"), (StringValue "18.590257578242174", StringValue "are"), (StringValue "61.76736727274371", StringValue "HECIzOixT"), (StringValue "62.37768526891736", StringValue "hello")], DoubleValue (3.14)] [0, (-10)]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [DictValue [(StringValue "1.5", StringValue "hellhelloo"), (StringValue "2.5", StringValue "-2"), (StringValue "2.7", StringValue "-2"), (StringValue "3.0", StringValue "-2"), (StringValue "82.08860694438306", StringValue "hello"), (StringValue "-51.08332919278058", StringValue "Guxr"), (StringValue "18.590257578242174", StringValue "are"), (StringValue "61.76736727274371", StringValue "HECIzOixT"), (StringValue "62.37768526891736", StringValue "hello"), (StringValue "4.6", StringValue "watermelon")], BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [(StringValue "1.5", StringValue "hellhelloo"), (StringValue "2.5", StringValue "-2"), (StringValue "2.7", StringValue "-2"), (StringValue "3.0", StringValue "-2"), (StringValue "82.08860694438306", StringValue "hello"), (StringValue "-51.08332919278058", StringValue "Guxr"), (StringValue "18.590257578242174", StringValue "are"), (StringValue "61.76736727274371", StringValue "HECIzOixT"), (StringValue "62.37768526891736", StringValue "hello"), (StringValue "4.6", StringValue "watermelon")], DoubleValue (3.14)] [0, (-10)]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-51.08332919278058)), DoubleValue ((-4.6))] []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [DoubleValue (78.61928819331277), DoubleValue ((-6.77509560458482)), DoubleValue ((-16.107923403329096)), DoubleValue ((-80.34678514569492))] []
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (2.7)] []
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [StringValue "hello", StringValue "how", StringValue "world", StringValue "how", StringValue "", StringValue "ho-2w", StringValue "worldhow", StringValue "test", StringValue "you"] []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [], DoubleValue (3.14), StringValue "test"] [0, (-10)]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [DoubleValue (4.6), DoubleValue (7.8), StringValue "aapplebc", DictValue [], ListValue [], DoubleValue (2.5), ListValue []] []
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [DoubleValue (2.5), DoubleValue (4.178596277327428), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DictValue []] []
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [IntValue (8), IntValue (1), IntValue (2), IntValue (3), IntValue (4), IntValue (5), IntValue (5), IntValue (1)] [8, 1, 2, 3, 4, 5, 5, 1]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [StringValue "apple", StringValue "appaapplebcle", DoubleValue (2.71828), NullValue, BoolValue False, StringValue "watermelon", IntValue (42), DoubleValue (2.71828), StringValue "apple"] [42]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DoubleValue (7.8)] []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-16.107923403329096)), DoubleValue ((-4.6)), DoubleValue ((-4.6))] []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [DoubleValue (2.7), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [DoubleValue (1.5), DoubleValue (1.32), DoubleValue (3.0), DoubleValue (1.5)] []
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "are", StringValue "you", StringValue "hellhelloo", StringValue "howatermelonw"] []
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", StringValue "cabc", DictValue [], ListValue []] []
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [], DoubleValue (3.14), NullValue] [0, (-10)]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [IntValue (8)], DictValue [], DoubleValue (3.14), NullValue] [0, (-10)]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "heho-2wllhelloo", StringValue "are", StringValue "you", StringValue "hellhelloo", StringValue "how"] []
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [DoubleValue (2.7), DoubleValue (1.32), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "-2", StringValue "you", StringValue "htestlHECIzOixTonw", StringValue "hellhelloo", StringValue "howatermelHECIzOixTonw"] []
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [DoubleValue (2.7), DoubleValue (1.5), DoubleValue (2.8509645275834243), DoubleValue (2.212995480233853), DoubleValue (2.8509645275834243)] []
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [IntValue (1), IntValue ((-1)), IntValue (0), IntValue (999), IntValue (1)] [1, (-1), 0, 999, 1]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [StringValue "hello", StringValue "worldd", StringValue "-22", StringValue "how", StringValue "-2", StringValue "you", StringValue "htestlHECIzOixTonw", StringValue "hellhelloo", StringValue "howatermelHECIzOixTonw"] []
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [DoubleValue (3.0), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "watermelon", ListValue [], DictValue [], DoubleValue (3.14), StringValue "test"] [0, (-10)]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DoubleValue (7.8), DoubleValue (4.6)] []
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (1.5), DoubleValue (3.0)] []
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [StringValue "hello", StringValue "worldd", StringValue "-22", StringValue "htestlHECoIzOixTonw", StringValue "how", StringValue "-2", StringValue "you", StringValue "htestlHECIzOixTonw", StringValue "hellhelloo", StringValue "howatermelHECIzOixTonw"] []
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [DoubleValue (4.6), DoubleValue (7.8), DoubleValue (3.14), StringValue "aapplebc", DictValue [], DoubleValue (5.274713462957015), ListValue [], DoubleValue (2.5), DoubleValue (7.8)] []
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [DoubleValue (2.7), DoubleValue (1.5), DoubleValue (2.8509645275834243), DoubleValue (2.212995480233853), DoubleValue (2.5072599122885295), DoubleValue (2.8509645275834243), DoubleValue (2.7)] []
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [IntValue (0), IntValue (1), IntValue (42), IntValue (3), IntValue (4), IntValue (5), IntValue (6), IntValue (7), IntValue (8), IntValue (9)] [0, 1, 42, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [StringValue "hello", StringValue "how", StringValue "world", StringValue "habcow", StringValue "te"] []
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [DoubleValue (2.5), DoubleValue (4.750003778215635), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DoubleValue (7.8)] []
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [DoubleValue (1.5), DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-16.107923403329096)), DoubleValue ((-4.6)), DoubleValue ((-4.6)), DoubleValue ((-16.107923403329096))] []
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [StringValue "hello", StringValue "how", StringValue "world", StringValue "", StringValue "ho-2w", StringValue "worldhow", StringValue "test", StringValue "you"] []
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [StringValue "hello", StringValue "world", StringValue "hhow", StringValue "how", StringValue "are"] []
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", StringValue "cabc", DictValue [], ListValue [], StringValue "cabc"] []
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (8.693163028136272), StringValue "abc", DictValue [], ListValue []] []
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [DoubleValue (2.5), DoubleValue (8.693163028136272), StringValue "abc", DoubleValue (2.5)] []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [DoubleValue (78.61928819331277), DoubleValue (2.8509645275834243), DoubleValue (2.71828), DoubleValue ((-80.34678514569492))] []
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [StringValue "apple", DoubleValue (2.71828), NullValue, BoolValue False, StringValue "watermelon", IntValue (42), DoubleValue (2.71828), StringValue "watermelon"] [42]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [DoubleValue (2.5), DoubleValue (7.554464521917485), DoubleValue (4.6), DoubleValue ((-80.34678514569492)), StringValue "abc", DoubleValue (1.5283152591294504), DictValue [], ListValue [], DoubleValue (7.8), DoubleValue (4.6)] []
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [StringValue "hello", StringValue "how", StringValue "world", StringValue "", StringValue "ho-2w", StringValue "worldhow", StringValue "test", StringValue "you", StringValue "test"] []
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [StringValue "apple", DoubleValue (2.71828), NullValue, BoolValue False, StringValue "wahellhellootermelon", IntValue (42)] [42]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [StringValue "hello", StringValue "how", StringValue "world", StringValue "how", StringValue "", StringValue "ho-2w", StringValue "worldhowhow", StringValue "test", StringValue "you"] []
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [DoubleValue (78.61928819331277), DoubleValue (2.8509645275834243), DoubleValue (2.71828), DoubleValue ((-80.34678514569492)), DoubleValue ((-80.34678514569492))] []
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [DoubleValue (2.5), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", DictValue [], StringValue "abchaFbcowF", ListValue []] []
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [IntValue (1), StringValue "2", StringValue "3", IntValue (4), IntValue ((-5)), StringValue "2"] [1, 4, (-5)]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.8262900227722207), DoubleValue ((-4.6)), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [StringValue "hello", StringValue "how", StringValue "world", StringValue "how", StringValue "", StringValue "ho-2w", StringValue "worldhowhowworldhow", StringValue "test", StringValue "you"] []
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [IntValue (1), StringValue "2", StringValue "3", IntValue (4), IntValue ((-5)), IntValue (1)] [1, 4, (-5), 1]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [DoubleValue (1.5), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (3.0)] []
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [DoubleValue (2.5), DoubleValue (4.750003778215635), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DoubleValue (8.164599210590822)] []
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [StringValue "apple", DoubleValue (2.71828), NullValue, StringValue "-2", BoolValue False, StringValue "wahellhellootermelon", IntValue (42)] [42]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [DoubleValue (1.5), DoubleValue (3.253739830287621), DoubleValue (3.0), DoubleValue ((-4.6)), DoubleValue ((-4.6))] []
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [DoubleValue (7.8), StringValue "aapplebc", DictValue [], ListValue [], DoubleValue (2.5), ListValue []] []
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue (1.9007953338604962), DoubleValue (1.8262900227722207), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [IntValue (1), IntValue ((-1)), IntValue (0), IntValue (999), IntValue (999), IntValue (1)] [1, (-1), 0, 999, 999, 1]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [DoubleValue (4.6), DoubleValue (7.8), DoubleValue (3.14), StringValue "aapplebc", ListValue [IntValue (39)], DictValue [], DoubleValue (5.274713462957015), ListValue [], DoubleValue (2.5), DoubleValue (7.8)] []
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [StringValue "hello", StringValue "how", StringValue "world", StringValue "", StringValue "ho-2w", StringValue "worldhow", StringValue "test", StringValue "you", StringValue "how"] []
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [DoubleValue (1.5), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (61.76736727274371)] []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [DoubleValue (2.5), DoubleValue (3.2332014890113814), DoubleValue (4.6), DoubleValue (7.8), StringValue "abc", DictValue []] []
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [BoolValue True, BoolValue False, NullValue, IntValue (0), IntValue ((-10)), StringValue "test", ListValue [], DictValue [], DoubleValue (3.14), DoubleValue (3.14)] [0, (-10)]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "are", StringValue "you", StringValue "hellhelloo"] []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [IntValue (1), IntValue ((-1)), IntValue (0), IntValue (999), IntValue (5), IntValue (998), IntValue (1), IntValue (1)] [1, (-1), 0, 999, 5, 998, 1, 1]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue ((-16.107923403329096)), DoubleValue ((-4.6)), DoubleValue (2.7), DoubleValue ((-4.6)), DoubleValue ((-4.6))] []
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [DoubleValue (4.178596277327428), DoubleValue (7.8), StringValue "abc", DictValue [], ListValue [], DoubleValue (4.6), DictValue []] []
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [DoubleValue (2.5), DoubleValue (3.9551271039754745), DoubleValue (7.8), DoubleValue (5.274713462957015), StringValue "abc", StringValue "cabc", DictValue [], ListValue [], StringValue "cabc"] []
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [DoubleValue (2.7), DoubleValue (1.5), DoubleValue (2.5072599122885295), DoubleValue (1.5)] []
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [IntValue (8), IntValue (1), IntValue (2), IntValue (3), IntValue (4), IntValue (5), IntValue (5), IntValue (1), IntValue (1)] [8, 1, 2, 3, 4, 5, 5, 1, 1]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [BoolValue True, NullValue, IntValue (0), IntValue ((-10)), StringValue "watermelon", ListValue [], DictValue [], DoubleValue (3.14), StringValue "test"] [0, (-10)]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [DoubleValue (1.5), DoubleValue (1.32), DoubleValue (3.0), DoubleValue (1.5), DoubleValue (1.5)] []
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [StringValue "apple", DoubleValue (7.554464521917485), NullValue, StringValue "-2", IntValue (42)] [42]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [StringValue "hello", StringValue "worldd", StringValue "how", StringValue "heho-2wllhelloo", StringValue "are", StringValue "you", StringValue "hellhelloo", StringValue "how", StringValue "you"] []
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [DoubleValue (2.7), DoubleValue (3.0), DoubleValue (8.164599210590822), DoubleValue (1.5), DoubleValue (3.0)] []
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [IntValue (1), StringValue "2", DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [1, 7]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "abc", StringValue "def"]] []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 3, 6]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False] [1, 2, 4]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [1, 4]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [1, 7]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [IntValue (1), ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9)] [1, 9, 9]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], ListValue [IntValue (4)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue []] [1, 8, 9, 9]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9", ListValue [IntValue (5), IntValue (6)]] [1, 4]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (7), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [IntValue (1), BoolValue False, IntValue (2), IntValue (3), StringValue "four", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8"] [1, 2, 3, 3, 6]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 4, 6]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (4)]] [1, 9]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 1]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [IntValue (1), IntValue (10), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], ListValue [IntValue (7), IntValue (2)], IntValue (9)] [1, 10, 9]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "abc", StringValue "def"], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"], ListValue [IntValue (4), StringValue "5"]], ListValue [DoubleValue (3.2561962704756695), DoubleValue (5.6), DoubleValue (9.0), DoubleValue (78.78537654009631), DoubleValue (5.5), DoubleValue (9.0), DoubleValue ((-64.85350532834121))], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"], ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "abc", StringValue "def"]] []
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], StringValue "b"] [5, (-7), 0]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"], IntValue (1)] [1, 7, 1]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (8)] [1, 8]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), StringValue "5", IntValue (6)], StringValue "4", ListValue [IntValue (5), StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [1, 7]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (7), ListValue [IntValue (5)]] [1, 7]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [ListValue [IntValue (2), StringValue "3"], ListValue [StringValue "5", IntValue (6)], IntValue (7)] [7]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)]] [9, 9]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)], IntValue (9)] [1, 8, 9, 9, 9]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "3"]] [1, 9]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [DoubleValue (78.78537654009631)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], NullValue, ListValue [IntValue (3), IntValue (4)]] [5, (-7), 0]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)]] [10, 8, 9, 9, 9]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [2, 1]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (7), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 4, 7]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), IntValue (6), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)]] [10, 8, 9, 9, 6, 9]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [1, 4]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (6)]] [9]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [0, 9, 1]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [2, 1]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True]] [9, 9]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [2, 0, 1]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [7]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7), IntValue (7)] [1, 7, 7]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [0, 2, 3, 6]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [0, 1]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (8)] [8]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (4)]] [0, 1]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [IntValue (1), IntValue (2), IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 3, 6]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [ListValue [StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "2"], ListValue [StringValue "abc", StringValue "def"]] []
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)]] [9, 9]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [ListValue [IntValue (5)], IntValue (8)] [8]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (9), ListValue [IntValue (5)]] [1, 9]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", StringValue "9", DictValue [], IntValue (1)] [1, 4, 1]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "33", StringValue "seven", StringValue "8"] [1, 2, 4, 6]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [StringValue "sixx", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "sixx", IntValue (5), StringValue "six"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9, 9]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (8)] [1, 8]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1)] [1, 2, 4, 1]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [ListValue [StringValue "5"], ListValue [StringValue "5"], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [7]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [IntValue (1), ListValue [IntValue (91), IntValue ((-6)), IntValue ((-34)), IntValue ((-7)), IntValue (1), IntValue ((-62)), IntValue (8), IntValue (3)], ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (7), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [IntValue (1), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (7), ListValue []] [1, 7]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), IntValue (1)] [1, 9, 1, 1]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [ListValue [IntValue (6), IntValue (5)], IntValue (8), ListValue [IntValue (6), IntValue (5)]] [8]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "KGNzr", StringValue "9", StringValue "9", DictValue [], IntValue (1)] [1, 4, 1]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (6)]] [9]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (4)], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8)]] [9]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue ((-64.85350532834121)), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (2)] [0, 2, 3, 6, 2]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (8), IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue []] [1, 8, 9, 9]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [DoubleValue ((-77.73982610929997)), DoubleValue (38.97150492748381), DoubleValue (5.5), DoubleValue ((-60.70727279859112))], DoubleValue (2.160209422392441), ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], IntValue ((-8)), ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, (-7), 0, (-8), 5]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [IntValue ((-6)), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [(-6), 2, 0, 1]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [ListValue [], ListValue [], IntValue (8), IntValue (8)] [8, 8]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [1, 4, 1]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [IntValue (2), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [2, 9, 1]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], ListValue []] [1, 8, 9, 9]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "abc", StringValue "def"], ListValue [StringValue "abc", StringValue "def"]] []
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)]] [2, 0, 1]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [IntValue (1), IntValue (2), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1)] [1, 2, 4, 1]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (9), ListValue [IntValue (5)]] [1, 9]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [IntValue (1), IntValue (2), IntValue (3), StringValue "8", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 3, 6]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9)] [10, 9, 9, 9, 9]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [], IntValue (1)] [1, 4, 1]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [ListValue [IntValue (2), StringValue "8", StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "8", StringValue "3"]] [9]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [IntValue (0), IntValue (2), IntValue (3), StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [0, 2, 3, 6]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)]] [2, 1]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), DictValue [], BoolValue True, BoolValue False, StringValue "3"] [1, 2, 4]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (6)]] [9]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (3), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (3), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [DoubleValue ((-77.73982610929997)), DoubleValue (38.97150492748381), DoubleValue (5.5), DoubleValue ((-60.70727279859112))], DoubleValue (2.160209422392441), DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], IntValue ((-8)), ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], IntValue (5), ListValue [IntValue (5), StringValue "7"]] [5, (-7), 0, (-8), 5]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [IntValue (6), ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (1), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (7), ListValue []] [6, 1, 7]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "fe", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue ((-1)), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)]] [2, (-1), 1]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [ListValue [], IntValue (1), ListValue [IntValue (8), IntValue (4)], ListValue [], ListValue [IntValue (8), IntValue (4)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [ListValue [IntValue (4)], IntValue (8), ListValue [IntValue (4)]] [8]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], IntValue (91), ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [], IntValue (1)] [1, 4, 91, 1]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", StringValue "9", DictValue [], IntValue (1)] [1, 4, 1]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [IntValue (1), ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [ListValue [StringValue "3", StringValue "fe", IntValue ((-8)), IntValue (4)], ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "fe", IntValue ((-8)), IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue (5), StringValue "six"]] []
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)]] [2, 1]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (2), DictValue [(StringValue "six", IntValue (6))]] [2, 1, 2]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [IntValue (10), ListValue [IntValue (91), IntValue (31), IntValue (89), IntValue (1), IntValue ((-8)), IntValue ((-1))], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9)] [10, 9, 9, 9, 9]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", IntValue (6), StringValue "KmDGrOFc", DoubleValue (9.0)] [1, 2, 4, 6]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (7), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False, ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"]], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False, ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"]], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9, 9]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [StringValue "abc", StringValue "def"], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (8), IntValue (3), IntValue (8)], ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (3), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (8), IntValue (3), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [], ListValue []] []
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (9), ListValue [IntValue (5)], IntValue (9)] [1, 9, 9]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)], IntValue (9), IntValue (91), IntValue (9)] [1, 8, 9, 9, 9, 91, 9]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 1]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [ListValue [StringValue "3", StringValue "fe", IntValue ((-8)), IntValue (4)], ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "fe", IntValue ((-8)), IntValue (4)], ListValue [StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [StringValue "six"], ListValue [StringValue "six"], ListValue [StringValue "six"]] []
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (9), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (9), IntValue (6)], IntValue ((-34)), IntValue (2), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (9), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (9), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [(-34), 2, 0, 1]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], IntValue (4), ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [], IntValue (1)] [1, 4, 4, 1]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [IntValue (6), ListValue [IntValue (2), StringValue "3"]] [6]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9, 9]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (2)] [0, 2, 3, 6, 2]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "mA", BoolValue False), (StringValue "8", StringValue "five"), (StringValue "", NullValue), (StringValue "two", ListValue [IntValue (1), IntValue (0), IntValue (3), IntValue (98), IntValue (9)]), (StringValue "oZAXtkfeOn", StringValue "AFlfnbQj"), (StringValue "gxqoouhnE", ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True]), (StringValue "rHiG", DoubleValue ((-64.18845567266615))), (StringValue "Xd", BoolValue False), (StringValue "rjpWKmrF", BoolValue False)], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue ((-8)), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue ((-8)), IntValue (5), IntValue (6)], IntValue (9)] [1, 9]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [IntValue (1), StringValue "2", DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], StringValue "rjpWKmrF", ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue ((-1)))]] [1]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (8), IntValue (1)] [1, 8, 1]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [IntValue (89), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [89, 1]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], BoolValue False] [5, (-7), 1]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8", IntValue (7)], StringValue "9", StringValue "9", DictValue [], IntValue (1)] [1, 4, 1]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (8), IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue []] [8, 9, 9]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"]] []
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [9, 1]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [IntValue (1), IntValue (10), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], IntValue (8)] [1, 10, 8]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [9, 9]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), IntValue (1), IntValue (9)] [1, 9, 1, 1, 9]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9"] [1, 4, 1]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [IntValue (1), ListValue [IntValue (91), IntValue ((-6)), IntValue ((-34)), IntValue ((-7)), IntValue (1), IntValue ((-62)), IntValue (8), IntValue (3)], ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (7)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (7)]] [1, 8, 9, 9]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [ListValue [BoolValue True, BoolValue True, BoolValue False, BoolValue False], IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [1, 8, 9, 9, 1]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [IntValue (1), IntValue (2), IntValue (3), StringValue "8", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (5.5)] [1, 2, 3, 6]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [ListValue [IntValue (1), StringValue "2", StringValue "2"], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [IntValue (1), StringValue "2", StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"], ListValue [], ListValue [IntValue (1), StringValue "2", StringValue "2"], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (5), StringValue "six", IntValue (5), StringValue "six"]] []
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "3", IntValue (2)]] [1, 9]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (8), IntValue ((-34))], ListValue [IntValue (5)], ListValue [], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9"] [1, 4, 1]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [IntValue (6), IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [6, 2, 1]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [IntValue (1), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4)] [1, 4, 1, 4]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (5)], DictValue []] [1]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue []] [9]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "abc", StringValue "def"], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], IntValue (8), ListValue [DoubleValue ((-12.150421779464011)), DoubleValue (26.154702412083537), DoubleValue (5.6)], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), IntValue (6), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9)] [10, 8, 9, 9, 6, 9, 9]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (6)], IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [0, 1]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "8", StringValue "seven", StringValue "8"], ListValue [StringValue "8", StringValue "seven", StringValue "8"]] []
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (4), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"]] [4, (-7), 0]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four"] [0, 2, 3, 6]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (10), IntValue (9), ListValue [IntValue (5)]] [1, 10, 9]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [IntValue (1), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4), IntValue (4)] [1, 4, 1, 4, 4]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [IntValue (1), IntValue ((-8)), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], StringValue "9"] [1, (-8), 4]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [StringValue "8seven", IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [IntValue (1), StringValue "33", ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), StringValue "5", IntValue (6)], StringValue "4", ListValue [IntValue (5), StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [1, 7]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [IntValue (7), ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True]] [7, 9, 9]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [DictValue [(StringValue "three", IntValue (3))], IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (3)] [1, 3]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue ((-1)), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)]] [(-1), 1]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [DoubleValue (78.78537654009631)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], NullValue, ListValue [IntValue (3), IntValue (4)], ListValue [DoubleValue (78.78537654009631)]] [5, (-7), 0]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [IntValue (2), IntValue (3), StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [2, 3, 6]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [IntValue (1), IntValue ((-8)), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (0), StringValue "9"] [1, (-8), 4, 0]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [IntValue (1), IntValue (2), IntValue (3), StringValue "8", DoubleValue (5.5), IntValue (6), IntValue ((-8)), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 3, 6, (-8)]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [IntValue (1), ListValue [], IntValue (8), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9)] [1, 8, 9, 9]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [IntValue (51), IntValue (10)], ListValue [], ListValue [IntValue (9)], ListValue [IntValue (9)]] [10, 9, 9]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [ListValue [IntValue (1)], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [StringValue "abc", StringValue "def"], ListValue [IntValue (1)]] []
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [IntValue (1), IntValue (10), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue ((-82)), IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], ListValue [IntValue (7), IntValue (2)], IntValue (9)] [1, 10, 9]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [IntValue (1), IntValue (10), ListValue [IntValue (3)], ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (3)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], IntValue (8)] [1, 10, 8]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), ListValue [], ListValue [IntValue (9)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", IntValue (6), StringValue "8", DoubleValue (9.0)] [1, 2, 3, 6, 6]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [IntValue (1), ListValue [IntValue (4)], ListValue [BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [BoolValue False], IntValue (7), ListValue [BoolValue False]] [1, 7]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", StringValue "sevefour", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [IntValue (1), IntValue ((-8)), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (31), IntValue (0), StringValue "9"] [1, (-8), 4, 31, 0]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [IntValue (1), StringValue "2", DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], StringValue "8seven", ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "six", IntValue ((-1)))]] [1]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue True], IntValue (4), ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [], IntValue (1)] [1, 4, 4, 1]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), ListValue [], ListValue [IntValue (9)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (10), ListValue [IntValue (9)], ListValue [IntValue (9)]] [10, 9, 10]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [IntValue (1), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (8), IntValue (4)] [1, 4, 8, 4]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (4.38335732992138), ListValue [], DictValue [], IntValue (1)] [1, 2, 4, 1]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue ((-64.85350532834121)), DoubleValue (5.5), IntValue (6), StringValue "r7", StringValue "8", DoubleValue (9.0)] [0, 2, 3, 6]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [IntValue (1), ListValue [], IntValue (8), ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], ListValue []] [1, 8, 9, 9]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [IntValue (6), ListValue [IntValue (7), IntValue (8), IntValue (8)], ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (7), ListValue []] [6, 7]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (7), IntValue (8)]] [1]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (33)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), IntValue (8)]] [9]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [ListValue [IntValue (6), IntValue (5), IntValue (5), IntValue (5)], IntValue (8), ListValue [IntValue (6), IntValue (5), IntValue (5), IntValue (5)], ListValue [IntValue (6), IntValue (5), IntValue (5), IntValue (5)], ListValue [IntValue (6), IntValue (5), IntValue (5), IntValue (5)]] [8]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), DictValue [], IntValue (1), DoubleValue (5.6)] [1, 2, 4, 1]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue ((-6)), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue ((-6)), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [IntValue (2), IntValue (4), StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [2, 4, 6]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), ListValue [], ListValue [IntValue (9)], ListValue [BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (9), IntValue (9)] [1, 9, 9]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [IntValue (1), ListValue [IntValue (3), IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (3), IntValue (2), StringValue "3"], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)], IntValue (9)] [9, 9]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), ListValue [BoolValue True, BoolValue False, BoolValue False, DoubleValue (2.160209422392441), StringValue "OCEUXUKZO", BoolValue False, IntValue (49), BoolValue True], ListValue [IntValue (9)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (10), ListValue [IntValue (9)], ListValue [IntValue (9)]] [10, 9, 10]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)], IntValue (2), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue ((-62)), IntValue (6)]] [2, 1]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [ListValue [IntValue (4)], IntValue (8)] [8]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [IntValue (1), StringValue "2", DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], StringValue "8seven", ListValue [IntValue (4), IntValue (5), IntValue (4)], StringValue "n8seven", DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "six", IntValue ((-1)))]] [1]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [ListValue [], IntValue (1), ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue ((-8)), IntValue (5), IntValue (6), IntValue ((-8))], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue ((-8)), IntValue (5), IntValue (6), IntValue ((-8))], IntValue (9), IntValue (9)] [1, 9, 9]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four8"] [0, 2, 3, 6]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], ListValue [IntValue (4)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), NullValue, IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [DoubleValue (78.78537654009631)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], NullValue, ListValue [IntValue (3), IntValue (4)], ListValue [DoubleValue (78.78537654009631)], BoolValue False, StringValue "a"] [5, (-7), 0]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (4), ListValue [StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [StringValue "7"]] [4, (-7), 0]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5)], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue ((-85)), IntValue (8), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue ((-85)), IntValue (8), IntValue (8)]] [1, 9]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [IntValue (6), ListValue [IntValue (7), IntValue (8), IntValue (8)], ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (7), ListValue [], ListValue []] [6, 7]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9", IntValue (1)] [1, 4, 1]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue ((-7)), IntValue (0), StringValue "b", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [(-7), 0]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [9, 1]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four"] [1, 2, 3, 6]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [BoolValue False, BoolValue True, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [IntValue (1), IntValue ((-8)), IntValue (4), ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (31), IntValue (0), StringValue "9"] [1, (-8), 4, 31, 0]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9, 1]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (8), IntValue (7), IntValue (8)], IntValue (31), IntValue (9), ListValue []] [8, 31, 9]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)]] [2, 1]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (33)], ListValue [IntValue ((-34)), IntValue (7), IntValue (8)], IntValue (7), ListValue [IntValue (33)]] [1, 7]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [IntValue (1), IntValue (33), ListValue [IntValue (2), IntValue (4), IntValue (3)], IntValue (4), ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", StringValue "9", DictValue [], IntValue (1)] [1, 33, 4, 1]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (4), IntValue (5), IntValue (5)], DictValue []] [1]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), IntValue (1), IntValue (5), IntValue (5)] [1, 9, 1, 1, 5, 5]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [IntValue (98), IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "33", StringValue "8"] [98, 1, 2, 4, 6]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [ListValue [IntValue (7), IntValue ((-1)), IntValue (2)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue ((-1)), IntValue (2)], ListValue [IntValue (7), IntValue ((-1)), IntValue (2)], IntValue (9)] [1, 9]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9", ListValue [IntValue (5), IntValue (6)], ListValue []] [1, 4]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [IntValue (1), StringValue "33", DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4), IntValue (1)] [1, 1, 4, 1]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [IntValue (4), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [4, 4]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [IntValue (2), StringValue "3"]] [1, 7]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [StringValue "33", DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4), IntValue (4)] [1, 4, 4]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (2), StringValue "3"]] [7]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (7), IntValue (8), IntValue (7)], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8), IntValue (7)], IntValue (9)] [1, 9]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], StringValue "bb", ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (4)]] [0, 1]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, (-7), 0, 5]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [IntValue (1), IntValue (10), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue ((-82)), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue ((-82)), IntValue (6)], ListValue [IntValue (7), IntValue (2)], ListValue [IntValue (7), IntValue (2)], IntValue (9)] [1, 10, 9]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [IntValue (1), ListValue [StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [IntValue (3), IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (9.0), StringValue "four", IntValue (3)] [3, 0, 2, 3, 6, 3]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [IntValue (1), ListValue [], IntValue (8), ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (10), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], ListValue []] [1, 8, 9, 10]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [IntValue (1), IntValue (2), IntValue (4), DoubleValue (5.6), ListValue [], DictValue [(StringValue "64", BoolValue True), (StringValue "-39", BoolValue False), (StringValue "-34", BoolValue False), (StringValue "7", BoolValue True), (StringValue "-75", BoolValue False), (StringValue "10", BoolValue True), (StringValue "-46", BoolValue True)], IntValue (1)] [1, 2, 4, 1]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "b", DoubleValue (9.0)] [1, 2, 4, 6]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], ListValue [IntValue (5)], ListValue []] [9, 9]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (88), IntValue (89)], IntValue (9), ListValue [IntValue (2), StringValue "3", IntValue (2)]] [1, 9]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (8), IntValue (7), IntValue (8)], IntValue ((-1)), ListValue []] [8, (-1)]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], ListValue [IntValue (4)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue [IntValue (4)]] [5, (-7), 0]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (10), IntValue (9), ListValue [IntValue (5)], IntValue (10)] [1, 10, 9, 10]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [IntValue (0), IntValue (2), IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four"] [0, 2, 3, 6]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [ListValue [], ListValue [], ListValue [IntValue (5), IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue []] [9]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (4)], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (4)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (4), IntValue (6)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (4), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)]] [1, 9, 1]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], ListValue [IntValue (4)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2)), (StringValue "2", IntValue ((-85)))], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue [IntValue (4)]] [5, (-7), 0]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [IntValue (0), IntValue (2), IntValue (3), StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (10.26739187055086), StringValue "8", DoubleValue (9.0)] [0, 2, 3, 6]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [ListValue [BoolValue True, BoolValue True, BoolValue False, BoolValue False], IntValue (1), ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue []] [1, 8, 9, 9, 1]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [ListValue [IntValue (6), IntValue (5)]] []
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], StringValue "bb", ListValue [IntValue (5), IntValue (6), StringValue "7"], IntValue ((-7))] [5, (-7), 0, (-7)]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "3"]] [1, 9]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], IntValue (91), ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [91, 9, 1]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [IntValue (1), IntValue ((-8)), IntValue (4), ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (31), IntValue (0), StringValue "9", ListValue [IntValue (7), StringValue "8r"]] [1, (-8), 4, 31, 0]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False, ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"]], ListValue [], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False, ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"]], IntValue (9), ListValue [IntValue (9)]] [10, 9, 9, 9]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [ListValue [], IntValue (8), IntValue (8)] [8, 8]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (5), DictValue [(StringValue "six", IntValue (6))]] [2, 1, 5]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (4), IntValue (5), IntValue (5)], DictValue [], DictValue []] [1]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (8)] [8]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [IntValue (1), ListValue [], ListValue [], IntValue (8), IntValue (8), ListValue [IntValue (5)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (7), IntValue (8)]] [1, 8, 8, 9, 9]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue False, BoolValue True], IntValue (4), ListValue [IntValue (7), StringValue "8"], StringValue "", DictValue [], IntValue (1)] [1, 4, 4, 1]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [IntValue (6), IntValue (1), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (6), IntValue (8)], ListValue [IntValue (7), IntValue (8), IntValue (6), IntValue (8)], IntValue (7), ListValue [], IntValue (7)] [6, 1, 7, 7]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [IntValue (1), ListValue [], ListValue [], IntValue (8), IntValue (8), IntValue (49), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (7), IntValue (8)]] [1, 8, 8, 49, 9]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), NullValue, StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], IntValue ((-46)), DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0, (-46)]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], IntValue (9), IntValue (1), IntValue (9)] [1, 9, 1, 9]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (1), IntValue (9)], ListValue [BoolValue True, BoolValue False, BoolValue False, DoubleValue (2.160209422392441), StringValue "OCEUXUKZO", BoolValue False, IntValue (49), BoolValue True], ListValue [IntValue (1), IntValue (9)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (10), ListValue [IntValue (1), IntValue (9)], ListValue [IntValue (1), IntValue (9)]] [10, 10]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [IntValue (1), IntValue (2), IntValue (10), IntValue (4), DoubleValue (5.5), IntValue (6), StringValue "b", DoubleValue (9.0)] [1, 2, 10, 4, 6]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False]] [1, 8, 9, 9]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-34)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], BoolValue False] [5, (-34), 1]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], StringValue "bb", ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [ListValue [], IntValue (1), ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), NullValue, IntValue ((-7)), IntValue (0), IntValue (6), StringValue "a", StringValue "b", ListValue [], ListValue [DoubleValue (78.78537654009631)], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], NullValue, ListValue [IntValue (3), IntValue (4), IntValue (4)], ListValue [DoubleValue (78.78537654009631)], BoolValue False, StringValue "a"] [5, (-7), 0, 6]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (5), DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)]] [2, 1, 5]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (7), IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), IntValue (1), IntValue (9), ListValue [IntValue (7), IntValue (5), IntValue (6), IntValue (6)]] [1, 9, 1, 1, 9]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [ListValue [IntValue (2), StringValue "8", StringValue "3"], ListValue [IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "8", StringValue "3"], ListValue [IntValue (2), StringValue "8", StringValue "3"]] [9]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [IntValue (1), IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9", ListValue [IntValue (5), IntValue (6)], ListValue []] [1, 4]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (33), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (33), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (33), IntValue (8), IntValue (7), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (33), IntValue (4), IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (33), IntValue (8), IntValue (7), IntValue (6), IntValue (6)]] [9]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [ListValue [IntValue (2), StringValue "3", IntValue (2)]] []
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [IntValue (4), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9", ListValue []] [4, 4]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [StringValue "8seven", IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (5.6), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], ListValue [IntValue (3), IntValue (4)], NullValue, ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue []] [5, (-7), 1]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [ListValue [], IntValue (88), ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (8), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (8)], ListValue [IntValue (8), IntValue (8)], ListValue [IntValue (5)], ListValue []] [88, 9, 9]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", StringValue "sevefour", IntValue (3), DoubleValue (5.5), IntValue (6), BoolValue False, StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False, ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"]], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9)] [10, 9, 9, 9, 9]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue ((-6)), IntValue (1), IntValue (1), IntValue (9)] [1, 9, (-6), 1, 1, 9]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (7), IntValue (8)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [ListValue [IntValue (4)], IntValue (5), IntValue (8), ListValue [IntValue (4)]] [5, 8]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (7), IntValue (8)], ListValue []] [1, 8, 9, 9]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (8), IntValue (8)], IntValue (9), IntValue (1), IntValue (9), ListValue [], ListValue [IntValue (8), IntValue (8), IntValue (8)], IntValue (9)] [1, 8, 9, 1, 9, 9]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (6)]] [9, 1]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [StringValue "8seven", IntValue (2), BoolValue False, IntValue (2), IntValue (3), StringValue "four", IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seve", StringValue "8", DoubleValue (5.6), StringValue "8"] [2, 2, 3, 3, 6]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (4.38335732992138), ListValue [], DictValue [], IntValue (1), DoubleValue (4.38335732992138)] [1, 2, 4, 1]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [BoolValue False, BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, (-7), 0, 5]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (5), DictValue [(StringValue "six", IntValue (6))], StringValue "one"] [2, 1, 5]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [IntValue (1), IntValue (2), IntValue (10), IntValue (4), StringValue "b", DoubleValue (9.0)] [1, 2, 10, 4]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "8", IntValue (2)] [1, 2, 3, 6, 2]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [ListValue [StringValue "5", StringValue "5"], ListValue [StringValue "5", StringValue "5"], ListValue [StringValue "5", StringValue "5"], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [7]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [IntValue ((-85)), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [(-85)]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [IntValue (1), IntValue (10), ListValue [IntValue (2), StringValue "33", StringValue "3"], ListValue [IntValue ((-82)), IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], ListValue [IntValue (7), IntValue (2)], IntValue (9)] [1, 10, 9]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [DoubleValue ((-14.291974746911734)), DoubleValue (78.78537654009631), DoubleValue ((-64.85350532834121)), DoubleValue (9.0), DoubleValue (2.1936660852041427), DoubleValue (4.38335732992138), DoubleValue (10.26739187055086), DoubleValue (46.39190795333232), DoubleValue ((-64.85350532834121))], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue []] [9]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [ListValue [IntValue (1)], ListValue [StringValue "abc", StringValue "def"], ListValue [IntValue (1)]] []
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [IntValue (1), ListValue [IntValue (5), IntValue (5)], IntValue (10), IntValue (9), ListValue [IntValue (5), IntValue (5)]] [1, 10, 9]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [IntValue (1), ListValue [IntValue (4)], IntValue (0), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (7)], ListValue [IntValue (7), IntValue (8), IntValue (7)], IntValue (8)] [1, 0, 8]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5)], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (5)]] []
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [ListValue [IntValue (2), StringValue "gxqoouhnE3"], IntValue (6), ListValue [IntValue (2), StringValue "gxqoouhnE3"]] [6]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [BoolValue True, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 1]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [ListValue [], ListValue [], ListValue [IntValue (5), IntValue (5)], ListValue [DoubleValue ((-14.291974746911734)), DoubleValue (78.78537654009631), DoubleValue ((-64.85350532834121)), DoubleValue (9.0), DoubleValue (2.1936660852041427), DoubleValue (4.38335732992138), DoubleValue (10.26739187055086), DoubleValue (46.39190795333232), DoubleValue ((-64.85350532834121))], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))]] [9]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [BoolValue True, BoolValue False, BoolValue True, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], BoolValue False] [5, (-7), 1]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), IntValue (1), IntValue (5), IntValue (5)] [1, 1, 1, 5, 5]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [IntValue (2), StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [2, 6]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], ListValue []] [10, 9, 9, 9]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [IntValue (2), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (2), DictValue [(StringValue "six", IntValue (6))]] [2, 2]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [IntValue (1), ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [], ListValue []] [9]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], IntValue (5), DictValue [(StringValue "six", IntValue (6))], StringValue "one", ListValue [IntValue (1), IntValue (2), IntValue (3)]] [1, 5]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (5.47111118517439), StringValue "8", DoubleValue (9.0), DoubleValue (9.0)] [1, 2, 4, 6]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True]] [9, 9]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [IntValue (1), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4), IntValue (4), IntValue (4), IntValue (4), IntValue (4)] [1, 4, 1, 4, 4, 4, 4, 4]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [ListValue [IntValue (8)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (8)]] [1]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, 0, 5]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (32), IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (32), IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (5)], DictValue []] [1]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (5), IntValue (7), IntValue (6)], ListValue [IntValue (7), IntValue (88), IntValue (8)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (5), IntValue (7), IntValue (6)], ListValue [IntValue (2), StringValue "3", IntValue (2)]] [1]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), IntValue (0), ListValue [], DictValue [], IntValue (1)] [1, 2, 4, 0, 1]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [], IntValue (1), IntValue (4)] [1, 4, 1, 4]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (2)), (StringValue "b", IntValue (2)), (StringValue "aa", IntValue (3))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], IntValue (8), ListValue [DoubleValue ((-12.150421779464011)), DoubleValue (26.154702412083537), DoubleValue (5.6)], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), IntValue (51), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9)] [10, 8, 9, 9, 51, 9, 9]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8", IntValue (7)], StringValue "9", IntValue (7), StringValue "9", DictValue [], IntValue (1)] [1, 4, 7, 1]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [IntValue (1), IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", IntValue (1)] [1, 4, 1]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four", DoubleValue (9.0), IntValue (3)] [1, 2, 3, 6, 3]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [ListValue [], ListValue [], ListValue [IntValue (6)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (6)], IntValue (9), ListValue [IntValue (6)], ListValue [IntValue (6)], ListValue [IntValue (6)], ListValue []] [9]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [BoolValue True, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], StringValue "bb", ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue []] [5, (-7), 0]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", StringValue "9", DictValue [(StringValue "5.992347830691955", StringValue "cLcCOaRd")], IntValue (1)] [1, 4, 1]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (8)], IntValue (2), IntValue ((-1)), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (8)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (8)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)]] [2, (-1), 1]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [StringValue "8", StringValue "seven", StringValue "8"], ListValue [StringValue "8", StringValue "seven", StringValue "8"]] []
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)]] [1]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [IntValue (1), IntValue (2), IntValue (4), DoubleValue (5.6), ListValue [], DictValue [(StringValue "64", BoolValue True), (StringValue "-39", BoolValue False), (StringValue "-34", BoolValue False), (StringValue "7", BoolValue True), (StringValue "-75", BoolValue False), (StringValue "10", BoolValue True), (StringValue "-46", BoolValue True)], IntValue (1), IntValue (4)] [1, 2, 4, 1, 4]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [IntValue (1), ListValue [IntValue (2)], IntValue (10), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue ((-82)), IntValue (6)], ListValue [IntValue ((-82)), IntValue (6)], ListValue [IntValue (2)], ListValue [IntValue (2)], IntValue (9)] [1, 10, 9]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [ListValue [], ListValue [], ListValue [IntValue (5), IntValue (5)], ListValue [DoubleValue ((-14.291974746911734)), DoubleValue (78.78537654009631), DoubleValue ((-64.85350532834121)), DoubleValue (9.0), DoubleValue (2.1936660852041427), DoubleValue (4.38335732992138), DoubleValue (10.26739187055086), DoubleValue (46.39190795333232), DoubleValue ((-64.85350532834121))], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (5), IntValue (5)]] [9]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [IntValue (1), IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", IntValue ((-82)), IntValue (1)] [1, 4, (-82), 1]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [IntValue (1), ListValue [IntValue (5), IntValue (5)], IntValue (10), IntValue (9), ListValue [IntValue (5), IntValue (5)], IntValue (9)] [1, 10, 9, 9]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [ListValue [IntValue (5), IntValue (6)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [ListValue [IntValue (1), StringValue "2"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9", ListValue [IntValue (5)]] [1, 4, 1]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [IntValue (1), ListValue [IntValue (2), StringValue "cLcCOaRd"], ListValue [IntValue (8), IntValue (5), IntValue ((-82)), IntValue (6), IntValue (6)], ListValue [IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue ((-82)), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue ((-82)), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (2), StringValue "cLcCOaRd"], IntValue (1)] [1, 9, 1]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (6)], IntValue (1)] [1, 9, 1]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [IntValue (10), ListValue [], ListValue [IntValue (5)], ListValue [IntValue (9), IntValue (9)], IntValue (9), ListValue [], ListValue [IntValue (9), IntValue (9)], ListValue [BoolValue False, BoolValue False, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False], IntValue (9), ListValue [IntValue (9), IntValue (9)]] [10, 9, 9]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [IntValue (10), ListValue [IntValue (2), StringValue "33sixx", StringValue "3"], IntValue (10), ListValue [IntValue (2), StringValue "33sixx", StringValue "3"], ListValue [IntValue ((-82)), IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (2)], ListValue [IntValue (7), IntValue (2)], IntValue (9), IntValue (10)] [10, 10, 9, 10]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [ListValue [StringValue "5"], ListValue [StringValue "5"], IntValue (7), ListValue [IntValue (2), StringValue "3"], IntValue (7)] [7, 7]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [ListValue [], ListValue [], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (6)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (6)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue True]] [9]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [IntValue (1), ListValue [IntValue (5), IntValue (5), IntValue (5)], DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (5), IntValue (5), IntValue (5)], DictValue [(StringValue "-87.67350452877344", BoolValue False), (StringValue "26.154702412083537", BoolValue True), (StringValue "10.26739187055086", BoolValue False)], ListValue [IntValue (32), IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (5), IntValue (5), IntValue (5)], ListValue [IntValue (32), IntValue (1), IntValue (31), IntValue (2), IntValue (3), IntValue (1)], ListValue [IntValue (5), IntValue (5), IntValue (5)], DictValue []] [1]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [ListValue [BoolValue True, BoolValue True, BoolValue False, BoolValue False], IntValue (1), ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], IntValue (1)] [1, 8, 9, 9, 1]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [IntValue (1), IntValue (1), StringValue "3", IntValue (4), DoubleValue (4.38335732992138), ListValue [], DictValue [], IntValue (1), DoubleValue (4.38335732992138)] [1, 1, 4, 1]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (2), StringValue "3"]] [1, 9]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [(StringValue "82", StringValue "JEXjp"), (StringValue "89", StringValue "33sixx"), (StringValue "52", StringValue "rHiG"), (StringValue "37", StringValue "seven"), (StringValue "81", StringValue "a"), (StringValue "-17", StringValue "yPnTiQSee"), (StringValue "9", StringValue "EM"), (StringValue "46", StringValue "gxqoouhnE"), (StringValue "-8", StringValue "AFlfnbQj"), (StringValue "58", StringValue "")], DictValue [], DictValue [(StringValue "a", IntValue (2)), (StringValue "b", IntValue (2)), (StringValue "aa", IntValue (3))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "44", ListValue [StringValue "5", IntValue (6)], IntValue (7), IntValue (7)] [1, 7, 7]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [ListValue [StringValue "3", IntValue (4)], ListValue [StringValue "sixx", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "sixx", IntValue (5), StringValue "six"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [StringValue "oe", IntValue (2), IntValue (1), StringValue "one", ListValue [IntValue (1), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [2, 1]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (10), ListValue [IntValue (5), IntValue (6)]] [1, 10]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (46)], ListValue [IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (7), IntValue (8)]] [1]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue ((-56.438301600649005)), DoubleValue (5.5), IntValue (6), StringValue "8", DoubleValue (9.0)] [0, 2, 3, 6]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), BoolValue False, IntValue (1), StringValue "33", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 1]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [9]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (6), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (7), IntValue (8)]] [9, 1]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (88), IntValue ((-46))], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (88), IntValue ((-46))], ListValue [IntValue (88), IntValue ((-46))], IntValue (9), ListValue [IntValue (2), StringValue "3", IntValue (2)]] [1, 9]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", StringValue "9", DictValue [(StringValue "5.992347830691955", StringValue "cLcCOaRd"), (StringValue "-12.150421779464011", StringValue "cLRcCOaRd")], IntValue (1), ListValue []] [1, 4, 1]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [IntValue (10), ListValue [], ListValue [ListValue [StringValue "gKLFhi", StringValue "3", StringValue "rHiG", StringValue "three", StringValue "7", StringValue "KGNzr", StringValue "four"], BoolValue False, BoolValue True, DoubleValue (9.0), BoolValue False], IntValue (8), ListValue [DoubleValue ((-12.150421779464011)), DoubleValue (26.154702412083537), DoubleValue (5.6)], ListValue [IntValue (5)], ListValue [IntValue (9)], IntValue (9), IntValue (9), IntValue (6), ListValue [], ListValue [IntValue (9)], IntValue (9), ListValue [IntValue (9)], IntValue (9), ListValue [DoubleValue ((-12.150421779464011)), DoubleValue (26.154702412083537), DoubleValue (5.6)]] [10, 8, 9, 9, 6, 9, 9]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), NullValue, IntValue ((-7)), IntValue (0), IntValue (6), StringValue "a", StringValue "b", ListValue [], ListValue [DoubleValue (78.78537654009631)], ListValue [StringValue "AfNJ", StringValue "N", StringValue "VAsp", StringValue "XpdkWQlEq", StringValue "yPnTiQSeeb", StringValue "T", StringValue "voJZE", StringValue "a", StringValue "yPnTiQSeeb", StringValue "chs"], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], NullValue, ListValue [DoubleValue (78.78537654009631)], BoolValue False, StringValue "a"] [(-7), 0, 6]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [ListValue [], ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (7), IntValue (8)], ListValue [IntValue (5)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue ((-75)), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (0), IntValue (1), IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)]] [(-75), 0, 0, 1, 1]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [BoolValue False, BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5), IntValue ((-7))] [5, (-7), 0, 5, (-7)]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [ListValue [StringValue "3", StringValue "33", IntValue (4)], ListValue [IntValue (5)], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [ListValue [StringValue "2"], ListValue [StringValue "abc", StringValue "def"], ListValue [StringValue "2"]] []
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [ListValue [IntValue (2), StringValue "3"], IntValue (7), ListValue [IntValue (2), StringValue "3"], IntValue (7)] [7, 7]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [IntValue (2), IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (9.0), StringValue "four"] [2, 3, 6]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (8), IntValue ((-34))], ListValue [IntValue (5)], ListValue [], IntValue ((-17)), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9"] [1, 4, (-17)]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue False] []
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [ListValue [StringValue "5", StringValue "5"], ListValue [StringValue "5", StringValue "5"], ListValue [StringValue "5", StringValue "5"], IntValue (7), ListValue [IntValue (2), StringValue "3", StringValue "3"]] [7]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [ListValue [StringValue "3", IntValue (4)], ListValue [StringValue "XpdkWQlEq", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "XpdkWQlEq", IntValue (5), StringValue "six"], ListValue [StringValue "XpdkWQlEq", IntValue (5), StringValue "six"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [IntValue (1), ListValue [StringValue "33", IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "33", IntValue (2), StringValue "3"], StringValue "five", ListValue [StringValue "5", IntValue (6)], ListValue [StringValue "33", IntValue (2), StringValue "3"], IntValue (1)] [1, 1]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], StringValue "yPnTiQSee", IntValue (8), IntValue (4)] [4, 8, 4]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [IntValue (3), IntValue (0), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "four", IntValue (3), IntValue (6)] [3, 0, 2, 3, 6, 3, 6]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [IntValue (2), IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue ((-17)), IntValue (5)], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9", ListValue [IntValue ((-17)), IntValue (5)]] [2, 1, 4, 1]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], IntValue (1), IntValue (9)] [1, 1, 9]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [IntValue (1), ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue ((-6)), IntValue (1), IntValue (88), IntValue (9)] [1, (-6), 1, 88, 9]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [ListValue [StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "2"], ListValue [StringValue "eightabc", StringValue "def"]] []
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [ListValue [], ListValue [], ListValue [IntValue (5), IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (5)]] [9, 9]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (64), ListValue [IntValue (2), StringValue "3"], IntValue (7)] [1, 64, 7]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [IntValue ((-85)), ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (1), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (7), ListValue []] [(-85), 1, 7]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [IntValue (1), StringValue "33", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], IntValue (1), IntValue (4), IntValue (4), IntValue (4), IntValue (4), IntValue (4), ListValue []] [1, 4, 1, 4, 4, 4, 4, 4]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [ListValue [], IntValue (8), ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (10), ListValue [], ListValue [], ListValue []] [8, 9, 10]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [IntValue (1), ListValue [], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (5), IntValue (6)]] [1, 9]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [IntValue (1), ListValue [StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue ((-34)), ListValue [IntValue (7), IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (5), IntValue (6)]] [1, (-34)]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [StringValue "foneour", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0)] [6]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [ListValue [], ListValue [StringValue "abc", StringValue "def"], ListValue []] []
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [ListValue [IntValue (4)], ListValue [IntValue (5)], IntValue (9), ListValue [IntValue (4)], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (7), IntValue (8), IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [IntValue (1), ListValue [IntValue (4)], IntValue (9), ListValue [], IntValue (9), ListValue [], IntValue (9)] [1, 9, 9, 9]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8)], IntValue (2), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 2, 9]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (2), StringValue "3"]] [2, 0, 1]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [IntValue (1), IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], IntValue (0), ListValue [], IntValue (1), ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9"] [1, 1, 4, 0, 1]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [IntValue (1), IntValue (3), IntValue (3), StringValue "8", DoubleValue (5.5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (5.5), DoubleValue (9.0)] [1, 3, 3]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], IntValue ((-75)), IntValue (0), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (0), IntValue (1), IntValue (1), IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6)]] [(-75), 0, 0, 1, 1, 1]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5)]] [9]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8), IntValue (8)], ListValue [IntValue (5)]] [1]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [(StringValue "-70.36440522028158", StringValue "4"), (StringValue "5.5", StringValue "JGIGeY")], IntValue (1)] [1, 2, 4, 1]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (6), IntValue (8), IntValue (6), IntValue (5), IntValue (6), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1)] [1, 9, 1]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [ListValue [], IntValue (88), ListValue [], ListValue [IntValue (5)], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (8), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (5)], ListValue [IntValue (8), IntValue (8)], ListValue [IntValue (8), IntValue (8)], ListValue [IntValue (5)], ListValue [], IntValue (9)] [88, 9, 9, 9]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (4)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (8), IntValue (5), IntValue (8), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (2), StringValue "3"]] [1, 9, 1]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [IntValue (1), IntValue (2), StringValue "88KGNzr", IntValue (4), IntValue (0), ListValue [], DictValue [], IntValue (1)] [1, 2, 4, 0, 1]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [ListValue [StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [StringValue "2"], ListValue [StringValue "abc", StringValue "de", StringValue "def"]] []
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [ListValue [IntValue (4), IntValue (4)], IntValue (1), ListValue [IntValue (4), IntValue (4)], ListValue [IntValue (5)], IntValue (10), IntValue (9), IntValue (1), ListValue [IntValue (5)], IntValue (10)] [1, 10, 9, 1, 10]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [ListValue [], ListValue [], ListValue [BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (7), IntValue (8)], ListValue [BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], IntValue (9), ListValue [IntValue (6)], ListValue [BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True]] [9]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (8), IntValue (1)] [1, 8, 1]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [IntValue (1), IntValue ((-8)), ListValue [IntValue (7), IntValue (88), StringValue "8r"], IntValue (4), ListValue [IntValue (7), IntValue (88), StringValue "8r"], ListValue [], ListValue [IntValue (7), IntValue (88), StringValue "8r"], DictValue [], IntValue (31), IntValue (0), StringValue "9"] [1, (-8), 4, 31, 0]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (5)], IntValue (98), IntValue (2), ListValue [IntValue (4)], ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (5)], ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (5), IntValue (8), IntValue (1), IntValue (6), IntValue (5)]] [98, 2, 1]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [ListValue [IntValue (4), StringValue "six", IntValue (5), StringValue "six"], ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (4), StringValue "six", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (4), StringValue "six", IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (4), StringValue "six", IntValue (5), StringValue "six"]] []
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (8), IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (4)]] [1, 8, 1]
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [IntValue (1), IntValue (2), IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (1)] [1, 2, 3, 6, 1]
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue ((-1)), ListValue [IntValue (7), IntValue (8)]] [1, (-1)]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (7), StringValue "ilLfRiWjv8", StringValue "8"], ListValue [IntValue (8), IntValue ((-34))], ListValue [IntValue (5)], ListValue [], IntValue ((-17)), ListValue [IntValue (7), StringValue "ilLfRiWjv8", StringValue "8"], DictValue [], StringValue "9rHiG", StringValue "9"] [1, 4, (-17)]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [BoolValue False, BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", IntValue (51), ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], DictValue [(StringValue "twPZYf", IntValue (78)), (StringValue "oe", IntValue ((-17))), (StringValue "VAsp", IntValue (43)), (StringValue "bb", IntValue (54)), (StringValue "BuNS", IntValue (0)), (StringValue "PjdhPI", IntValue ((-34))), (StringValue "p", IntValue ((-91))), (StringValue "Zineqra", IntValue (7))], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5), IntValue ((-7))] [5, (-7), 0, 51, 5, (-7)]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [IntValue (1), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (88), IntValue (89)], ListValue [IntValue (88), IntValue (89)], IntValue (9), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [ListValue [StringValue "2"], ListValue [StringValue "2"], ListValue [StringValue "3", ListValue [IntValue (4), StringValue "5"]], ListValue [], ListValue [StringValue "abc", StringValue "def"], ListValue [StringValue "2"]] []
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [IntValue (1), ListValue [IntValue (2), IntValue (4), IntValue (3), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", DictValue [(StringValue "5.992347830691955", StringValue "cLcCOaRd"), (StringValue "-12.150421779464011", StringValue "cLRcCOaRd")], IntValue (1), ListValue [], ListValue [IntValue (2), IntValue (4), IntValue (3), IntValue (3)]] [1, 4, 1]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [IntValue (1), IntValue ((-8)), ListValue [IntValue (2), IntValue (3)], IntValue (37), IntValue (4), ListValue [IntValue (5)], ListValue [IntValue (7), StringValue "8r"], ListValue [], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (0), StringValue "9"] [1, (-8), 37, 4, 0]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [IntValue (1), StringValue "2", DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "78.78537654009631", BoolValue False), (StringValue "56.1614380073037", BoolValue False), (StringValue "-56.438301600649005", BoolValue False)], ListValue [IntValue (1), IntValue (2), IntValue (3)], StringValue "rjpWKmrF", ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue ((-1)))], DictValue [(StringValue "six", IntValue ((-1)))]] [1]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [IntValue (1), ListValue [], ListValue [], IntValue (8), IntValue (8), IntValue (49), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (8)], ListValue [IntValue (8)], ListValue [IntValue (8)]] [1, 8, 8, 49, 9]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [IntValue ((-46)), IntValue (2), IntValue (1), StringValue "one", DictValue [(StringValue "six", IntValue (6))]] [(-46), 2, 1]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [IntValue (1), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5), IntValue (5)], ListValue [IntValue (1), IntValue (31), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (5)], DictValue []] [1]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [DoubleValue ((-77.73982610929997)), DoubleValue (38.97150492748381), DoubleValue (5.5), DoubleValue ((-60.70727279859112))], DoubleValue (2.160209422392441), ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (3))], IntValue ((-8)), ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, (-7), 0, (-8), 5]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [ListValue [IntValue (8), IntValue (1), IntValue (6)], IntValue (2), IntValue ((-1)), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (8), IntValue (1), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (1), ListValue [IntValue (7), IntValue (8)]] [2, (-1), 1]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [IntValue (0), IntValue (2), IntValue (3), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "sveven", StringValue "88", StringValue "four"] [0, 2, 3, 6]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8), IntValue (8)], IntValue (8), IntValue (1)] [8, 1]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [ListValue [IntValue (5), IntValue (6), IntValue (5), IntValue (5), IntValue (5)], IntValue (8), ListValue [IntValue (5), IntValue (6), IntValue (5), IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (6), IntValue (5), IntValue (5), IntValue (5)], ListValue [IntValue (5), IntValue (6), IntValue (5), IntValue (5), IntValue (5)]] [8]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), DictValue [(StringValue "-8", IntValue ((-33))), (StringValue "31", IntValue (2)), (StringValue "2", IntValue ((-85)))], IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5)] [5, 0, 5]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [ListValue [IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (8), IntValue (8)] [8, 8]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [IntValue (1), ListValue [], IntValue (8), ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (10), ListValue []] [1, 8, 9, 9, 10]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [ListValue [], ListValue [], ListValue [IntValue (4)], ListValue [DoubleValue ((-14.291974746911734)), DoubleValue (78.78537654009631), DoubleValue ((-64.85350532834121)), DoubleValue (9.0), DoubleValue (2.1936660852041427), DoubleValue (4.38335732992138), DoubleValue (10.26739187055086), DoubleValue (46.39190795333232), DoubleValue ((-64.85350532834121))], ListValue [BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True], ListValue [IntValue (3), IntValue ((-82)), IntValue (4), IntValue ((-7)), IntValue ((-85))], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (4)], ListValue [IntValue (4)], ListValue [IntValue (4)], ListValue [], ListValue []] [9]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [IntValue (1), IntValue ((-8)), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [IntValue (7), StringValue "8r"], DictValue [], IntValue (0), StringValue "9"] [1, (-8), 4, 0]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [IntValue (1), ListValue [], ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (8)], IntValue (9), IntValue (9), ListValue [], ListValue [IntValue (8)], ListValue [IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [ListValue [], IntValue (1), ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [], ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [IntValue (7)], IntValue (9), ListValue [IntValue (7)]] [1, 9]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [BoolValue False, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), BoolValue True, StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [(StringValue "82", StringValue "JEXjp"), (StringValue "89", StringValue "33sixx"), (StringValue "52", StringValue "rHiG"), (StringValue "37", StringValue "seven"), (StringValue "81", StringValue "a"), (StringValue "-17", StringValue "yPnTiQSee"), (StringValue "9", StringValue "EM"), (StringValue "46", StringValue "gxqoouhnE"), (StringValue "-8", StringValue "AFlfnbQj"), (StringValue "58", StringValue "")], DictValue [], DictValue [(StringValue "a", IntValue (2)), (StringValue "b", IntValue (2)), (StringValue "aa", IntValue (3))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (1), ListValue [IntValue (4)], ListValue [IntValue (7), IntValue (8)]] [1, 9, 1]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", StringValue "JGIGeY3", StringValue "33", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [ListValue [], IntValue (1), ListValue [IntValue (3), IntValue (8), IntValue (4)], ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [IntValue (1), IntValue ((-8)), IntValue (4), ListValue [IntValue (7)], ListValue [IntValue (7)], ListValue [], ListValue [IntValue (7)], IntValue (31), IntValue (0), StringValue "9", ListValue [IntValue (7)], IntValue (4)] [1, (-8), 4, 31, 0, 4]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (1), StringValue "a", StringValue "b", ListValue [IntValue (10), DictValue [], BoolValue False, IntValue (6), IntValue ((-86)), DoubleValue (2.1936660852041427), BoolValue True, StringValue "six", StringValue "gRH"], ListValue [], DictValue [], ListValue [IntValue (3), IntValue (4)], NullValue, ListValue [IntValue (5), IntValue (6), StringValue "7"], ListValue [], ListValue []] [5, (-7), 1]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [IntValue (6), IntValue (2), ListValue [IntValue (33), IntValue (1), IntValue (3)], IntValue (1), StringValue "one", ListValue [IntValue (33), IntValue (1), IntValue (3)], DictValue [(StringValue "six", IntValue (6))], StringValue "one"] [6, 2, 1]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [IntValue (1), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5)], ListValue [], IntValue (4), ListValue [IntValue (7), StringValue "8"], StringValue "two", DictValue [], IntValue (1)] [1, 4, 4, 1]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [IntValue (1), IntValue (2), IntValue (4), StringValue "four", DoubleValue (5.5), IntValue (7), StringValue "8", DoubleValue (9.0)] [1, 2, 4, 7]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [ListValue [IntValue (8)], IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (4)], ListValue [IntValue (8)], ListValue [IntValue (8)]] [1]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [IntValue (1), IntValue ((-8)), IntValue (4), ListValue [IntValue (7)], ListValue [ListValue [IntValue ((-96)), DoubleValue ((-56.012823445328074)), StringValue "kWifGJ", ListValue [BoolValue True, BoolValue False, BoolValue False, BoolValue True]], StringValue "ZAzrtCG", DoubleValue (10.705168450500778)], ListValue [IntValue (7)], ListValue [], ListValue [IntValue (7)], IntValue (31), IntValue (0), StringValue "9", ListValue [IntValue (7)], IntValue (4)] [1, (-8), 4, 31, 0, 4]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [IntValue (2), ListValue [IntValue (2), StringValue "3", IntValue (2)], ListValue [IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [2, 9]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [IntValue (1), ListValue [], IntValue (8), ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [StringValue "", BoolValue False], ListValue [IntValue (7), IntValue (8)], ListValue [IntValue (7), IntValue (8)]] [1, 8, 9, 9]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [IntValue (0), IntValue (89), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (2), IntValue (2)] [0, 89, 2, 3, 6, 2, 2]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four", DoubleValue (9.0), IntValue (3), IntValue (2)] [1, 2, 3, 6, 3, 2]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [IntValue (1), ListValue [IntValue (2), IntValue (2), StringValue "3"], ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), IntValue (2), StringValue "3"], IntValue (1)] [1, 7, 1]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [BoolValue False, BoolValue False, IntValue ((-6)), BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), ListValue [IntValue (5), StringValue "7"], IntValue ((-7)), IntValue (0), StringValue "a", IntValue (51), ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], DictValue [(StringValue "twPZYf", IntValue (78)), (StringValue "oe", IntValue ((-17))), (StringValue "VAsp", IntValue (43)), (StringValue "bb", IntValue (54)), (StringValue "BuNS", IntValue (0)), (StringValue "PjdhPI", IntValue ((-34))), (StringValue "p", IntValue ((-91))), (StringValue "Zineqra", IntValue (7))], ListValue [IntValue (5), StringValue "7"], ListValue [IntValue (5), StringValue "7"], IntValue (5), IntValue ((-7))] [(-6), 5, (-7), 0, 51, 5, (-7)]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [BoolValue True, BoolValue False, IntValue (1), DoubleValue (1.0), StringValue "1", ListValue [IntValue (1)], DictValue [(StringValue "1", IntValue (1))], NullValue] [1]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [NullValue] []
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [IntValue (1), IntValue (2), IntValue (3), BoolValue True, BoolValue False] [1, 2, 3]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [IntValue (0), DoubleValue (0.0), StringValue "0", BoolValue False] [0]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3), IntValue (3)] [3, 3, 3, 3, 3, 3, 3, 3, 3, 3]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [IntValue (1), IntValue (2), IntValue (3), NullValue, IntValue (4), IntValue (5), NullValue, IntValue (6)] [1, 2, 3, 4, 5, 6]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [DictValue [], ListValue [], StringValue ""] []
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [NullValue, BoolValue True, BoolValue False, StringValue "", DictValue [], ListValue [], StringValue "", ListValue []] []
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [DoubleValue (1.23), StringValue "1", IntValue (18), IntValue (15), IntValue (83)] [18, 15, 83]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [IntValue (99999999999999999999999), IntValue ((-99999999999999999999999))] [99999999999999999999999, (-99999999999999999999999)]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue []] []
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, ListValue []] [1, 2, 4]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [1]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0)] [2, 3, 5]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four"] [2, 3, 5]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [IntValue (1), StringValue "2", DictValue [], DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [1]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False] [0, 2, 4]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue []] [1]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "e", IntValue (4))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue []] []
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [61, 7]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [BoolValue True, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [IntValue (61), ListValue [StringValue "3"], ListValue [StringValue "3"], StringValue "4", ListValue [IntValue (6)], IntValue (7)] [61, 7]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [15, 4]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue []] []
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False] []
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (9.0)] [1, 2, 3, 6]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [IntValue (1), DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "HGqT", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue []] [1]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2"), (StringValue "2", IntValue (6))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue [], StringValue "2"] [1]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False] []
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "three", ListValue [IntValue (3), IntValue (1), StringValue "ffour"]), (StringValue "5", ListValue [IntValue (3), IntValue (1), StringValue "ffour"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [0]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue []] []
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)]] [0, 2, 4]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [IntValue (1), DictValue [(StringValue "2", StringValue "def"), (StringValue "32", StringValue "e"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "-77", StringValue "KrbucqKYo"), (StringValue "3", StringValue "4"), (StringValue "-7", StringValue "cwhDbmHbxo"), (StringValue "88", StringValue "3"), (StringValue "-39", StringValue "b")], ListValue [IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue []] [1]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [ListValue [IntValue (1), IntValue (3)], StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5)]] []
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)]] [0, 2, 4]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, DoubleValue (5.6)] [1, 2, 4]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], BoolValue False] [5, (-7), 0]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9)] [1, 9]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue ((-77))]] [0]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4, 61]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue True, ListValue []] [1, 2, 4]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], DictValue [(StringValue "5.6", DoubleValue (37.306238284726476)), (StringValue "35.50077440707028", DoubleValue (0.7145384384689315)), (StringValue "9.0", DoubleValue (77.33841772040307))], NullValue] [5, (-7), 0]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue False] []
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False] []
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [BoolValue True, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (6), StringValue "7"], ListValue [IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [DictValue [(StringValue "three", ListValue [IntValue (3)])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), DoubleValue (8.103551238465293), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four"] [2, 3, 5]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, DictValue []] [0, 2, 4]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "three", ListValue [IntValue (3), IntValue (1), StringValue "ffour"]), (StringValue "5", ListValue [IntValue (3), IntValue (1), StringValue "ffour"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [ListValue [StringValue "3"], IntValue (1), ListValue [StringValue "3"], StringValue "cusZwMFvpu", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [1, 7]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [DictValue [(StringValue "EWGKODI", BoolValue True), (StringValue "3", BoolValue False), (StringValue "fd", BoolValue False), (StringValue "cwhDbmHbxo", BoolValue False), (StringValue "pZrsjm", BoolValue False), (StringValue "bdef", BoolValue True)], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (5)] [2, 3, 5, 5]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (3), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0)] [2, 3, 3]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [IntValue (1), DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "HGqT", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (5)], DictValue []] [1]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "-43", IntValue (81)), (StringValue "20", IntValue (9)), (StringValue "2", IntValue ((-45))), (StringValue "-87", BoolValue True)], StringValue "2"] [1]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), DoubleValue (1.050449309718769), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [(StringValue "-58", StringValue "three")], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4, 61]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue False), (StringValue "9.0", BoolValue False), (StringValue "-8.01599287644595", BoolValue True), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True)], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), StringValue "seven", DoubleValue (9.0), StringValue "four"] [1, 2, 3]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)]] [1]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [(StringValue "-58", StringValue "three")], BoolValue True, BoolValue False, DictValue [(StringValue "-58", StringValue "three")]] [0, 2, 4, 61]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62")], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62")], DictValue []] []
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)]] [0]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))]] []
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "7")], DictValue []] []
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), IntValue ((-77)), ListValue [], DictValue [], BoolValue True, BoolValue False, DoubleValue (5.6)] [1, 2, 4, (-77)]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), DoubleValue (8.103551238465293), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (2)] [2, 3, 5, 2]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [], DictValue [(StringValue "five", StringValue "66"), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [IntValue (1), StringValue "2", DictValue [(StringValue "35.50077440707028", BoolValue False), (StringValue "-15.842422215662566", BoolValue True), (StringValue "35.28128866609691", BoolValue False), (StringValue "48.26663824348839", BoolValue False), (StringValue "37.306238284726476", BoolValue False), (StringValue "8.103551238465293", BoolValue False), (StringValue "71.56718429097134", BoolValue False), (StringValue "5.6", BoolValue False)], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)]] [1]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [IntValue (1), DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6)), (StringValue "sthree", IntValue (6))], DictValue [(StringValue "six", IntValue (6)), (StringValue "sthree", IntValue (6))], DictValue [(StringValue "-43", IntValue (81)), (StringValue "20", IntValue (9)), (StringValue "2", IntValue ((-45))), (StringValue "-87", BoolValue True)], StringValue "2"] [1]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] [1, 29]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [IntValue (0), StringValue "2", DictValue [], DictValue [(StringValue "5", BoolValue False)], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [0]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True] []
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)], StringValue "2"] [0]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (5), DoubleValue (5.5), IntValue (5)] [2, 3, 5, 5, 5]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue []] []
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "22")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue []] []
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", ListValue [], ListValue []] [15, 4]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5)]] [1, 29]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (6)] [61, 6]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "2"), (StringValue "9", StringValue "ZFWxOITt")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "2"), (StringValue "9", StringValue "ZFWxOITt")]] []
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (5)], ListValue [IntValue (5)], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (9), IntValue (4)]] [1, 9, 9]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "wsYK", IntValue (0)] [0]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [IntValue (61), IntValue (62), ListValue [StringValue "3"], ListValue [StringValue "3"], StringValue "4", ListValue [IntValue (6)], IntValue (7)] [61, 62, 7]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)]] [1, 29]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3)]] [0]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [IntValue (7), StringValue "8"], StringValue "9", ListValue [], ListValue [], ListValue []] [15, 4]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (8.103551238465293), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (2)] [2, 3, 5, 2]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue [], StringValue "2", StringValue "2", ListValue [IntValue (1), IntValue (2), IntValue (3)]] [1]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "77"], IntValue (0)] [5, (-7), 0, 0]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True] []
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [], IntValue (29), BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4, 61, 29]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [IntValue (1), IntValue (2), IntValue (3), IntValue (88), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0)] [1, 2, 3, 88, 6]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (5.6), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [(StringValue "cgvOtL", IntValue (94)), (StringValue "NK", IntValue (38)), (StringValue "", IntValue (93)), (StringValue "gRqSI", IntValue (4))], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [ListValue [IntValue (2), StringValue "3"], IntValue (7), StringValue "KrbucqKYo", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [7, 7]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [ListValue [IntValue (2), StringValue "3"], IntValue (7), StringValue "KrbucqKYo", ListValue [StringValue "5", IntValue (6)], IntValue (7), IntValue (7)] [7, 7, 7]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [], ListValue [StringValue "8"], StringValue "9", ListValue [], ListValue [IntValue ((-52)), IntValue (39), IntValue ((-77)), IntValue ((-85)), IntValue ((-31)), IntValue ((-73)), IntValue ((-27))], ListValue []] [15, 4]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [IntValue (20), IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (9), IntValue (4)], ListValue [IntValue (9), IntValue (4)], ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8)], IntValue (9), IntValue (9), ListValue [IntValue (7), IntValue (8)]] [20, 1, 9, 9]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue False, BoolValue True] []
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4, 61]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True] []
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue []] []
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [IntValue (0), BoolValue False, StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 4, 61]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue []] []
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)]] [0]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5))], DictValue [], DictValue [(StringValue "five", IntValue (5))]] []
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5"), (StringValue "3", StringValue "VcusZwMFvpuf")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (15), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [BoolValue False, NullValue, IntValue (5), IntValue ((-6)), IntValue (0), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], DictValue [(StringValue "5.6", DoubleValue (37.306238284726476)), (StringValue "35.50077440707028", DoubleValue (0.7145384384689315)), (StringValue "9.0", DoubleValue (77.33841772040307))], NullValue] [5, (-6), 0]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [IntValue (1), ListValue [IntValue (5), IntValue (6)], ListValue [], DictValue [], StringValue "9"] [1]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue []] []
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [StringValue "5", IntValue (6)]] [61, 7]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), IntValue (8)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "7")], DictValue []] []
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (32), IntValue (4)], ListValue [IntValue (3), IntValue (32), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], DictValue [(StringValue "5.6", DoubleValue (37.306238284726476)), (StringValue "35.50077440707028", DoubleValue (0.7145384384689315)), (StringValue "9.0", DoubleValue (77.33841772040307))], NullValue] [5, (-7), 0]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), DoubleValue (8.103551238465293), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (2), StringValue "four"] [2, 3, 5, 2]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [BoolValue True, BoolValue False, NullValue, IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5))], DictValue []] []
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "77"], IntValue (0)] [5, (-7), 0, 0]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [ListValue [IntValue (2), StringValue "3"], IntValue (7), StringValue "cgvOtL", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [7, 7]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [DictValue [], IntValue (1), DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "HGqT", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [], DictValue []] [1]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [BoolValue False, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (6), StringValue "7"], ListValue [IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (64), IntValue (31), IntValue ((-57)), IntValue (6), IntValue (20)], ListValue [IntValue (15), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [IntValue (1), ListValue [DoubleValue (5.6), DoubleValue ((-91.64995486742458)), DoubleValue (36.87380586293398), DoubleValue ((-39.73466216049497)), DoubleValue ((-97.4543891854423)), DoubleValue ((-34.863898336778206)), DoubleValue (77.9888126831583), DoubleValue (1.3)], IntValue (2), StringValue "3", DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue True, ListValue [DoubleValue ((-63.32672563437423)), StringValue "one"], ListValue [], ListValue []] [1, 2]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [DictValue [(StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [IntValue ((-1)), StringValue "2", DictValue [], DictValue [(StringValue "a", IntValue (20))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [(-1)]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [BoolValue False, NullValue, IntValue (5), IntValue ((-6)), IntValue (0), StringValue "a", StringValue "b", DictValue [(StringValue "59.31892072989703", StringValue "vbiLqOQgc"), (StringValue "0.7145384384689315", StringValue "cDHYdLb"), (StringValue "18.49102083179814", StringValue "VcusZwMFvpuf"), (StringValue "-63.32672563437423", StringValue "9")], DictValue [(StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], DictValue [(StringValue "5.6", DoubleValue (37.306238284726476)), (StringValue "35.50077440707028", DoubleValue (0.7145384384689315)), (StringValue "9.0", DoubleValue (77.33841772040307))], NullValue] [5, (-6), 0]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True] []
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (3)] [1, 2, 3, 6, 3]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [IntValue (1), StringValue "2", DictValue [], DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], IntValue (1)] [1, 1]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [], DictValue []] []
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True] []
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))]] []
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [], StringValue "2"] [1]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [IntValue (1), DictValue [(StringValue "2", StringValue "def"), (StringValue "32", StringValue "e"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "-77", StringValue "KrbucqKYo"), (StringValue "3", StringValue "4"), (StringValue "-7", StringValue "cwhDbmHbxo"), (StringValue "88", StringValue "3"), (StringValue "-39", StringValue "b")], ListValue [IntValue (2), IntValue (3)], DictValue [(StringValue "six", IntValue (1))], DictValue [(StringValue "six", IntValue (1))], DictValue []] [1]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [DictValue [(StringValue "three", ListValue [IntValue (3)])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "ffoursix", BoolValue False)], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "ffoursix", BoolValue False)], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4), IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [], DictValue [], DictValue [], DictValue []] []
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [IntValue (1), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, DoubleValue (5.6)] [1, 4]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), DoubleValue (8.103551238465293), IntValue (4), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "four"] [2, 3, 4]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [IntValue ((-1)), StringValue "2", DictValue [], DictValue [(StringValue "a", IntValue (20))], IntValue ((-57)), ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)]] [(-1), (-57)]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))]] [0]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [], ListValue [IntValue (5), StringValue "six"]] []
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"]] []
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], IntValue (29), BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], BoolValue False] [2, 4, 29]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [IntValue (1), StringValue "five", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "-43", IntValue (81)), (StringValue "20", IntValue (9)), (StringValue "2", IntValue ((-45))), (StringValue "-87", BoolValue True)], StringValue "2"] [1]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [IntValue (0), StringValue "2", StringValue "22", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))]] [0]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [ListValue [IntValue (1), IntValue (3)], StringValue "M2", DictValue [], ListValue [IntValue (4), IntValue (5)]] []
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [IntValue (15), IntValue (4), ListValue [], ListValue [IntValue (7), StringValue "8"], DictValue [], StringValue "9"] [15, 4]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), IntValue ((-77)), ListValue [], DictValue [], BoolValue True, BoolValue False, DoubleValue (5.6), IntValue (4)] [1, 2, 4, (-77), 4]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], BoolValue False] [0, 2, 4]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "wsYK"] []
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)]] [1]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue []] []
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62")], DictValue [(StringValue "83.22791903415117", DoubleValue ((-63.32672563437423))), (StringValue "86.22528389061216", ListValue [DoubleValue ((-26.363205548902727))]), (StringValue "18.49102083179814", ListValue []), (StringValue "-51.84107482467499", BoolValue False), (StringValue "12.372679952362972", IntValue (49))]] []
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [StringValue "5", IntValue (6)]] [1, 7]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue False, BoolValue True, BoolValue False] []
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [IntValue (1), StringValue "2", DictValue [], DictValue [(StringValue "six", IntValue (6))], DictValue [], StringValue "2"] [1]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", IntValue (6), StringValue "5"], ListValue [StringValue "5", IntValue (6), StringValue "5"], IntValue (7), ListValue [StringValue "5", IntValue (6), StringValue "5"]] [1, 7]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [IntValue ((-84)), IntValue ((-31)), IntValue (49), IntValue (4)], ListValue [], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "KrbucqKYo2", DictValue [], StringValue "2"] [1]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [IntValue (1), ListValue [DoubleValue (5.6), DoubleValue ((-91.64995486742458)), DoubleValue (36.87380586293398), DoubleValue ((-39.73466216049497)), DoubleValue ((-97.4543891854423)), DoubleValue ((-34.863898336778206)), DoubleValue (77.9888126831583), DoubleValue (1.3)], IntValue (2), StringValue "3", DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue True, ListValue [DoubleValue ((-63.32672563437423)), StringValue "one"], ListValue []] [1, 2]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (2), StringValue "four"]), (StringValue "thrree", ListValue [IntValue (2), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "three", ListValue [IntValue (2), StringValue "four"]), (StringValue "thrree", ListValue [IntValue (2), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue []] []
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "three", ListValue [IntValue (3), IntValue (1), StringValue "ffour"]), (StringValue "5", ListValue [IntValue (3), IntValue (1), StringValue "ffour"])], DictValue [(StringValue "eighEWGKODIt", IntValue (62)), (StringValue "UgeMtOIu", IntValue (84)), (StringValue "H", IntValue (2)), (StringValue "yuCTQ", IntValue ((-52))), (StringValue "KXZN", IntValue (62)), (StringValue "vbiLqOQgc", IntValue (6)), (StringValue "SIPe", IntValue (73)), (StringValue "a", IntValue (21)), (StringValue "7", IntValue (17))], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue ((-27)))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue ((-27)))], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue ((-27)))]] []
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", DoubleValue (9.0), StringValue "four", IntValue (5), DoubleValue (5.5), IntValue (5)] [2, 3, 5, 5, 5]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (7))], DictValue [], DictValue [(StringValue "five", StringValue "66"), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (7))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (7))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (7))]] []
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [IntValue (1), StringValue "2", DictValue [(StringValue "abc", DoubleValue ((-27.569606066450092)))], DictValue [(StringValue "six", IntValue (6))], IntValue (2), StringValue "2"] [1, 2]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [IntValue (1), IntValue (2), IntValue (3), IntValue (88), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "seven"] [1, 2, 3, 88, 6]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True] []
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7))), (StringValue "2", IntValue ((-31)))], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (9.88644526278784), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four"] [2, 3, 5]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True] []
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [DoubleValue (5.6), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (5), IntValue (3)] [2, 3, 5, 5, 3]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "22", DictValue [(StringValue "six", IntValue (6))], IntValue (1)] [1, 29, 1]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [IntValue (1), ListValue [IntValue (2), IntValue (3)], StringValue "2", DictValue [], DictValue [], ListValue [IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], IntValue (1)] [1, 1]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [StringValue "a", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "-43", IntValue (81)), (StringValue "20", IntValue (9)), (StringValue "2", IntValue ((-45))), (StringValue "-87", BoolValue True)], StringValue "2", DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62")], DictValue []] []
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [IntValue (0), StringValue "2", StringValue "22", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (2), IntValue (3)], ListValue [IntValue (1), IntValue (2), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))]] [0]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-84)), IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue ((-84)), IntValue (49), IntValue (4)], ListValue []] []
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (6)], IntValue (9), ListValue [IntValue (7), IntValue (8)]] [1, 9]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue False), (StringValue "9.0", BoolValue False), (StringValue "-8.01599287644595", BoolValue True), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True)], DictValue [], DictValue []] []
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [], DictValue [], DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (15), IntValue (81), BoolValue False]] []
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [ListValue [IntValue (1), IntValue (3)], StringValue "three", DictValue [], ListValue [IntValue (4), IntValue (5)]] []
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [BoolValue True, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [ListValue [BoolValue False, StringValue "3", IntValue (9), IntValue (6), BoolValue True, BoolValue True, DoubleValue ((-15.842422215662566)), IntValue (79)], ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-84)), IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue ((-84)), IntValue (49), IntValue (4)], ListValue []] []
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [IntValue ((-1)), StringValue "2", DictValue [], DictValue [(StringValue "a", IntValue (20))], IntValue ((-57)), ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "a", IntValue (20))]] [(-1), (-57)]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [IntValue (20), IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (9), IntValue (3)], ListValue [IntValue (9), IntValue (3)], ListValue [IntValue (9), IntValue (3)], ListValue [], ListValue [], ListValue [IntValue (7), IntValue (8), IntValue (7)], IntValue (9), IntValue (9), ListValue [IntValue (7), IntValue (8), IntValue (7)]] [20, 1, 9, 9]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [DoubleValue (75.4577532294401)] []
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [IntValue (1), ListValue [IntValue (2), StringValue "3"], ListValue [IntValue (5), IntValue (6)], IntValue (1)] [1, 1]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "b", DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, DictValue [], ListValue []] [0, 2, 4]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "three", IntValue (3))]] [1, 29]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue (1), StringValue "2"]] []
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [IntValue (2), StringValue "eighEWGKODIt", IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), DoubleValue (35.50077440707028), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (5)] [2, 3, 5, 5]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [IntValue (0), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [(StringValue "-58", StringValue "three")], BoolValue True, BoolValue False, DictValue [(StringValue "-58", StringValue "three")]] [0, 4, 61]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [], StringValue "2", DictValue [], StringValue "2", ListValue [IntValue (4), IntValue (5)]] [1]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "7")], DictValue [(StringValue "anNy", BoolValue False), (StringValue "L", BoolValue True), (StringValue "GNjA", BoolValue False), (StringValue "six", BoolValue True), (StringValue "one", BoolValue False), (StringValue "bBHMqFdc", BoolValue True)], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [IntValue (1), ListValue [IntValue (2), IntValue (3)], DictValue [], DictValue [], DictValue []] [1]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "5", IntValue (6), StringValue "5"], IntValue (7), ListValue [StringValue "5", IntValue (6), StringValue "5"]] [61, 7]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [BoolValue True, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), DoubleValue (0.643208239507049), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (6), StringValue "7"], ListValue [IntValue (6), StringValue "7"], IntValue ((-7))] [5, (-7), 0, (-7)]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), DictValue [(StringValue "cgvOtL", IntValue (94)), (StringValue "NK", IntValue (38)), (StringValue "", IntValue (93)), (StringValue "gRqSI", IntValue (4))], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [IntValue (0), StringValue "2", StringValue "22", DictValue [], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))]] [0]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), IntValue (2)] [2, 3, 5, 2]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [StringValue "5", IntValue (6)], ListValue [StringValue "3"]] [1, 7]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [IntValue (1), DictValue [(StringValue "-97.4543891854423", BoolValue False), (StringValue "-49.66051645096719", BoolValue True), (StringValue "-63.32672563437423", BoolValue False), (StringValue "13.184526524844827", BoolValue True), (StringValue "90.21171391091707", BoolValue True), (StringValue "-21.76423177612179", BoolValue True)], DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "HGqT", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88))], DictValue [(StringValue "six", IntValue ((-6)))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (5), IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue ((-6)))], ListValue [IntValue (5), IntValue (4), IntValue (5)], DictValue []] [1]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (8.103551238465293), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (2)] [2, 3, 2]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DoubleValue (4.857451407639946), DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1))]] []
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [IntValue (0), BoolValue False, StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), BoolValue True, StringValue "", DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 4, 61]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [IntValue (1), IntValue (2), IntValue (3), IntValue (88), DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), StringValue "seven"] [1, 2, 3, 88, 6]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [BoolValue True, BoolValue False, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (5.6), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [(StringValue "cgvOtL", IntValue (94)), (StringValue "NK", IntValue (38)), (StringValue "", IntValue (93)), (StringValue "gRqSI", IntValue (4))], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 2, 4]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [IntValue (1), StringValue "2", DictValue [], DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], IntValue (1)] [1, 1]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [IntValue (1), ListValue [DoubleValue (5.6), DoubleValue ((-91.64995486742458)), DoubleValue (36.87380586293398), DoubleValue ((-39.73466216049497)), DoubleValue ((-97.4543891854423)), DoubleValue ((-34.863898336778206)), DoubleValue (77.9888126831583), DoubleValue (1.3)], IntValue (2), StringValue "3", DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue True, ListValue [DoubleValue ((-63.32672563437423)), StringValue "one", DoubleValue ((-63.32672563437423))], ListValue [], BoolValue True] [1, 2]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [ListValue [IntValue (2), StringValue "3"], IntValue (7), StringValue "cgvOtL", ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [IntValue (2), StringValue "3"]] [7, 7]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4), IntValue (4)], ListValue [IntValue (5), StringValue "six"]] []
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [StringValue "9ieight", IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), StringValue "8", IntValue (7)], ListValue [], ListValue [IntValue (7), StringValue "8", IntValue (7)], DictValue [], StringValue "9"] [15, 4]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [IntValue (1), StringValue "2", IntValue (5), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "three", IntValue (3))]] [1, 5]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], IntValue (5)] [5, (-7), 0, 5]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [BoolValue True, BoolValue False, NullValue, DoubleValue (0.7145384384689315), IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (6), StringValue "7"], ListValue []] [5, (-7), 0]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [IntValue (1), ListValue [DoubleValue (5.6), DoubleValue ((-91.64995486742458)), DoubleValue (36.87380586293398), DoubleValue ((-39.73466216049497)), DoubleValue ((-97.4543891854423)), DoubleValue ((-34.863898336778206)), DoubleValue (77.9888126831583), DoubleValue (1.3)], IntValue (2), StringValue "3", DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue True, ListValue [DoubleValue ((-63.32672563437423)), StringValue "one"], ListValue [], ListValue [], BoolValue True] [1, 2]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (8.103551238465293), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), StringValue "four", IntValue (2), StringValue "four"] [2, 3, 5, 2]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [IntValue (1), StringValue "2", DictValue [], DictValue [(StringValue "six", IntValue (5))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (5))], DictValue [], StringValue "2"] [1]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [], StringValue "2", StringValue "2"] []
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [IntValue ((-58)), IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue True, IntValue (4)] [(-58), 0, 2, 4, 4]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "5", StringValue "piG", IntValue (6)], IntValue (7)] [61, 7]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (4), IntValue ((-7)), NullValue, IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], IntValue (5)] [4, (-7), 0, 5]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "ei"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "ei"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6"), (StringValue "9", IntValue ((-7)))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))]] []
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [BoolValue False, NullValue, IntValue (5), IntValue ((-6)), IntValue (0), StringValue "a", StringValue "b", DictValue [], StringValue "bbdef", DictValue [(StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], DictValue [(StringValue "5.6", DoubleValue (37.306238284726476)), (StringValue "35.50077440707028", DoubleValue (0.7145384384689315)), (StringValue "9.0", DoubleValue (77.33841772040307))], NullValue] [5, (-6), 0]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue ((-27)), IntValue (5), StringValue "six"], ListValue [IntValue ((-27)), IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "88", StringValue "seven", StringValue "8"], ListValue [IntValue (15), IntValue (81), BoolValue False]] []
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "7")], DictValue [(StringValue "anNy", BoolValue False), (StringValue "L", BoolValue True), (StringValue "GNjA", BoolValue False), (StringValue "six", BoolValue True), (StringValue "one", BoolValue False), (StringValue "bBHMqFdc", BoolValue True)], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")]] []
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (2), DoubleValue (5.5), IntValue (2)] [1, 2, 3, 6, 2, 2]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [BoolValue True, BoolValue False, NullValue, IntValue (5), IntValue ((-7)), IntValue (0), StringValue "a", StringValue "b", ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"]] [5, (-7), 0]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [IntValue (1), ListValue [IntValue (2), StringValue "3"], StringValue "ZFWxOITt", ListValue [StringValue "5", IntValue (6)], IntValue (7)] [1, 7]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", StringValue "5"], ListValue [StringValue "5", StringValue "5"], IntValue (7), ListValue [StringValue "5", StringValue "5"]] [1, 7]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [IntValue (1), IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "three", IntValue (3))]] [1, 29]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [IntValue (1), StringValue "2", DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (4), IntValue (5)]] [1]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [IntValue (0), BoolValue False, StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (49.594049472095335), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), ListValue [DoubleValue (79.39385924319336), DoubleValue (49.594049472095335), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 4, 61]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "-48.36360896397747", DoubleValue (37.306238284726476)), (StringValue "9.0", DoubleValue (0.7145384384689315)), (StringValue "43.68781663560574", DoubleValue (75.06494853429405)), (StringValue "-27.569606066450092", DoubleValue (37.306238284726476))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [], DictValue [], DictValue [], DictValue []] []
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [], IntValue (29), BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True)], BoolValue False] [0, 2, 4, 61, 29]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [IntValue (2), IntValue (3), StringValue "four", DoubleValue (5.5), DoubleValue (8.103551238465293), IntValue (4), StringValue "seven", IntValue (1), StringValue "8", DoubleValue (9.0), StringValue "four"] [2, 3, 4, 1]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [IntValue (2), StringValue "four", DoubleValue (5.5), IntValue (5), StringValue "seven", StringValue "8", DoubleValue (9.0), DoubleValue (9.0), IntValue (2)] [2, 5, 2]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4), StringValue "3"], ListValue [IntValue (5), StringValue "six"], ListValue []] []
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue False), (StringValue "9.0", BoolValue False), (StringValue "-8.01599287644595", BoolValue True), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True)], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [IntValue (1), StringValue "2", DictValue [], DictValue [(StringValue "-49.66051645096719", IntValue ((-73))), (StringValue "13.184526524844827", IntValue ((-31))), (StringValue "-97.4543891854423", IntValue (15)), (StringValue "78.9818831196215", BoolValue False), (StringValue "-39.73466216049497", IntValue ((-35))), (StringValue "75.06494853429405", IntValue ((-33))), (StringValue "-13.880147275038041", IntValue (53)), (StringValue "97.93873630636239", IntValue ((-36)))], ListValue [IntValue (4), IntValue (5)], DictValue [], StringValue "2", DictValue []] [1]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [IntValue (0), StringValue "2", ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], ListValue [IntValue (4), IntValue (5)]] [0]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [IntValue (1), IntValue (2), IntValue (2), StringValue "four", DoubleValue (5.5), IntValue (6), StringValue "seven", DoubleValue (9.0)] [1, 2, 2, 6]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [DictValue [(StringValue "one", IntValue (1)), (StringValue "def", IntValue ((-36)))], DictValue [(StringValue "one", IntValue (1)), (StringValue "def", IntValue ((-36)))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "one", IntValue (1)), (StringValue "def", IntValue ((-36)))], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1)), (StringValue "def", IntValue ((-36)))]] []
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [IntValue (1), StringValue "2", IntValue (29), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "22", DictValue [(StringValue "six", IntValue (39))], DictValue [(StringValue "six", IntValue (39))]] [1, 29]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [StringValue "9ieight", IntValue (15), ListValue [IntValue (2), IntValue (3)], IntValue (4), ListValue [IntValue (5), IntValue (6)], ListValue [IntValue (7), StringValue "8", IntValue (7)], ListValue [], ListValue [IntValue (7), StringValue "8", IntValue (7)], DictValue [], DictValue []] [15, 4]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], BoolValue True, BoolValue False, DictValue [], ListValue []] [0, 2, 4]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [DictValue [(StringValue "Euq", DoubleValue ((-51.268307787490144))), (StringValue "gn", DoubleValue (43.68781663560574)), (StringValue "gRqSI", DoubleValue ((-13.324245400181894))), (StringValue "XgKdCCzUpb", DoubleValue ((-90.43508845946826))), (StringValue "kZqixRtNtY", DoubleValue ((-81.52388939145081))), (StringValue "SLGdJC", DoubleValue (5.6)), (StringValue "EnBsDBhyo", DoubleValue ((-69.12207297923977))), (StringValue "R", DoubleValue ((-34.863898336778206))), (StringValue "daOoxXE", DoubleValue (18.49102083179814))], DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [IntValue (0), BoolValue False, IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (49.594049472095335), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), ListValue [DoubleValue (79.39385924319336), DoubleValue (49.594049472095335), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [0, 4, 61]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [2, 4]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [IntValue (0), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5), IntValue (4)], IntValue (0)] [0, 0]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue False] []
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [IntValue (1), DictValue [(StringValue "2", StringValue "def"), (StringValue "32", StringValue "e"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "-77", StringValue "KrbucqKYo"), (StringValue "3", StringValue "4"), (StringValue "-7", StringValue "cwhDbmHbxo"), (StringValue "88", StringValue "3"), (StringValue "-39", StringValue "b")], ListValue [IntValue (2)], DictValue [(StringValue "six", IntValue (1))], ListValue [IntValue (2)], DictValue [(StringValue "six", IntValue (1))], DictValue []] [1]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2"), (StringValue "2", IntValue (6))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "six", StringValue "6")], DictValue [(StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2"), (StringValue "2", IntValue (6))]] []
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (93), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (93), IntValue (3)]] [1]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [ListValue [IntValue (1), StringValue "2"], ListValue [IntValue (5), StringValue "six"], ListValue [IntValue ((-77)), IntValue (73), IntValue (9), IntValue (29)], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [], ListValue []] []
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, ListValue [], ListValue []] [1, 2, 4]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", IntValue (6), StringValue "5"], ListValue [StringValue "5", IntValue (6), StringValue "5"], IntValue (7), ListValue [StringValue "5", IntValue (6), StringValue "5"], IntValue (7)] [1, 7, 7]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [StringValue "2", DictValue [], ListValue [IntValue (3), IntValue (4), IntValue (5), IntValue (4), IntValue (4)], ListValue [IntValue (3), IntValue (4), IntValue (5), IntValue (4), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (3), IntValue (4), IntValue (5), IntValue (4), IntValue (4)], ListValue [IntValue (3), IntValue (4), IntValue (5), IntValue (4), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))]] []
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), IntValue (38), ListValue [], DictValue [], BoolValue True, BoolValue False, DoubleValue (5.6), IntValue (4)] [1, 2, 4, 38, 4]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")], DictValue [(StringValue "one", IntValue (1))], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "")]] []
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "qbgoCBzBK", DoubleValue (99.70129825332367)), (StringValue "", DoubleValue (96.49878140613427)), (StringValue "d", DoubleValue (1.050449309718769)), (StringValue "gtM", DoubleValue (9.435039861338495))], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (81))], DictValue [], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (81))]] []
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, BoolValue False, ListValue []] [2, 4]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [ListValue [StringValue "3"], IntValue (1), StringValue "cusZwMFvpu", ListValue [StringValue "5", StringValue "5"], IntValue (7), ListValue [StringValue "5", StringValue "5"], IntValue (7)] [1, 7, 7]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5))], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "seven", StringValue "77"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue True), (StringValue "9.0", BoolValue False), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True)], DictValue [], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue True), (StringValue "9.0", BoolValue False), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True)], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (2), StringValue "four"]), (StringValue "thrree", ListValue [IntValue (2), StringValue "four"])], DictValue [], DictValue [(StringValue "seven", StringValue "ffour7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "three", ListValue [IntValue (2), StringValue "four"]), (StringValue "thrree", ListValue [IntValue (2), StringValue "four"])], DictValue [(StringValue "seven", StringValue "ffour7"), (StringValue "eight", IntValue (8))], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (2), StringValue "four"]), (StringValue "thrree", ListValue [IntValue (2), StringValue "four"])]] []
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [IntValue (1), StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (93), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (93), IntValue (3)], DictValue [(StringValue "six", IntValue (6))]] [1]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, BoolValue True, ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)]] [0, 2, 4]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [DictValue [(StringValue "-97.4543891854423", BoolValue False), (StringValue "-49.66051645096719", BoolValue True), (StringValue "-63.32672563437423", BoolValue False), (StringValue "13.184526524844827", BoolValue True), (StringValue "90.21171391091707", BoolValue True), (StringValue "-21.76423177612179", BoolValue True)], DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "HGqT", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88))], DictValue [(StringValue "six", IntValue ((-6)))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (5), IntValue (4), IntValue (5), IntValue (4)], DictValue []] []
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [IntValue (1), StringValue "2", IntValue (5), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue ((-57)), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue ((-57)), IntValue (3)], DictValue [(StringValue "three", IntValue (3))]] [1, 5]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [IntValue (0), StringValue "four", StringValue "22", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (2), IntValue (3)], ListValue [IntValue (1), IntValue (2), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))], ListValue [IntValue (4), IntValue ((-77)), IntValue ((-77))]] [0]
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [ListValue [StringValue "3"], IntValue (1), ListValue [StringValue "5", IntValue (6)], IntValue (7), ListValue [StringValue "5", IntValue (6)], ListValue [StringValue "3"]] [1, 7]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [DictValue [(StringValue "EWGKODI", BoolValue True), (StringValue "3", BoolValue False), (StringValue "fd", BoolValue False), (StringValue "cwhDbmHbxo", BoolValue False), (StringValue "pZrsjm", BoolValue False), (StringValue "bdef", BoolValue True)], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [IntValue (1), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, IntValue (0), BoolValue True] [1, 2, 4, 0]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue False, BoolValue True, BoolValue True, BoolValue True, BoolValue True, BoolValue False, BoolValue True] []
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [DoubleValue (6.235719294932776), IntValue (0), IntValue (2), StringValue "3", IntValue (4), DoubleValue (5.6), ListValue [], DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)]] [0, 2, 4]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [IntValue (0), IntValue (2), IntValue (5), StringValue "3", IntValue (4), DoubleValue (7.9826049819970235), ListValue [], DictValue [], BoolValue True, BoolValue True, IntValue (2)] [0, 2, 5, 4, 2]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [IntValue (1), StringValue "2", DictValue [], DictValue [(StringValue "six", IntValue (5))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (5))], DictValue [], StringValue "2", IntValue (1)] [1, 1]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [ListValue [StringValue "3", StringValue "3"], ListValue [StringValue "3", StringValue "3"], IntValue (1), ListValue [IntValue (6)], IntValue (7), ListValue [IntValue (6)]] [1, 7]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", StringValue "66"), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7")], DictValue [(StringValue "seven", StringValue "7")], DictValue [(StringValue "seven", StringValue "7")], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [StringValue "2", DictValue [], ListValue [IntValue (4), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)], ListValue [IntValue (4), IntValue (5), IntValue (4)], DictValue [(StringValue "six", IntValue (6))], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3), IntValue (2)]] []
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue (4), IntValue ((-7)), NullValue, IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue ((-87))), (StringValue "b", IntValue (2))], DictValue [(StringValue "a", IntValue ((-87))), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], IntValue (5), IntValue (5)] [4, (-7), 0, 5, 5]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [IntValue (1), IntValue (2), IntValue (3), StringValue "four", StringValue "foufr", DoubleValue (5.5), IntValue (6), StringValue "seven", StringValue "8", DoubleValue (9.0), IntValue (2), DoubleValue (5.5), IntValue (2)] [1, 2, 3, 6, 2, 2]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "2"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "seveen", StringValue "gn")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "2"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "seveen", StringValue "gn")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "2"), (StringValue "9", StringValue "ZFWxOITt"), (StringValue "seveen", StringValue "gn")]] []
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [], DictValue [(StringValue "five", StringValue "66"), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))], DictValue [(StringValue "five", StringValue "66"), (StringValue "six", StringValue "6")]] []
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [IntValue ((-57)), IntValue (2), StringValue "3", IntValue (4), ListValue [DoubleValue (79.39385924319336), DoubleValue (75.06494853429405), DoubleValue (35.50077440707028), DoubleValue (37.306238284726476), DoubleValue (77.9888126831583), DoubleValue ((-22.544858750883094)), DoubleValue (43.68781663560574)], IntValue (61), DictValue [], BoolValue True, DictValue [(StringValue "9.0", StringValue ""), (StringValue "77.9888126831583", StringValue "zFA"), (StringValue "96.49878140613427", IntValue (15)), (StringValue "1.3", StringValue "b"), (StringValue "43.68781663560574", IntValue (4)), (StringValue "37.306238284726476", BoolValue True), (StringValue "5.6", NullValue)], BoolValue False] [(-57), 2, 4, 61]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [StringValue "2", DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (3), IntValue (5), IntValue (4)], ListValue [IntValue (3), IntValue (5), IntValue (4)], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (3), IntValue (5), IntValue (4)], IntValue (0)] [0]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62"), (StringValue "NNK", StringValue "eight2")], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "62"), (StringValue "NNK", StringValue "eight2")], DictValue [(StringValue "seven", StringValue "7")]] []
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "eighEWGKODIt", IntValue (7))], DictValue [], DictValue [(StringValue "six", StringValue "6")]] []
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [], DictValue [(StringValue "-15.842422215662566", BoolValue False), (StringValue "9.435039861338495", BoolValue True), (StringValue "6.733087772135377", BoolValue True), (StringValue "-69.12207297923977", BoolValue False), (StringValue "-84.39276411726209", BoolValue False), (StringValue "-16.267889483115", BoolValue False), (StringValue "-99.6018588630581", BoolValue True), (StringValue "18.79725092012319", BoolValue True), (StringValue "16.32275391068592", BoolValue True), (StringValue "-10.758925193989825", BoolValue False)], DictValue [(StringValue "five", IntValue (5))], DictValue [], DictValue [(StringValue "five", IntValue (5))]] []
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue ""), (StringValue "fi", StringValue "6666")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue ""), (StringValue "fi", StringValue "6666")], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue ""), (StringValue "fi", StringValue "6666")], DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [ListValue [StringValue "NKsix", IntValue (5), StringValue "six"], ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4), IntValue (4)], ListValue [StringValue "NKsix", IntValue (5), StringValue "six"]] []
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [DictValue [(StringValue "one", IntValue (1)), (StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3)]), (StringValue "9", ListValue [IntValue (3)])], DictValue [(StringValue "61", StringValue "b"), (StringValue "9", StringValue "eight"), (StringValue "4", StringValue "Vf"), (StringValue "-58", StringValue "5"), (StringValue "3", StringValue "VcusZwMFvpuf")], DictValue [(StringValue "five", IntValue ((-35))), (StringValue "sEWGKODIix", IntValue (4))], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8)), (StringValue "ieight", IntValue (3))], DictValue [(StringValue "five", IntValue ((-35))), (StringValue "sEWGKODIix", IntValue (4))], DictValue [(StringValue "five", IntValue ((-35))), (StringValue "sEWGKODIix", IntValue (4))], DictValue [(StringValue "five", IntValue ((-35))), (StringValue "sEWGKODIix", IntValue (4))]] []
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [DictValue [(StringValue "two", StringValue "2")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "seven", StringValue "7")], DictValue [], DictValue [(StringValue "five", IntValue (5)), (StringValue "six", StringValue "6")], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])]] []
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "3", IntValue (4)], ListValue [IntValue (5), StringValue "six"], ListValue [], ListValue [StringValue "seven", StringValue "8"], ListValue [IntValue ((-84)), IntValue (49), IntValue (4)], ListValue [], ListValue [IntValue (1), StringValue "2"], ListValue [StringValue "seven", StringValue "8"]] []
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [IntValue (1), ListValue [IntValue (1), IntValue (2), IntValue (0), IntValue (3)], DictValue [], DictValue [(StringValue "", IntValue (8)), (StringValue "vbiLqOQgc", IntValue (3)), (StringValue "cusZwMFvpu", IntValue (1)), (StringValue "four", IntValue (29)), (StringValue "M", IntValue (88)), (StringValue "cwhDbmHbxo", IntValue ((-36)))], ListValue [IntValue (1), IntValue (2), IntValue (0), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], DictValue []] [1]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [IntValue (1), ListValue [IntValue (2), IntValue (3), IntValue (3)], StringValue "2", DictValue [], DictValue [], ListValue [IntValue (2), IntValue (3), IntValue (3)], ListValue [IntValue (4), IntValue (5)], IntValue (1)] [1, 1]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [IntValue (61), ListValue [IntValue (1), StringValue "3"], StringValue "4", ListValue [StringValue "NK", IntValue (6)], IntValue (7), ListValue [StringValue "NK", IntValue (6)]] [61, 7]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [BoolValue True, BoolValue False, NullValue, DoubleValue (1.3), IntValue ((-7)), NullValue, IntValue (0), StringValue "a", StringValue "bdef", ListValue [], ListValue [], DictValue [], DictValue [(StringValue "a", IntValue (1)), (StringValue "b", IntValue (2))], ListValue [IntValue (3), IntValue (4)], ListValue [IntValue (5), IntValue (6), StringValue "7"], IntValue (5)] [(-7), 0, 5]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [IntValue (1), StringValue "2", IntValue (94), DictValue [(StringValue "three", IntValue (3))], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], DictValue [(StringValue "six", IntValue (6))], ListValue [IntValue (1), IntValue (2), IntValue (3)], DictValue [(StringValue "three", IntValue (3))]] [1, 94]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "VvUwelV", BoolValue True), (StringValue "Eb", BoolValue True), (StringValue "five", BoolValue False), (StringValue "R", BoolValue False), (StringValue "Quo", BoolValue False), (StringValue "SIPe", BoolValue True), (StringValue "jCDAG", BoolValue False), (StringValue "7", BoolValue False), (StringValue "ffour7", BoolValue False)], DictValue [(StringValue "five", IntValue (6)), (StringValue "six", StringValue "6")], DictValue [(StringValue "seven", StringValue "7"), (StringValue "eight", IntValue (8))]] []
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [IntValue (1), StringValue "2", IntValue ((-84)), DictValue [], ListValue [IntValue (1), IntValue (2), IntValue (3)], ListValue [IntValue (4), IntValue (5)], StringValue "KrbucqKYo2", DictValue [], StringValue "2"] [1, (-84)]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [DictValue [], DictValue [], DictValue [(StringValue "three", ListValue [IntValue (3), StringValue "four"])], DictValue [(StringValue "RXB", StringValue "three")], DictValue [(StringValue "75.06494853429405", BoolValue True), (StringValue "5.5", BoolValue False), (StringValue "9.0", BoolValue False), (StringValue "-8.01599287644595", BoolValue True), (StringValue "47.41964484826693", BoolValue False), (StringValue "77.33841772040307", BoolValue True), (StringValue "41.03430562738179", BoolValue False)], DictValue [], DictValue []] []
  putStrLn "ok 955 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  chunk0011
  chunk0012
  chunk0013
  chunk0014
  chunk0015
  chunk0016
  chunk0017
  chunk0018
  chunk0019
  putStrLn "OK"
