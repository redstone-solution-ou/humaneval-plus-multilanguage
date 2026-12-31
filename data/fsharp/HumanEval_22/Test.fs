module Test

open System
open Solution

let check (c: int) (values: obj list) (expected: int64 list) : unit =
    let result = filterIntegers values
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 [] []
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [box (4L); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (23.2); box (9L); box ("adasd")] [4L; 9L]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [box (3L); box ("c"); box (3L); box (3L); box ("a"); box ("b")] [3L; 3L; 3L]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [box (1L); box (2L); box (3L); box (4L); box (5L)] [1L; 2L; 3L; 4L; 5L]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [box (2.5); box (4.6); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list)] []
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14)] [0L; (-10L)]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [box (1L); box ("2"); box ("3"); box (4L); box ((-5L))] [1L; 4L; (-5L)]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [box (1000000L); box ((-1000000L)); box (1.32); box ("-1"); box ("-2"); box ([box (1L); box (2L); box ("three")])] [1000000L; (-1000000L)]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [box ("apple"); box (2.71828); (null: obj); box (false); box ("watermelon"); box (42L)] [42L]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [box (1L); box ((-1L)); box (0L); box (999L)] [1L; (-1L); 0L; 999L]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [box (0L); box (1L); box (2L); box (3L); box (4L); box (5L); box (6L); box (7L); box (8L); box (9L)] [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [box (1.5); box (2.7); box (3.0); box ((-4.6))] []
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [box ("hello"); box ("world"); box ("how"); box ("are"); box ("you")] []
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [box (true); box (false); (null: obj); box (0L); box (3.253739830287621); box ((-10L)); box ("test"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14)] [0L; (-10L)]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [box ("arare"); box ("world"); box ("how"); box ("are"); box ("you")] []
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [box ("hello"); box ("worldd"); box ("how"); box ("are"); box ("you"); box ("hellhelloo"); box ("how")] []
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [box (1.5); box (2.7); box (3.0); box ((-4.6)); box (1.5); box (1.5)] []
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [box (1.5); box (2.7); box (3.0); box (1.5)] []
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [box (4.6); box (7.8); box ("aapplebc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (2.5)] []
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [box ("apple"); box (2.71828); (null: obj); box (false); box ("watermelon"); box (42L); box (2.71828)] [42L]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [box (1.5); box (2.7); box (3.0); box ((-4.6)); box ((-4.6))] []
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [box (2.7); box (3.0); box ((-4.6)); box (1.5); box (1.5)] []
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [box ("hello"); box ("how"); box ("world"); box ("how"); box ("test"); box ("you")] []
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict [(box ("1.5"), box ("hellhelloo")); (box ("2.5"), box ("-2")); (box ("2.7"), box ("-2")); (box ("3.0"), box ("-2")); (box ("82.08860694438306"), box ("hello")); (box ("-51.08332919278058"), box ("Guxr")); (box ("18.590257578242174"), box ("are")); (box ("61.76736727274371"), box ("HECIzOixT")); (box ("62.37768526891736"), box ("hello"))]); box (3.14)] [0L; (-10L)]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [box (dict [(box ("1.5"), box ("hellhelloo")); (box ("2.5"), box ("-2")); (box ("2.7"), box ("-2")); (box ("3.0"), box ("-2")); (box ("82.08860694438306"), box ("hello")); (box ("-51.08332919278058"), box ("Guxr")); (box ("18.590257578242174"), box ("are")); (box ("61.76736727274371"), box ("HECIzOixT")); (box ("62.37768526891736"), box ("hello")); (box ("4.6"), box ("watermelon"))]); box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict [(box ("1.5"), box ("hellhelloo")); (box ("2.5"), box ("-2")); (box ("2.7"), box ("-2")); (box ("3.0"), box ("-2")); (box ("82.08860694438306"), box ("hello")); (box ("-51.08332919278058"), box ("Guxr")); (box ("18.590257578242174"), box ("are")); (box ("61.76736727274371"), box ("HECIzOixT")); (box ("62.37768526891736"), box ("hello")); (box ("4.6"), box ("watermelon"))]); box (3.14)] [0L; (-10L)]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [box (1.5); box (2.7); box (3.0); box ((-51.08332919278058)); box ((-4.6))] []
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [box (78.61928819331277); box ((-6.77509560458482)); box ((-16.107923403329096)); box ((-80.34678514569492))] []
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [box (1.5); box (2.7); box (3.0); box (1.5); box (2.7)] []
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [box ("hello"); box ("how"); box ("world"); box ("how"); box (""); box ("ho-2w"); box ("worldhow"); box ("test"); box ("you")] []
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [box (2.7); box (3.0); box (1.5); box (1.5)] []
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14); box ("test")] [0L; (-10L)]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [box (4.6); box (7.8); box ("aapplebc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (2.5); box ([]: obj list)] []
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [box (2.5); box (4.178596277327428); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (dict ([]: (obj * obj) list))] []
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [box (8L); box (1L); box (2L); box (3L); box (4L); box (5L); box (5L); box (1L)] [8L; 1L; 2L; 3L; 4L; 5L; 5L; 1L]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [box ("apple"); box ("appaapplebcle"); box (2.71828); (null: obj); box (false); box ("watermelon"); box (42L); box (2.71828); box ("apple")] [42L]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [box (2.5); box (4.6); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (7.8)] []
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [box (1.5); box (2.7); box (3.0); box ((-16.107923403329096)); box ((-4.6)); box ((-4.6))] []
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [box (2.7); box (1.5); box (1.5)] []
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [box (1.5); box (1.32); box (3.0); box (1.5)] []
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [box ("hello"); box ("worldd"); box ("how"); box ("are"); box ("you"); box ("hellhelloo"); box ("howatermelonw")] []
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [box (2.5); box (4.6); box (7.8); box ("abc"); box ("cabc"); box (dict ([]: (obj * obj) list)); box ([]: obj list)] []
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14); (null: obj)] [0L; (-10L)]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([box (8L)]); box (dict ([]: (obj * obj) list)); box (3.14); (null: obj)] [0L; (-10L)]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [box ("hello"); box ("worldd"); box ("how"); box ("heho-2wllhelloo"); box ("are"); box ("you"); box ("hellhelloo"); box ("how")] []
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [box (2.7); box (1.32); box (3.0); box (1.5); box (1.5)] []
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [box ("hello"); box ("worldd"); box ("how"); box ("-2"); box ("you"); box ("htestlHECIzOixTonw"); box ("hellhelloo"); box ("howatermelHECIzOixTonw")] []
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [box (2.7); box (1.5); box (2.8509645275834243); box (2.212995480233853); box (2.8509645275834243)] []
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [box (1L); box ((-1L)); box (0L); box (999L); box (1L)] [1L; (-1L); 0L; 999L; 1L]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [box ("hello"); box ("worldd"); box ("-22"); box ("how"); box ("-2"); box ("you"); box ("htestlHECIzOixTonw"); box ("hellhelloo"); box ("howatermelHECIzOixTonw")] []
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [box (3.0); box (1.5); box (1.5)] []
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("watermelon"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14); box ("test")] [0L; (-10L)]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [box (2.5); box (4.6); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (7.8); box (4.6)] []
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [box (2.7); box (3.0); box (1.5); box (1.5); box (3.0)] []
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [box ("hello"); box ("worldd"); box ("-22"); box ("htestlHECoIzOixTonw"); box ("how"); box ("-2"); box ("you"); box ("htestlHECIzOixTonw"); box ("hellhelloo"); box ("howatermelHECIzOixTonw")] []
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [box (4.6); box (7.8); box (3.14); box ("aapplebc"); box (dict ([]: (obj * obj) list)); box (5.274713462957015); box ([]: obj list); box (2.5); box (7.8)] []
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [box (2.7); box (1.5); box (2.8509645275834243); box (2.212995480233853); box (2.5072599122885295); box (2.8509645275834243); box (2.7)] []
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [box (0L); box (1L); box (42L); box (3L); box (4L); box (5L); box (6L); box (7L); box (8L); box (9L)] [0L; 1L; 42L; 3L; 4L; 5L; 6L; 7L; 8L; 9L]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [box ("hello"); box ("how"); box ("world"); box ("habcow"); box ("te")] []
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [box (2.5); box (4.750003778215635); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (7.8)] []
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [box (1.5); box (2.7); box (3.0); box ((-16.107923403329096)); box ((-4.6)); box ((-4.6)); box ((-16.107923403329096))] []
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [box ("hello"); box ("how"); box ("world"); box (""); box ("ho-2w"); box ("worldhow"); box ("test"); box ("you")] []
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [box ("hello"); box ("world"); box ("hhow"); box ("how"); box ("are")] []
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [box (2.5); box (4.6); box (7.8); box ("abc"); box ("cabc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box ("cabc")] []
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [box (2.5); box (4.6); box (8.693163028136272); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list)] []
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [box (2.5); box (8.693163028136272); box ("abc"); box (2.5)] []
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [box (78.61928819331277); box (2.8509645275834243); box (2.71828); box ((-80.34678514569492))] []
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [box ("apple"); box (2.71828); (null: obj); box (false); box ("watermelon"); box (42L); box (2.71828); box ("watermelon")] [42L]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [box (2.5); box (7.554464521917485); box (4.6); box ((-80.34678514569492)); box ("abc"); box (1.5283152591294504); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (7.8); box (4.6)] []
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [box ("hello"); box ("how"); box ("world"); box (""); box ("ho-2w"); box ("worldhow"); box ("test"); box ("you"); box ("test")] []
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [box ("apple"); box (2.71828); (null: obj); box (false); box ("wahellhellootermelon"); box (42L)] [42L]
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [box (1.5); box (1.5)] []
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [box ("hello"); box ("how"); box ("world"); box ("how"); box (""); box ("ho-2w"); box ("worldhowhow"); box ("test"); box ("you")] []
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [box (78.61928819331277); box (2.8509645275834243); box (2.71828); box ((-80.34678514569492)); box ((-80.34678514569492))] []
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [box (2.5); box (4.6); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ("abchaFbcowF"); box ([]: obj list)] []
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [box (1L); box ("2"); box ("3"); box (4L); box ((-5L)); box ("2")] [1L; 4L; (-5L)]
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [box (2.7); box (3.0); box (1.8262900227722207); box ((-4.6)); box (1.5); box (1.5)] []
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [box ("hello"); box ("how"); box ("world"); box ("how"); box (""); box ("ho-2w"); box ("worldhowhowworldhow"); box ("test"); box ("you")] []
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [box (1L); box ("2"); box ("3"); box (4L); box ((-5L)); box (1L)] [1L; 4L; (-5L); 1L]
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [box (1.5); box (3.0); box (1.5); box (3.0)] []
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [box (2.5); box (4.750003778215635); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (8.164599210590822)] []
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [box ("apple"); box (2.71828); (null: obj); box ("-2"); box (false); box ("wahellhellootermelon"); box (42L)] [42L]
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [box (1.5); box (3.253739830287621); box (3.0); box ((-4.6)); box ((-4.6))] []
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [box (7.8); box ("aapplebc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (2.5); box ([]: obj list)] []
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [box (2.7); box (3.0); box (1.9007953338604962); box (1.8262900227722207); box (1.5); box (1.5)] []
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [box (1L); box ((-1L)); box (0L); box (999L); box (999L); box (1L)] [1L; (-1L); 0L; 999L; 999L; 1L]
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [box (4.6); box (7.8); box (3.14); box ("aapplebc"); box ([box (39L)]); box (dict ([]: (obj * obj) list)); box (5.274713462957015); box ([]: obj list); box (2.5); box (7.8)] []
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [box ("hello"); box ("how"); box ("world"); box (""); box ("ho-2w"); box ("worldhow"); box ("test"); box ("you"); box ("how")] []
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [box (1.5); box (3.0); box (1.5); box (61.76736727274371)] []
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [box (2.5); box (3.2332014890113814); box (4.6); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list))] []
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [box (true); box (false); (null: obj); box (0L); box ((-10L)); box ("test"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14); box (3.14)] [0L; (-10L)]
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [box ("hello"); box ("worldd"); box ("how"); box ("are"); box ("you"); box ("hellhelloo")] []
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [box (1L); box ((-1L)); box (0L); box (999L); box (5L); box (998L); box (1L); box (1L)] [1L; (-1L); 0L; 999L; 5L; 998L; 1L; 1L]
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [box (2.7); box (3.0); box ((-16.107923403329096)); box ((-4.6)); box (2.7); box ((-4.6)); box ((-4.6))] []
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [box (4.178596277327428); box (7.8); box ("abc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (4.6); box (dict ([]: (obj * obj) list))] []
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [box (2.5); box (3.9551271039754745); box (7.8); box (5.274713462957015); box ("abc"); box ("cabc"); box (dict ([]: (obj * obj) list)); box ([]: obj list); box ("cabc")] []
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [box (2.7); box (1.5); box (2.5072599122885295); box (1.5)] []
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [box (8L); box (1L); box (2L); box (3L); box (4L); box (5L); box (5L); box (1L); box (1L)] [8L; 1L; 2L; 3L; 4L; 5L; 5L; 1L; 1L]
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [box (true); (null: obj); box (0L); box ((-10L)); box ("watermelon"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (3.14); box ("test")] [0L; (-10L)]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [box (1.5); box (1.32); box (3.0); box (1.5); box (1.5)] []
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [box ("apple"); box (7.554464521917485); (null: obj); box ("-2"); box (42L)] [42L]
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [box ("hello"); box ("worldd"); box ("how"); box ("heho-2wllhelloo"); box ("are"); box ("you"); box ("hellhelloo"); box ("how"); box ("you")] []
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [box (2.7); box (3.0); box (8.164599210590822); box (1.5); box (3.0)] []
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [box (1L); box ("2"); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L)] [1L; 7L]
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("abc"); box ("def")])] []
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 3L; 6L]
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false)] [1L; 2L; 4L]
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [1L; 4L]
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [box (false); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")])] [1L; 7L]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [box (1L); box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L)] [1L; 9L; 9L]
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box ([box (4L)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list)] [1L; 8L; 9L; 9L]
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9"); box ([box (5L); box (6L)])] [1L; 4L]
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [box (1L); box ([box (2L); box ("3")]); box ([box (8L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (7L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [box (1L); box (false); box (2L); box (3L); box ("four"); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("8")] [1L; 2L; 3L; 3L; 6L]
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 4L; 6L]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (4L)])] [1L; 9L]
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 1L]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [box (1L); box (10L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box ([box (7L); box (2L)]); box (9L)] [1L; 10L; 9L]
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("abc"); box ("def")]); box ([box (1L); box ("2")])] []
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")]); box ([box (4L); box ("5")])]); box ([box (3.2561962704756695); box (5.6); box (9.0); box (78.78537654009631); box (5.5); box (9.0); box ((-64.85350532834121))]); box ([box ("3"); box ([box (4L); box ("5")]); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("abc"); box ("def")])] []
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [box (false); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ("b")] [5L; (-7L); 0L]
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")]); box (1L)] [1L; 7L; 1L]
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (8L)] [1L; 8L]
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box ("5"); box (6L)]); box ("4"); box ([box (5L); box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")])] [1L; 7L]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (7L); box ([box (5L)])] [1L; 7L]
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [box ([box (2L); box ("3")]); box ([box ("5"); box (6L)]); box (7L)] [7L]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L)])] [9L; 9L]
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)]); box (9L)] [1L; 8L; 9L; 9L; 9L]
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [box (1L); box ([box (2L); box ("3")]); box ([box (8L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("3")])] [1L; 9L]
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([box (78.78537654009631)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); (null: obj); box ([box (3L); box (4L)])] [5L; (-7L); 0L]
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box (8L); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)])] [10L; 8L; 9L; 9L; 9L]
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [box (2L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))])] [2L; 1L]
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (7L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 4L; 7L]
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box (8L); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box (6L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)])] [10L; 8L; 9L; 9L; 6L; 9L]
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [1L; 4L]
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box ([box (6L)])] [9L]
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [0L; 9L; 1L]
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [box (2L); box (false); box (2L); box (3L); box ("four"); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [box (2L); box (1L); box ("one"); box ([box (1L); box (3L)]); box (dict [(box ("six"), box (6L))])] [2L; 1L]
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [box ([box (1L); box ("2")]); box ([box ("3"); box ("33"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)])] [9L; 9L]
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L)] [2L; 0L; 1L]
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")])] [7L]
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L); box (7L)] [1L; 7L; 7L]
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [0L; 2L; 3L; 6L]
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [box ([box (5L); box (8L); box (1L); box (6L)]); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L)] [0L; 1L]
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [box ([box (4L)]); box ([box (5L)]); box (8L)] [8L]
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [box ([box (5L); box (8L); box (1L); box (6L)]); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (4L)])] [0L; 1L]
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [box (1L); box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (4L)]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [box (1L); box (2L); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 3L; 6L]
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [box ([box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("2")]); box ([box ("abc"); box ("def")])] []
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (5L)])] [9L; 9L]
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [box ([box (5L)]); box (8L)] [8L]
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box (9L); box ([box (5L)])] [1L; 9L]
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 1L]
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (6L); box ("33"); box ("seven"); box ("8")] [1L; 2L; 4L; 6L]
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box ("sixx"); box (5L); box ("six")]); box ([]: obj list); box ([box ("sixx"); box (5L); box ("six")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)])] [10L; 9L; 9L; 9L]
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box (8L)] [1L; 8L]
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 2L; 4L; 1L]
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [box ([box ("5")]); box ([box ("5")]); box (7L); box ([box (2L); box ("3")])] [7L]
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [box (1L); box ([box (91L); box ((-6L)); box ((-34L)); box ((-7L)); box (1L); box ((-62L)); box (8L); box (3L)]); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (7L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [box (1L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box (7L); box ([]: obj list)] [1L; 7L]
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box (1L)] [1L; 9L; 1L; 1L]
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [box ([box (6L); box (5L)]); box (8L); box ([box (6L); box (5L)])] [8L]
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("KGNzr"); box ("9"); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 1L]
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (false); box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box ([box (6L)])] [9L]
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (4L)]); box ([box (4L)]); box ([box (7L); box (8L)])] [9L]
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [box (0L); box (2L); box (3L); box ("four"); box ((-64.85350532834121)); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (2L)] [0L; 2L; 3L; 6L; 2L]
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L); box (7L); box (8L)]); box ([box (8L); box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list)] [1L; 8L; 9L; 9L]
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([box ((-77.73982610929997)); box (38.97150492748381); box (5.5); box ((-60.70727279859112))]); box (2.160209422392441); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ((-8L)); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box (5L)] [5L; (-7L); 0L; (-8L); 5L]
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [box ((-6L)); box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L)] [(-6L); 2L; 0L; 1L]
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [box ([]: obj list); box ([]: obj list); box (8L); box (8L)] [8L; 8L]
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [1L; 4L; 1L]
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [box (2L); box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [2L; 9L; 1L]
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box ([]: obj list)] [1L; 8L; 9L; 9L]
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("abc"); box ("def")]); box ([box ("abc"); box ("def")])] []
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)])] [2L; 0L; 1L]
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [box (1L); box (2L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 2L; 4L; 1L]
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [box (1L); box ([box (4L)]); box ([box (5L)]); box (9L); box ([box (5L)])] [1L; 9L]
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [box (1L); box (2L); box (3L); box ("8"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 3L; 6L]
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L)] [10L; 9L; 9L; 9L; 9L]
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 1L]
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [box ([box (2L); box ("8"); box ("3")]); box ([box (8L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("8"); box ("3")])] [9L]
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [box (0L); box (2L); box (3L); box ("foneour"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [0L; 2L; 3L; 6L]
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (5L); box (8L); box (1L); box (6L)])] [2L; 1L]
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box (dict ([]: (obj * obj) list)); box (true); box (false); box ("3")] [1L; 2L; 4L]
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (6L)])] [9L]
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (3L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (3L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([box ((-77.73982610929997)); box (38.97150492748381); box (5.5); box ((-60.70727279859112))]); box (2.160209422392441); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ((-8L)); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box (5L); box ([box (5L); box ("7")])] [5L; (-7L); 0L; (-8L); 5L]
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [box (6L); box ([box (7L); box (8L); box (8L)]); box (1L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (8L)]); box (7L); box ([]: obj list)] [6L; 1L; 7L]
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [box ([box (1L); box ("2")]); box ([box ("3"); box ("fe"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box ((-1L)); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)])] [2L; (-1L); 1L]
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [box ([]: obj list); box (1L); box ([box (8L); box (4L)]); box ([]: obj list); box ([box (8L); box (4L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [box ([box (4L)]); box (8L); box ([box (4L)])] [8L]
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box (91L); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 91L; 1L]
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [box (1L); box ([box (2L); box (4L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 1L]
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [box (1L); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [box ([box ("3"); box ("33"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [box ([box ("3"); box ("fe"); box ((-8L)); box (4L)]); box ([box (1L); box ("2")]); box ([box ("3"); box ("fe"); box ((-8L)); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (5L); box ("six")]); box ([box (5L); box ("six")])] []
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)])] [2L; 1L]
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [box (2L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (2L); box (dict [(box ("six"), box (6L))])] [2L; 1L; 2L]
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [box (10L); box ([box (91L); box (31L); box (89L); box (1L); box ((-8L)); box ((-1L))]); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L)] [10L; 9L; 9L; 9L; 9L]
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [box (1L); box (2L); box (4L); box ("four"); box (6L); box ("KmDGrOFc"); box (9.0)] [1L; 2L; 4L; 6L]
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box ([box (7L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false); box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")])]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false); box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")])]); box (9L); box ([box (9L)])] [10L; 9L; 9L; 9L]
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([box ("abc"); box ("def")]); box ([box (1L); box ("2")])] []
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (8L); box (3L); box (8L)]); box ([box (5L)]); box ([box (8L); box (3L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (8L); box (3L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [box ([box (1L); box ("2")]); box ([box ("3"); box ("33"); box (4L)]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([]: obj list); box ([]: obj list)] []
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box (9L); box ([box (5L)]); box (9L)] [1L; 9L; 9L]
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)]); box (9L); box (91L); box (9L)] [1L; 8L; 9L; 9L; 9L; 91L; 9L]
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 1L]
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [box ([box ("3"); box ("fe"); box ((-8L)); box (4L)]); box ([box (1L); box ("2")]); box ([box ("3"); box ("fe"); box ((-8L)); box (4L)]); box ([box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box ("six")]); box ([box ("six")]); box ([box ("six")])] []
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (5L)])] [9L]
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [box ([box (5L); box (8L); box (1L); box (9L); box (6L)]); box ([box (5L); box (8L); box (1L); box (9L); box (6L)]); box ((-34L)); box (2L); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (9L); box (6L)]); box ([box (5L); box (8L); box (1L); box (9L); box (6L)]); box ([box (7L); box (8L)]); box (1L)] [(-34L); 2L; 0L; 1L]
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box (4L); box ([box (7L); box ("8")]); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 4L; 1L]
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [box (6L); box ([box (2L); box ("3")])] [6L]
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [box ([box (1L); box ("2")]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)])] [10L; 9L; 9L; 9L]
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (2L)] [0L; 2L; 3L; 6L; 2L]
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("mA"), box (false)); (box ("8"), box ("five")); (box (""), (null: obj)); (box ("two"), box ([box (1L); box (0L); box (3L); box (98L); box (9L)])); (box ("oZAXtkfeOn"), box ("AFlfnbQj")); (box ("gxqoouhnE"), box ([box (true); box (true); box (true); box (true); box (true); box (true); box (false); box (true)])); (box ("rHiG"), box ((-64.18845567266615))); (box ("Xd"), box (false)); (box ("rjpWKmrF"), box (false))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [box (1L); box ([box (2L); box ("3")]); box ([box (8L)]); box ([box ((-8L)); box (5L); box (6L)]); box ([box (7L); box (8L)]); box ([box ((-8L)); box (5L); box (6L)]); box (9L)] [1L; 9L]
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [box (1L); box ("2"); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ("rjpWKmrF"); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box ((-1L)))])] [1L]
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box (8L); box (1L)] [1L; 8L; 1L]
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [box (89L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))])] [89L; 1L]
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (false)] [5L; (-7L); 1L]
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [box (1L); box ([box (2L); box (4L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8"); box (7L)]); box ("9"); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 1L]
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L); box (7L); box (8L)]); box ([box (8L); box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list)] [8L; 9L; 9L]
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [box ([box (1L); box ("2")]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (5L); box ("six"); box (5L); box ("six")])] []
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [9L; 1L]
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [box (1L); box (10L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box (8L)] [1L; 10L; 8L]
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [9L]
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (6L)]); box ([box (7L); box (8L)]); box (9L)] [9L; 9L]
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box (1L); box (9L)] [1L; 9L; 1L; 1L; 9L]
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9")] [1L; 4L; 1L]
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [box (1L); box ([box (91L); box ((-6L)); box ((-34L)); box ((-7L)); box (1L); box ((-62L)); box (8L); box (3L)]); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L); box (7L)]); box (9L); box (9L); box ([]: obj list); box ([box (7L); box (8L); box (7L)])] [1L; 8L; 9L; 9L]
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [box ([box (true); box (true); box (false); box (false)]); box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box (1L)] [1L; 8L; 9L; 9L; 1L]
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [box (1L); box (2L); box (3L); box ("8"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (5.5)] [1L; 2L; 3L; 6L]
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [box ([box (1L); box ("2"); box ("2")]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([box (1L); box ("2"); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six"); box (5L); box ("six")]); box ([]: obj list); box ([box (1L); box ("2"); box ("2")]); box ([box ("seven"); box ("8")]); box ([box (5L); box ("six"); box (5L); box ("six")])] []
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (8L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("3"); box (2L)])] [1L; 9L]
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (8L); box ((-34L))]); box ([box (5L)]); box ([]: obj list); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9")] [1L; 4L; 1L]
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (6L)])] [1L; 9L]
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [box (6L); box (2L); box (1L); box ("one"); box ([box (1L); box (3L)]); box (dict [(box ("six"), box (6L))])] [6L; 2L; 1L]
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [9L]
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [box (1L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L)] [1L; 4L; 1L; 4L]
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L); box (5L)]); box ([box (1L); box (31L); box (2L); box (3L)]); box ([box (1L); box (31L); box (2L); box (3L)]); box ([box (4L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (5L)]); box ([box (5L)]); box ([]: obj list)] [9L]
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [box ([box (1L); box ("2")]); box ([box ("abc"); box ("def")]); box ([box (1L); box ("2")])] []
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box (8L); box ([box ((-12.150421779464011)); box (26.154702412083537); box (5.6)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box (6L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L)] [10L; 8L; 9L; 9L; 6L; 9L; 9L]
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [box ([box (5L); box (8L); box (1L); box (6L); box (6L)]); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (1L)] [0L; 1L]
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [box ([box ("3"); box ("33"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("8"); box ("seven"); box ("8")]); box ([box ("8"); box ("seven"); box ("8")])] []
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [box (false); box (false); (null: obj); box (1.3); box (4L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")])] [4L; (-7L); 0L]
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four")] [0L; 2L; 3L; 6L]
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [box (1L); box ([box (4L)]); box ([box (5L)]); box (10L); box (9L); box ([box (5L)])] [1L; 10L; 9L]
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [box (1L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L); box (4L)] [1L; 4L; 1L; 4L; 4L]
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [box (1L); box ((-8L)); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box ("9")] [1L; (-8L); 4L]
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [box ("8seven"); box (2L); box (false); box (2L); box (3L); box ("four"); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [box (1L); box ("33"); box ([box (2L); box ("3")]); box ([box (5L); box ("5"); box (6L)]); box ("4"); box ([box (5L); box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")])] [1L; 7L]
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [box (7L); box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)])] [7L; 9L; 9L]
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [box (dict [(box ("three"), box (3L))]); box (1L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (3L)] [1L; 3L]
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [box ([box (5L); box (8L); box (1L); box (6L)]); box ((-1L)); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)])] [(-1L); 1L]
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([box (78.78537654009631)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); (null: obj); box ([box (3L); box (4L)]); box ([box (78.78537654009631)])] [5L; (-7L); 0L]
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [box (1L); box ([box (2L); box ("3")]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [box (2L); box (3L); box ("foneour"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [2L; 3L; 6L]
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [box (1L); box ((-8L)); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (0L); box ("9")] [1L; (-8L); 4L; 0L]
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [box (1L); box (2L); box (3L); box ("8"); box (5.5); box (6L); box ((-8L)); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 3L; 6L; (-8L)]
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [box (1L); box ([]: obj list); box (8L); box ([]: obj list); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L)] [1L; 8L; 9L; 9L]
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [box (1L); box ([box (2L); box ("3")]); box ([box (5L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([box (51L); box (10L)]); box ([]: obj list); box ([box (9L)]); box ([box (9L)])] [10L; 9L; 9L]
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [box ([box (1L)]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([box ("abc"); box ("def")]); box ([box (1L)])] []
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [box (1L); box (10L); box ([box (2L); box ("3")]); box ([box ((-82L)); box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box ([box (7L); box (2L)]); box (9L)] [1L; 10L; 9L]
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [box (1L); box (10L); box ([box (3L)]); box ([box (2L); box ("3")]); box ([box (3L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box (8L)] [1L; 10L; 8L]
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box ([]: obj list); box ([box (9L)]); box ([box (false); box (false); box (false); box (true); box (true); box (true); box (false)]); box (9L); box ([box (9L)])] [10L; 9L; 9L]
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box (6L); box ("8"); box (9.0)] [1L; 2L; 3L; 6L; 6L]
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [box (1L); box ([box (4L)]); box ([box (false)]); box ([box (7L); box (8L)]); box ([box (false)]); box (7L); box ([box (false)])] [1L; 7L]
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [box (2L); box (false); box (2L); box (3L); box ("four"); box ("sevefour"); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [box (1L); box ((-8L)); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (31L); box (0L); box ("9")] [1L; (-8L); 4L; 31L; 0L]
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [box (1L); box ("2"); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ("8seven"); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("six"), box ((-1L)))])] [1L]
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([box (false); box (false); box (false); box (false); box (false); box (false); box (false); box (true)]); box (4L); box ([box (7L); box ("8")]); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 4L; 1L]
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box ([]: obj list); box ([box (9L)]); box ([box (false); box (false); box (false); box (true); box (true); box (true); box (false)]); box (10L); box ([box (9L)]); box ([box (9L)])] [10L; 9L; 10L]
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [box (1L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (8L); box (4L)] [1L; 4L; 8L; 4L]
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [box (1L); box (2L); box ("3"); box (4L); box (4.38335732992138); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 2L; 4L; 1L]
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [box (0L); box (2L); box (3L); box ("four"); box ((-64.85350532834121)); box (5.5); box (6L); box ("r7"); box ("8"); box (9.0)] [0L; 2L; 3L; 6L]
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [box (1L); box ([]: obj list); box (8L); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box ([]: obj list)] [1L; 8L; 9L; 9L]
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [box (6L); box ([box (7L); box (8L); box (8L)]); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (8L)]); box (7L); box ([]: obj list)] [6L; 7L]
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L); box (5L)]); box ([box (7L); box (8L)])] [1L]
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (33L)]); box ([box (5L)]); box ([box (5L)]); box ([]: obj list); box ([box (7L); box (8L)])] [9L]
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [box ([box (6L); box (5L); box (5L); box (5L)]); box (8L); box ([box (6L); box (5L); box (5L); box (5L)]); box ([box (6L); box (5L); box (5L); box (5L)]); box ([box (6L); box (5L); box (5L); box (5L)])] [8L]
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box (dict ([]: (obj * obj) list)); box (1L); box (5.6)] [1L; 2L; 4L; 1L]
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [9L]
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)])] [1L; 9L]
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box ((-6L)); box (6L); box (5L); box (6L)]); box ([box (5L); box (8L); box ((-6L)); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [box ([box (1L); box ("2")]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [box (2L); box (4L); box ("foneour"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [2L; 4L; 6L]
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box ([]: obj list); box ([box (9L)]); box ([box (false); box (true); box (false); box (true); box (true); box (true); box (false)]); box (9L); box ([box (9L)])] [10L; 9L; 9L]
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [box (1L); box ([box (4L)]); box ([box (5L)]); box (9L); box (9L)] [1L; 9L; 9L]
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [box (1L); box ([box (3L); box (2L); box ("3")]); box ([box (4L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (3L); box (2L); box ("3")]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)]); box (9L)] [9L; 9L]
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box ([box (true); box (false); box (false); box (2.160209422392441); box ("OCEUXUKZO"); box (false); box (49L); box (true)]); box ([box (9L)]); box ([box (false); box (false); box (false); box (true); box (true); box (true); box (false)]); box (10L); box ([box (9L)]); box ([box (9L)])] [10L; 9L; 10L]
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [box ([box (5L); box (8L); box ((-62L)); box (6L)]); box (2L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box ((-62L)); box (6L)]); box ([box (5L); box (8L); box ((-62L)); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (5L); box (8L); box ((-62L)); box (6L)]); box ([box (5L); box (8L); box ((-62L)); box (6L)]); box ([box (5L); box (8L); box ((-62L)); box (6L)])] [2L; 1L]
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [box ([box (4L)]); box (8L)] [8L]
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [box (1L); box ("2"); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ("8seven"); box ([box (4L); box (5L); box (4L)]); box ("n8seven"); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("six"), box ((-1L)))])] [1L]
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [box (1L); box ([box (2L); box ("3")]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [box ([]: obj list); box (1L); box ([box (3L); box (8L); box (4L)]); box ([box (3L); box (8L); box (4L)]); box ([]: obj list); box ([box (3L); box (8L); box (4L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [box (1L); box ([box (2L); box ("3")]); box ([box (8L)]); box ([box ((-8L)); box (5L); box (6L); box ((-8L))]); box ([box (7L); box (8L)]); box ([box ((-8L)); box (5L); box (6L); box ((-8L))]); box (9L); box (9L)] [1L; 9L; 9L]
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four8")] [0L; 2L; 3L; 6L]
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box ([box (4L)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [box (true); box (false); (null: obj); box (1.3); box (5L); (null: obj); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([box (78.78537654009631)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); (null: obj); box ([box (3L); box (4L)]); box ([box (78.78537654009631)]); box (false); box ("a")] [5L; (-7L); 0L]
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [box (false); box (false); (null: obj); box (1.3); box (4L); box ([box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box ("7")])] [4L; (-7L); 0L]
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [box ([box (1L); box ("2")]); box ([box ("3"); box ("33"); box (4L)]); box ([box (5L)]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box ((-85L)); box (8L); box (8L)]); box (9L); box ([box (7L); box ((-85L)); box (8L); box (8L)])] [1L; 9L]
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [box (6L); box ([box (7L); box (8L); box (8L)]); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (8L)]); box (7L); box ([]: obj list); box ([]: obj list)] [6L; 7L]
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9"); box (1L)] [1L; 4L; 1L]
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [9L]
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [box (false); box (false); (null: obj); box (1.3); box ((-7L)); box (0L); box ("b"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [(-7L); 0L]
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [9L; 1L]
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four")] [1L; 2L; 3L; 6L]
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [box (false); box (true); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [box (1L); box ((-8L)); box (4L); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (31L); box (0L); box ("9")] [1L; (-8L); 4L; 31L; 0L]
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [9L; 1L]
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L); box (7L); box (8L)]); box ([box (8L); box (7L); box (8L)]); box (31L); box (9L); box ([]: obj list)] [8L; 31L; 9L]
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)])] [2L; 1L]
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [box (1L); box ([box (4L)]); box ([box (33L)]); box ([box ((-34L)); box (7L); box (8L)]); box (7L); box ([box (33L)])] [1L; 7L]
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [box (1L); box (33L); box ([box (2L); box (4L); box (3L)]); box (4L); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 33L; 4L; 1L]
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L); box (5L)]); box ([box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (4L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box (1L); box (5L); box (5L)] [1L; 9L; 1L; 1L; 5L; 5L]
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [box (98L); box (1L); box (2L); box (4L); box ("four"); box (5.5); box (6L); box ("33"); box ("8")] [98L; 1L; 2L; 4L; 6L]
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [box ([box (7L); box ((-1L)); box (2L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box ((-1L)); box (2L)]); box ([box (7L); box ((-1L)); box (2L)]); box (9L)] [1L; 9L]
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9"); box ([box (5L); box (6L)]); box ([]: obj list)] [1L; 4L]
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [box (1L); box ("33"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L); box (1L)] [1L; 1L; 4L; 1L]
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [box (4L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [4L; 4L]
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")]); box ("4"); box ([box (2L); box ("3")])] [1L; 7L]
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [box ("33"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L); box (4L)] [1L; 4L; 4L]
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")]); box ([box (2L); box ("3")])] [7L]
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (7L); box (8L); box (7L)]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L); box (7L)]); box (9L)] [1L; 9L]
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ("bb"); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [box ([box (5L); box (8L); box (1L); box (6L)]); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (4L)])] [0L; 1L]
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L)] [5L; (-7L); 0L; 5L]
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [box (1L); box (10L); box ([box (2L); box ("3")]); box ([box ((-82L)); box (6L)]); box ([box (5L); box (6L)]); box ([box ((-82L)); box (6L)]); box ([box (7L); box (2L)]); box ([box (7L); box (2L)]); box (9L)] [1L; 10L; 9L]
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [box (1L); box ([box ("3")]); box ([box (4L)]); box ([box (7L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (5L); box (6L)]); box ([box (7L); box (5L); box (6L)])] [1L; 9L]
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [box (3L); box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box (9.0); box ("four"); box (3L)] [3L; 0L; 2L; 3L; 6L; 3L]
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [box (1L); box ([]: obj list); box (8L); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (10L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box ([]: obj list)] [1L; 8L; 9L; 10L]
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [box (1L); box (2L); box (4L); box (5.6); box ([]: obj list); box (dict [(box ("64"), box (true)); (box ("-39"), box (false)); (box ("-34"), box (false)); (box ("7"), box (true)); (box ("-75"), box (false)); (box ("10"), box (true)); (box ("-46"), box (true))]); box (1L)] [1L; 2L; 4L; 1L]
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (6L); box ("b"); box (9.0)] [1L; 2L; 4L; 6L]
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box ([box (5L)]); box ([]: obj list)] [9L; 9L]
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (88L); box (89L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box ([box (88L); box (89L)]); box ([box (88L); box (89L)]); box (9L); box ([box (2L); box ("3"); box (2L)])] [1L; 9L]
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L); box (7L); box (8L)]); box ([box (8L); box (7L); box (8L)]); box ((-1L)); box ([]: obj list)] [8L; (-1L)]
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box ([box (4L)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (4L)]); box ([box (5L); box (6L); box ("7")]); box ([box (4L)])] [5L; (-7L); 0L]
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [box (1L); box ([box (4L)]); box ([box (5L)]); box (10L); box (9L); box ([box (5L)]); box (10L)] [1L; 10L; 9L; 10L]
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [box (0L); box (2L); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four")] [0L; 2L; 3L; 6L]
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [box ([]: obj list); box ([]: obj list); box ([box (5L); box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([]: obj list)] [9L]
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)])] [1L; 9L]
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (4L)]); box ([box (4L)]); box ([box (7L); box (8L)]); box ([box (4L)]); box ([box (5L)])] [9L]
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (6L); box (8L); box (6L); box (4L); box (6L)]); box ([box (6L); box (8L); box (6L); box (4L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)])] [1L; 9L; 1L]
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box ([box (4L)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L)); (box ("2"), box ((-85L)))]); box ([box (4L)]); box ([box (5L); box (6L); box ("7")]); box ([box (4L)])] [5L; (-7L); 0L]
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [box (0L); box (2L); box (3L); box ("foneour"); box (5.5); box (6L); box ("seven"); box (10.26739187055086); box ("8"); box (9.0)] [0L; 2L; 3L; 6L]
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [box ([box (true); box (true); box (false); box (false)]); box (1L); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box (1L); box ([]: obj list)] [1L; 8L; 9L; 9L; 1L]
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [box ([box (6L); box (5L)])] []
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ("bb"); box ([box (5L); box (6L); box ("7")]); box ((-7L))] [5L; (-7L); 0L; (-7L)]
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("3")])] [1L; 9L]
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (4L); box (4L)]); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box (91L); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (8L); box (5L); box (8L); box (7L); box (6L); box (6L)])] [91L; 9L; 1L]
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [box (1L); box ((-8L)); box (4L); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (31L); box (0L); box ("9"); box ([box (7L); box ("8r")])] [1L; (-8L); 4L; 31L; 0L]
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false); box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")])]); box ([]: obj list); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false); box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")])]); box (9L); box ([box (9L)])] [10L; 9L; 9L; 9L]
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [box ([]: obj list); box (8L); box (8L)] [8L; 8L]
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [box (2L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (5L); box (dict [(box ("six"), box (6L))])] [2L; 1L; 5L]
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L); box (5L)]); box ([box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (4L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (8L)] [8L]
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box (8L); box ([box (5L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box ([box (7L); box (8L)])] [1L; 8L; 8L; 9L; 9L]
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([]: obj list); box ([box (false); box (false); box (false); box (false); box (false); box (false); box (false); box (true)]); box (4L); box ([box (7L); box ("8")]); box (""); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 4L; 1L]
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [box (6L); box (1L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (6L); box (8L)]); box ([box (7L); box (8L); box (6L); box (8L)]); box (7L); box ([]: obj list); box (7L)] [6L; 1L; 7L; 7L]
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box (8L); box (49L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box ([box (7L); box (8L)])] [1L; 8L; 8L; 49L; 9L]
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [box (false); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); (null: obj); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ((-46L)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L; (-46L)]
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box (9L); box (1L); box (9L)] [1L; 9L; 1L; 9L]
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (1L); box (9L)]); box ([box (true); box (false); box (false); box (2.160209422392441); box ("OCEUXUKZO"); box (false); box (49L); box (true)]); box ([box (1L); box (9L)]); box ([box (false); box (false); box (false); box (true); box (true); box (true); box (false)]); box (10L); box ([box (1L); box (9L)]); box ([box (1L); box (9L)])] [10L; 10L]
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [box (1L); box (2L); box (10L); box (4L); box (5.5); box (6L); box ("b"); box (9.0)] [1L; 2L; 10L; 4L; 6L]
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)])] [1L; 8L; 9L; 9L]
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-34L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (false)] [5L; (-34L); 1L]
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ("bb"); box ([box (5L); box (6L); box ("7")]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [box ([]: obj list); box (1L); box ([box (3L); box (8L); box (4L)]); box ([box (3L); box (8L); box (4L)]); box ([]: obj list); box ([box (3L); box (8L); box (4L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [box (true); box (false); (null: obj); box (1.3); box (5L); (null: obj); box ((-7L)); box (0L); box (6L); box ("a"); box ("b"); box ([]: obj list); box ([box (78.78537654009631)]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L); box (4L)]); box ([box (5L); box (6L); box ("7")]); (null: obj); box ([box (3L); box (4L); box (4L)]); box ([box (78.78537654009631)]); box (false); box ("a")] [5L; (-7L); 0L; 6L]
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [box (2L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (5L); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)])] [2L; 1L; 5L]
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (7L); box (5L); box (6L); box (6L)]); box ([box (7L); box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box (1L); box (9L); box ([box (7L); box (5L); box (6L); box (6L)])] [1L; 9L; 1L; 1L; 9L]
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [box ([box (2L); box ("8"); box ("3")]); box ([box (8L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("8"); box ("3")]); box ([box (2L); box ("8"); box ("3")])] [9L]
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [box (1L); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9"); box ([box (5L); box (6L)]); box ([]: obj list)] [1L; 4L]
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (33L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (33L); box (8L); box (7L); box (6L); box (6L)]); box ([box (8L); box (5L); box (33L); box (8L); box (7L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (33L); box (4L); box (4L)]); box ([box (8L); box (5L); box (33L); box (8L); box (7L); box (6L); box (6L)])] [9L]
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [box (1L); box ([box (2L); box ("3")]); box ([box (5L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [box ([box (2L); box ("3"); box (2L)])] []
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [box (4L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9"); box ([]: obj list)] [4L; 4L]
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [box ("8seven"); box (2L); box (false); box (2L); box (3L); box ("four"); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (5.6); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ([box (3L); box (4L)]); (null: obj); box ([box (5L); box (6L); box ("7")]); box ([]: obj list)] [5L; (-7L); 1L]
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [box ([]: obj list); box (88L); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (8L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (8L); box (8L)]); box ([box (8L); box (8L)]); box ([box (5L)]); box ([]: obj list)] [88L; 9L; 9L]
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [box (2L); box (false); box (2L); box (3L); box ("four"); box ("sevefour"); box (3L); box (5.5); box (6L); box (false); box ("seven"); box ("8"); box (9.0); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [box (1L); box ([box (4L)]); box ([box (5L); box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false); box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")])]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L)] [10L; 9L; 9L; 9L; 9L]
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ((-6L)); box (1L); box (1L); box (9L)] [1L; 9L; (-6L); 1L; 1L; 9L]
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (7L); box (7L); box (8L)]); box ([box (5L)])] [9L]
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [box ([box (4L)]); box (5L); box (8L); box ([box (4L)])] [5L; 8L]
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box ([box (7L); box (8L)]); box ([]: obj list)] [1L; 8L; 9L; 9L]
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L); box (8L); box (8L)]); box (9L); box (1L); box (9L); box ([]: obj list); box ([box (8L); box (8L); box (8L)]); box (9L)] [1L; 8L; 9L; 1L; 9L; 9L]
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [box ([box (2L); box ("3")]); box ([box (5L)]); box ([box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (8L); box (6L); box (6L)])] [9L; 1L]
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [box ("8seven"); box (2L); box (false); box (2L); box (3L); box ("four"); box (3L); box (5.5); box (6L); box ("seve"); box ("8"); box (5.6); box ("8")] [2L; 2L; 3L; 3L; 6L]
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [box (1L); box (2L); box ("3"); box (4L); box (4.38335732992138); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4.38335732992138)] [1L; 2L; 4L; 1L]
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [box (false); box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L)] [5L; (-7L); 0L; 5L]
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [box (2L); box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (5L); box (dict [(box ("six"), box (6L))]); box ("one")] [2L; 1L; 5L]
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [box (1L); box (2L); box (10L); box (4L); box ("b"); box (9.0)] [1L; 2L; 10L; 4L]
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("8"); box (2L)] [1L; 2L; 3L; 6L; 2L]
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [box ([box ("5"); box ("5")]); box ([box ("5"); box ("5")]); box ([box ("5"); box ("5")]); box (7L); box ([box (2L); box ("3")])] [7L]
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [box ((-85L)); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [(-85L)]
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [box (1L); box (10L); box ([box (2L); box ("33"); box ("3")]); box ([box ((-82L)); box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box ([box (7L); box (2L)]); box (9L)] [1L; 10L; 9L]
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box ((-14.291974746911734)); box (78.78537654009631); box ((-64.85350532834121)); box (9.0); box (2.1936660852041427); box (4.38335732992138); box (10.26739187055086); box (46.39190795333232); box ((-64.85350532834121))]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (5L)]); box ([box (5L)]); box ([]: obj list)] [9L]
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [box ([box (1L)]); box ([box ("abc"); box ("def")]); box ([box (1L)])] []
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [box (1L); box ([box (5L); box (5L)]); box (10L); box (9L); box ([box (5L); box (5L)])] [1L; 10L; 9L]
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [box (1L); box ([box (4L)]); box (0L); box ([box (5L)]); box ([box (7L); box (8L); box (7L)]); box ([box (7L); box (8L); box (7L)]); box (8L)] [1L; 0L; 8L]
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [box ([box (1L); box ("2")]); box ([box ("3"); box ("33"); box (4L)]); box ([box (5L)]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (5L)])] []
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [box ([box (2L); box ("gxqoouhnE3")]); box (6L); box ([box (2L); box ("gxqoouhnE3")])] [6L]
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [box (true); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 1L]
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [box ([]: obj list); box ([]: obj list); box ([box (5L); box (5L)]); box ([box ((-14.291974746911734)); box (78.78537654009631); box ((-64.85350532834121)); box (9.0); box (2.1936660852041427); box (4.38335732992138); box (10.26739187055086); box (46.39190795333232); box ((-64.85350532834121))]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([]: obj list); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))])] [9L]
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [box (true); box (false); box (true); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (false)] [5L; (-7L); 1L]
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box (1L); box (5L); box (5L)] [1L; 1L; 1L; 5L; 5L]
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [box (2L); box ("foneour"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [2L; 6L]
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box ([]: obj list)] [10L; 9L; 9L; 9L]
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [box (2L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (2L); box (dict [(box ("six"), box (6L))])] [2L; 2L]
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [box (1L); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (5L)]); box ([box (5L)]); box ([]: obj list); box ([]: obj list)] [9L]
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [box (1L); box ("one"); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("six"), box (6L))]); box (5L); box (dict [(box ("six"), box (6L))]); box ("one"); box ([box (1L); box (2L); box (3L)])] [1L; 5L]
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (6L); box ("seven"); box (5.47111118517439); box ("8"); box (9.0); box (9.0)] [1L; 2L; 4L; 6L]
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)])] [9L; 9L]
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [box (1L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L); box (4L); box (4L); box (4L); box (4L)] [1L; 4L; 1L; 4L; 4L; 4L; 4L; 4L]
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [box ([box (8L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (8L)])] [1L]
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L)] [5L; 0L; 5L]
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (5L); box (4L); box (5L); box (5L)]); box ([box (32L); box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (5L); box (4L); box (5L); box (5L)]); box ([box (32L); box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (5L); box (4L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (88L); box (89L)]); box ([box (5L); box (7L); box (6L)]); box ([box (7L); box (88L); box (8L)]); box ([box (88L); box (89L)]); box ([box (88L); box (89L)]); box ([box (5L); box (7L); box (6L)]); box ([box (2L); box ("3"); box (2L)])] [1L]
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [box (1L); box (2L); box ("3"); box (4L); box (0L); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 2L; 4L; 0L; 1L]
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box (dict ([]: (obj * obj) list)); box (1L); box (4L)] [1L; 4L; 1L; 4L]
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [box ([box (1L); box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box (1L); box ("2")])] []
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (2L)); (box ("b"), box (2L)); (box ("aa"), box (3L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box (8L); box ([box ((-12.150421779464011)); box (26.154702412083537); box (5.6)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box (51L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L)] [10L; 8L; 9L; 9L; 51L; 9L; 9L]
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [box (1L); box ([box (2L); box (4L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8"); box (7L)]); box ("9"); box (7L); box ("9"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 7L; 1L]
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [box (1L); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box (1L)] [1L; 4L; 1L]
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four"); box (9.0); box (3L)] [1L; 2L; 3L; 6L; 3L]
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [box ([]: obj list); box ([]: obj list); box ([box (6L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box ([box (6L)]); box (9L); box ([box (6L)]); box ([box (6L)]); box ([box (6L)]); box ([]: obj list)] [9L]
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [box (true); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ("bb"); box ([box (5L); box (6L); box ("7")]); box ([box (5L); box (6L); box ("7")]); box ([]: obj list)] [5L; (-7L); 0L]
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [box (1L); box ([box (2L); box (4L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ("9"); box (dict [(box ("5.992347830691955"), box ("cLcCOaRd"))]); box (1L)] [1L; 4L; 1L]
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [box ([box (5L); box (8L); box (1L); box (6L); box (8L)]); box (2L); box ((-1L)); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L); box (8L)]); box ([box (5L); box (8L); box (1L); box (6L); box (8L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)])] [2L; (-1L); 1L]
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [box ([box ("3"); box ("33"); box (4L)]); box ([box (5L); box ("six")]); box ([box ("8"); box ("seven"); box ("8")]); box ([box ("8"); box ("seven"); box ("8")])] []
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [box (1L); box ([box (4L)]); box ([box (5L)])] [1L]
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [box (1L); box (2L); box (4L); box (5.6); box ([]: obj list); box (dict [(box ("64"), box (true)); (box ("-39"), box (false)); (box ("-34"), box (false)); (box ("7"), box (true)); (box ("-75"), box (false)); (box ("10"), box (true)); (box ("-46"), box (true))]); box (1L); box (4L)] [1L; 2L; 4L; 1L; 4L]
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [box (1L); box ([box (2L)]); box (10L); box ([box (2L); box ("3")]); box ([box ((-82L)); box (6L)]); box ([box ((-82L)); box (6L)]); box ([box (2L)]); box ([box (2L)]); box (9L)] [1L; 10L; 9L]
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [box ([]: obj list); box ([]: obj list); box ([box (5L); box (5L)]); box ([box ((-14.291974746911734)); box (78.78537654009631); box ((-64.85350532834121)); box (9.0); box (2.1936660852041427); box (4.38335732992138); box (10.26739187055086); box (46.39190795333232); box ((-64.85350532834121))]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([]: obj list); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (5L); box (5L)])] [9L]
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [box (1L); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ((-82L)); box (1L)] [1L; 4L; (-82L); 1L]
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [box (1L); box ([box (5L); box (5L)]); box (10L); box (9L); box ([box (5L); box (5L)]); box (9L)] [1L; 10L; 9L; 9L]
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [box ([box (5L); box (6L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)])] [1L; 9L]
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [box ([box (1L); box ("2")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9"); box ([box (5L)])] [1L; 4L; 1L]
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [box (1L); box ([box (2L); box ("cLcCOaRd")]); box ([box (8L); box (5L); box ((-82L)); box (6L); box (6L)]); box ([box (4L)]); box ([box (8L); box (5L); box ((-82L)); box (6L); box (6L)]); box ([box (8L); box (5L); box ((-82L)); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (2L); box ("cLcCOaRd")]); box (1L)] [1L; 9L; 1L]
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box ([box (5L); box (6L)]); box (1L)] [1L; 9L; 1L]
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [box (10L); box ([]: obj list); box ([box (5L)]); box ([box (9L); box (9L)]); box (9L); box ([]: obj list); box ([box (9L); box (9L)]); box ([box (false); box (false); box (false); box (true); box (true); box (true); box (false)]); box (9L); box ([box (9L); box (9L)])] [10L; 9L; 9L]
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [box (10L); box ([box (2L); box ("33sixx"); box ("3")]); box (10L); box ([box (2L); box ("33sixx"); box ("3")]); box ([box ((-82L)); box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (2L)]); box ([box (7L); box (2L)]); box (9L); box (10L)] [10L; 10L; 9L; 10L]
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [box ([box ("5")]); box ([box ("5")]); box (7L); box ([box (2L); box ("3")]); box (7L)] [7L; 7L]
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [box ([]: obj list); box ([]: obj list); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true); box (true)]); box ([box (6L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box ([box (6L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true); box (true)])] [9L]
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [box (1L); box ([box (5L); box (5L); box (5L)]); box (dict [(box ("three"), box (3L))]); box ([box (5L); box (5L); box (5L)]); box (dict [(box ("-87.67350452877344"), box (false)); (box ("26.154702412083537"), box (true)); (box ("10.26739187055086"), box (false))]); box ([box (32L); box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (5L); box (5L); box (5L)]); box ([box (32L); box (1L); box (31L); box (2L); box (3L); box (1L)]); box ([box (5L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [box ([box (true); box (true); box (false); box (false)]); box (1L); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box (1L)] [1L; 8L; 9L; 9L; 1L]
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [box (1L); box (1L); box ("3"); box (4L); box (4.38335732992138); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4.38335732992138)] [1L; 1L; 4L; 1L]
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [box ([box (7L); box (8L); box (7L); box (8L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (7L); box (8L); box (7L); box (8L)]); box (9L); box ([box (7L); box (8L); box (7L); box (8L)]); box ([box (5L); box (6L)]); box ([box (2L); box ("3")])] [1L; 9L]
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict [(box ("82"), box ("JEXjp")); (box ("89"), box ("33sixx")); (box ("52"), box ("rHiG")); (box ("37"), box ("seven")); (box ("81"), box ("a")); (box ("-17"), box ("yPnTiQSee")); (box ("9"), box ("EM")); (box ("46"), box ("gxqoouhnE")); (box ("-8"), box ("AFlfnbQj")); (box ("58"), box (""))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (2L)); (box ("b"), box (2L)); (box ("aa"), box (3L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [box (1L); box ([box (2L); box ("3")]); box ("44"); box ([box ("5"); box (6L)]); box (7L); box (7L)] [1L; 7L; 7L]
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [box ([box ("3"); box (4L)]); box ([box ("sixx"); box (5L); box ("six")]); box ([]: obj list); box ([box ("sixx"); box (5L); box ("six")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [box ("oe"); box (2L); box (1L); box ("one"); box ([box (1L); box (3L)]); box (dict [(box ("six"), box (6L))])] [2L; 1L]
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (10L); box ([box (5L); box (6L)])] [1L; 10L]
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [box (1L); box ([box (2L); box ("3")]); box ([box (46L)]); box ([box (5L); box (6L); box (5L)]); box ([box (7L); box (8L)])] [1L]
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [box (0L); box (2L); box (3L); box ("four"); box ((-56.438301600649005)); box (5.5); box (6L); box ("8"); box (9.0)] [0L; 2L; 3L; 6L]
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (false); box (1L); box ("33"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 1L]
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [box ([box (4L)]); box ([box (5L); box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)])] [9L]
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (5L); box (8L); box (6L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (7L); box (8L)])] [9L; 1L]
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (88L); box ((-46L))]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box ([box (88L); box ((-46L))]); box ([box (88L); box ((-46L))]); box (9L); box ([box (2L); box ("3"); box (2L)])] [1L; 9L]
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [box (1L); box ([box (2L); box (4L); box (3L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ("9"); box (dict [(box ("5.992347830691955"), box ("cLcCOaRd")); (box ("-12.150421779464011"), box ("cLRcCOaRd"))]); box (1L); box ([]: obj list)] [1L; 4L; 1L]
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [box (10L); box ([]: obj list); box ([box ([box ("gKLFhi"); box ("3"); box ("rHiG"); box ("three"); box ("7"); box ("KGNzr"); box ("four")]); box (false); box (true); box (9.0); box (false)]); box (8L); box ([box ((-12.150421779464011)); box (26.154702412083537); box (5.6)]); box ([box (5L)]); box ([box (9L)]); box (9L); box (9L); box (6L); box ([]: obj list); box ([box (9L)]); box (9L); box ([box (9L)]); box (9L); box ([box ((-12.150421779464011)); box (26.154702412083537); box (5.6)])] [10L; 8L; 9L; 9L; 6L; 9L; 9L]
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [box (true); box (false); (null: obj); box (1.3); (null: obj); box ((-7L)); box (0L); box (6L); box ("a"); box ("b"); box ([]: obj list); box ([box (78.78537654009631)]); box ([box ("AfNJ"); box ("N"); box ("VAsp"); box ("XpdkWQlEq"); box ("yPnTiQSeeb"); box ("T"); box ("voJZE"); box ("a"); box ("yPnTiQSeeb"); box ("chs")]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L); box (4L)]); box ([box (5L); box (6L); box ("7")]); (null: obj); box ([box (78.78537654009631)]); box (false); box ("a")] [(-7L); 0L; 6L]
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [box ([]: obj list); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (7L); box (8L)]); box (9L); box ([box (5L)]); box ([box (7L); box (7L); box (8L)]); box ([box (5L)]); box ([box (5L)])] [9L]
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [box ([box (5L); box (8L); box (1L); box (6L)]); box ((-75L)); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (0L); box (1L); box (1L); box ([box (5L); box (8L); box (1L); box (6L)])] [(-75L); 0L; 0L; 1L; 1L]
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [box (false); box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L); box ((-7L))] [5L; (-7L); 0L; 5L; (-7L)]
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [box ([box ("3"); box ("33"); box (4L)]); box ([box (5L)]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [box ([box ("2")]); box ([box ("abc"); box ("def")]); box ([box ("2")])] []
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [box ([box (2L); box ("3")]); box (7L); box ([box (2L); box ("3")]); box (7L)] [7L; 7L]
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [box (2L); box (3L); box (5.5); box (6L); box ("seven"); box (9.0); box ("four")] [2L; 3L; 6L]
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (8L); box ((-34L))]); box ([box (5L)]); box ([]: obj list); box ((-17L)); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9")] [1L; 4L; (-17L)]
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [box (true); box (false); box (true); box (true); box (true); box (false); box (false)] []
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [box ([box ("5"); box ("5")]); box ([box ("5"); box ("5")]); box ([box ("5"); box ("5")]); box (7L); box ([box (2L); box ("3"); box ("3")])] [7L]
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [box ([box ("3"); box (4L)]); box ([box ("XpdkWQlEq"); box (5L); box ("six")]); box ([]: obj list); box ([box ("XpdkWQlEq"); box (5L); box ("six")]); box ([box ("XpdkWQlEq"); box (5L); box ("six")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [box (1L); box ([box ("33"); box (2L); box ("3")]); box ("4"); box ([box ("33"); box (2L); box ("3")]); box ("five"); box ([box ("5"); box (6L)]); box ([box ("33"); box (2L); box ("3")]); box (1L)] [1L; 1L]
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L); box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ("yPnTiQSee"); box (8L); box (4L)] [4L; 8L; 4L]
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [box (3L); box (0L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("four"); box (3L); box (6L)] [3L; 0L; 2L; 3L; 6L; 3L; 6L]
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [box (2L); box (1L); box ([box (2L); box (3L)]); box (4L); box ([box ((-17L)); box (5L)]); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9"); box ([box ((-17L)); box (5L)])] [2L; 1L; 4L; 1L]
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [box (1L); box ([box (2L); box ("3")]); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box (1L); box (9L)] [1L; 1L; 9L]
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [box (1L); box ([box (4L); box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box ((-6L)); box (1L); box (88L); box (9L)] [1L; (-6L); 1L; 88L; 9L]
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [box ([box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("2")]); box ([box ("eightabc"); box ("def")])] []
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [box ([]: obj list); box ([]: obj list); box ([box (5L); box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (5L); box (5L)]); box ([box (5L); box (5L)]); box ([box (5L); box (5L)])] [9L; 9L]
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [box (1L); box ([box (2L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (64L); box ([box (2L); box ("3")]); box (7L)] [1L; 64L; 7L]
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [box ((-85L)); box ([box (7L); box (8L); box (8L)]); box (1L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (8L)]); box (7L); box ([]: obj list)] [(-85L); 1L; 7L]
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [box (1L); box ("33"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L); box (4L); box (4L); box (4L); box (4L); box (4L); box ([]: obj list)] [1L; 4L; 1L; 4L; 4L; 4L; 4L; 4L]
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [box ([]: obj list); box (8L); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (10L); box ([]: obj list); box ([]: obj list); box ([]: obj list)] [8L; 9L; 10L]
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [box (1L); box ([]: obj list); box ([box (4L)]); box ([box (7L); box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (5L); box (6L)]); box ([box (7L); box (5L); box (6L)])] [1L; 9L]
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [box (1L); box ([box ("3")]); box ([box (4L)]); box ([box (7L); box (5L); box (6L)]); box ([box (7L); box (8L)]); box ((-34L)); box ([box (7L); box (5L); box (6L)]); box ([box (7L); box (5L); box (6L)])] [1L; (-34L)]
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [box ("foneour"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (9.0)] [6L]
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [box ([]: obj list); box ([box ("abc"); box ("def")]); box ([]: obj list)] []
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [box ([box (4L)]); box ([box (5L)]); box (9L); box ([box (4L)]); box ([box (4L)]); box ([box (7L); box (8L)]); box ([box (5L)])] [9L]
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [box ([box (7L); box (8L); box (7L); box (8L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (7L); box (8L); box (7L); box (8L)]); box (9L); box ([box (7L); box (8L); box (7L); box (8L)]); box ([box (5L); box (6L)]); box ([box (2L); box ("3")]); box ([box (7L); box (8L); box (7L); box (8L)])] [1L; 9L]
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [box (1L); box ([box (4L)]); box (9L); box ([]: obj list); box (9L); box ([]: obj list); box (9L)] [1L; 9L; 9L; 9L]
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [box (1L); box ([box (2L); box ("3")]); box ([box (8L)]); box (2L); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 2L; 9L]
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [box ([box (5L); box (8L); box (1L); box (6L)]); box (2L); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)]); box ([box (2L); box ("3")])] [2L; 0L; 1L]
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [box (1L); box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box (0L); box ([]: obj list); box (1L); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9")] [1L; 1L; 4L; 0L; 1L]
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [box (1L); box (3L); box (3L); box ("8"); box (5.5); box ("seven"); box ("8"); box (9.0); box (5.5); box (9.0)] [1L; 3L; 3L]
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [box ([box (5L); box (8L); box (1L); box (6L)]); box ((-75L)); box (0L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (5L); box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (0L); box (1L); box (1L); box (1L); box ([box (5L); box (8L); box (1L); box (6L)])] [(-75L); 0L; 0L; 1L; 1L; 1L]
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [box ([box (4L); box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box ([box (4L); box (4L)]); box ([box (4L); box (4L)]); box ([box (7L); box (8L)]); box ([box (4L); box (4L)]); box ([box (5L)])] [9L]
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [box (1L); box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L); box (8L)]); box ([box (5L)])] [1L]
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict [(box ("-70.36440522028158"), box ("4")); (box ("5.5"), box ("JGIGeY"))]); box (1L)] [1L; 2L; 4L; 1L]
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [box (1L); box ([box (2L); box ("3")]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (6L); box (8L); box (6L); box (5L); box (6L); box (5L)]); box ([box (7L); box (8L)]); box (9L); box (1L)] [1L; 9L; 1L]
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [box ([]: obj list); box (88L); box ([]: obj list); box ([box (5L)]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (8L); box (8L)]); box (9L); box (9L); box ([box (5L)]); box ([box (8L); box (8L)]); box ([box (8L); box (8L)]); box ([box (5L)]); box ([]: obj list); box (9L)] [88L; 9L; 9L; 9L]
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [box (1L); box ([box (2L); box ("3")]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (4L)]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (8L); box (5L); box (8L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (2L); box ("3")])] [1L; 9L; 1L]
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [box (1L); box (2L); box ("88KGNzr"); box (4L); box (0L); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 2L; 4L; 0L; 1L]
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [box ([box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([box ("2")]); box ([box ("abc"); box ("de"); box ("def")])] []
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [box ([box (4L); box (4L)]); box (1L); box ([box (4L); box (4L)]); box ([box (5L)]); box (10L); box (9L); box (1L); box ([box (5L)]); box (10L)] [1L; 10L; 9L; 1L; 10L]
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [box ([]: obj list); box ([]: obj list); box ([box (false); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (7L); box (8L)]); box ([box (false); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box (9L); box ([box (6L)]); box ([box (false); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)])] [9L]
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [box (1L); box ([box (4L)]); box ([box (7L); box (8L); box (8L)]); box (8L); box (1L)] [1L; 8L; 1L]
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [box (1L); box ((-8L)); box ([box (7L); box (88L); box ("8r")]); box (4L); box ([box (7L); box (88L); box ("8r")]); box ([]: obj list); box ([box (7L); box (88L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (31L); box (0L); box ("9")] [1L; (-8L); 4L; 31L; 0L]
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [box ([box (5L); box (8L); box (1L); box (6L); box (5L)]); box (98L); box (2L); box ([box (4L)]); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (8L); box (1L); box (6L); box (5L)]); box ([box (5L); box (8L); box (1L); box (6L); box (5L)]); box ([box (7L); box (8L)]); box (1L); box ([box (5L); box (8L); box (1L); box (6L); box (5L)])] [98L; 2L; 1L]
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [box ([box (4L); box ("six"); box (5L); box ("six")]); box ([box (1L); box ("2")]); box ([box (4L); box ("six"); box (5L); box ("six")]); box ([]: obj list); box ([box ("3"); box (4L)]); box ([box (4L); box ("six"); box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (4L); box ("six"); box (5L); box ("six")])] []
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [box (1L); box ([box (4L)]); box ([box (7L); box (8L); box (8L)]); box (8L); box (1L); box ([box (4L)]); box ([box (4L)])] [1L; 8L; 1L]
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [box (1L); box (2L); box (3L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (1L)] [1L; 2L; 3L; 6L; 1L]
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [box (1L); box ([box (4L)]); box ([box (5L); box (5L)]); box ([box (7L); box (8L)]); box ((-1L)); box ([box (7L); box (8L)])] [1L; (-1L)]
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (7L); box ("ilLfRiWjv8"); box ("8")]); box ([box (8L); box ((-34L))]); box ([box (5L)]); box ([]: obj list); box ((-17L)); box ([box (7L); box ("ilLfRiWjv8"); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9rHiG"); box ("9")] [1L; 4L; (-17L)]
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [box (false); box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box (51L); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box (dict [(box ("twPZYf"), box (78L)); (box ("oe"), box ((-17L))); (box ("VAsp"), box (43L)); (box ("bb"), box (54L)); (box ("BuNS"), box (0L)); (box ("PjdhPI"), box ((-34L))); (box ("p"), box ((-91L))); (box ("Zineqra"), box (7L))]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L); box ((-7L))] [5L; (-7L); 0L; 51L; 5L; (-7L)]
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [box (1L); box ([box (2L); box ("3"); box (2L)]); box ([box (88L); box (89L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box ([box (88L); box (89L)]); box ([box (88L); box (89L)]); box (9L); box ([box (2L); box ("3"); box (2L)]); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [box ([box ("2")]); box ([box ("2")]); box ([box ("3"); box ([box (4L); box ("5")])]); box ([]: obj list); box ([box ("abc"); box ("def")]); box ([box ("2")])] []
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [box (1L); box ([box (2L); box (4L); box (3L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box (dict [(box ("5.992347830691955"), box ("cLcCOaRd")); (box ("-12.150421779464011"), box ("cLRcCOaRd"))]); box (1L); box ([]: obj list); box ([box (2L); box (4L); box (3L); box (3L)])] [1L; 4L; 1L]
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [box (1L); box ((-8L)); box ([box (2L); box (3L)]); box (37L); box (4L); box ([box (5L)]); box ([box (7L); box ("8r")]); box ([]: obj list); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (0L); box ("9")] [1L; (-8L); 37L; 4L; 0L]
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [box (1L); box ("2"); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("78.78537654009631"), box (false)); (box ("56.1614380073037"), box (false)); (box ("-56.438301600649005"), box (false))]); box ([box (1L); box (2L); box (3L)]); box ("rjpWKmrF"); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box ((-1L)))]); box (dict [(box ("six"), box ((-1L)))])] [1L]
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box (8L); box (49L); box (9L); box ([box (""); box (false)]); box ([box (8L)]); box ([box (8L)]); box ([box (8L)])] [1L; 8L; 8L; 49L; 9L]
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [box ((-46L)); box (2L); box (1L); box ("one"); box (dict [(box ("six"), box (6L))])] [(-46L); 2L; 1L]
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [box (1L); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L); box (5L)]); box ([box (1L); box (31L); box (2L); box (3L)]); box ([box (4L); box (5L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box ("b"); box ([box ((-77.73982610929997)); box (38.97150492748381); box (5.5); box ((-60.70727279859112))]); box (2.160209422392441); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (3L))]); box ((-8L)); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box (5L)] [5L; (-7L); 0L; (-8L); 5L]
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [box ([box (8L); box (1L); box (6L)]); box (2L); box ((-1L)); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (8L); box (1L); box (6L)]); box ([box (8L); box (1L); box (6L)]); box ([box (7L); box (8L)]); box (1L); box ([box (7L); box (8L)])] [2L; (-1L); 1L]
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [box (0L); box (2L); box (3L); box (5.5); box (6L); box ("seven"); box ("sveven"); box ("88"); box ("four")] [0L; 2L; 3L; 6L]
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [box ([box (4L)]); box ([box (7L); box (8L); box (8L)]); box (8L); box (1L)] [8L; 1L]
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [box ([box (5L); box (6L); box (5L); box (5L); box (5L)]); box (8L); box ([box (5L); box (6L); box (5L); box (5L); box (5L)]); box ([box (5L); box (6L); box (5L); box (5L); box (5L)]); box ([box (5L); box (6L); box (5L); box (5L); box (5L)])] [8L]
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [box (false); box (false); (null: obj); box (1.3); box (dict [(box ("-8"), box ((-33L))); (box ("31"), box (2L)); (box ("2"), box ((-85L)))]); box (5L); box ([box (5L); box ("7")]); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L)] [5L; 0L; 5L]
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [box ([box (4L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (8L); box (8L)] [8L; 8L]
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [box (1L); box ([]: obj list); box (8L); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (9L); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box (10L); box ([]: obj list)] [1L; 8L; 9L; 9L; 10L]
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [box ([]: obj list); box ([]: obj list); box ([box (4L)]); box ([box ((-14.291974746911734)); box (78.78537654009631); box ((-64.85350532834121)); box (9.0); box (2.1936660852041427); box (4.38335732992138); box (10.26739187055086); box (46.39190795333232); box ((-64.85350532834121))]); box ([box (true); box (true); box (true); box (true); box (false); box (true); box (true); box (true); box (true)]); box ([box (3L); box ((-82L)); box (4L); box ((-7L)); box ((-85L))]); box ([box (7L); box (8L)]); box (9L); box ([box (4L)]); box ([box (4L)]); box ([box (4L)]); box ([]: obj list); box ([]: obj list)] [9L]
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [box (1L); box ((-8L)); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([box (7L); box ("8r")]); box (dict ([]: (obj * obj) list)); box (0L); box ("9")] [1L; (-8L); 4L; 0L]
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [box (1L); box ([]: obj list); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (8L)]); box (9L); box (9L); box ([]: obj list); box ([box (8L)]); box ([box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [box ([]: obj list); box (1L); box ([box (3L); box (8L); box (4L)]); box ([box (3L); box (8L); box (4L)]); box ([]: obj list); box ([box (3L); box (8L); box (4L)]); box ([box (7L)]); box (9L); box ([box (7L)])] [1L; 9L]
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [box (false); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box (true); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict [(box ("82"), box ("JEXjp")); (box ("89"), box ("33sixx")); (box ("52"), box ("rHiG")); (box ("37"), box ("seven")); (box ("81"), box ("a")); (box ("-17"), box ("yPnTiQSee")); (box ("9"), box ("EM")); (box ("46"), box ("gxqoouhnE")); (box ("-8"), box ("AFlfnbQj")); (box ("58"), box (""))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (2L)); (box ("b"), box (2L)); (box ("aa"), box (3L))]); box ([box (3L); box (4L)]); box ([box (5L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (5L); box (6L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box (1L); box ([box (4L)]); box ([box (7L); box (8L)])] [1L; 9L; 1L]
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [box ([box (1L); box ("2")]); box ([box ("3"); box ("JGIGeY3"); box ("33"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")])] []
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [box ([]: obj list); box (1L); box ([box (3L); box (8L); box (4L)]); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [box (1L); box ((-8L)); box (4L); box ([box (7L)]); box ([box (7L)]); box ([]: obj list); box ([box (7L)]); box (31L); box (0L); box ("9"); box ([box (7L)]); box (4L)] [1L; (-8L); 4L; 31L; 0L; 4L]
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (1L); box ("a"); box ("b"); box ([box (10L); box (dict ([]: (obj * obj) list)); box (false); box (6L); box ((-86L)); box (2.1936660852041427); box (true); box ("six"); box ("gRH")]); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ([box (3L); box (4L)]); (null: obj); box ([box (5L); box (6L); box ("7")]); box ([]: obj list); box ([]: obj list)] [5L; (-7L); 1L]
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [box (6L); box (2L); box ([box (33L); box (1L); box (3L)]); box (1L); box ("one"); box ([box (33L); box (1L); box (3L)]); box (dict [(box ("six"), box (6L))]); box ("one")] [6L; 2L; 1L]
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [box (1L); box ([box (2L); box (3L)]); box (4L); box ([box (5L)]); box ([]: obj list); box (4L); box ([box (7L); box ("8")]); box ("two"); box (dict ([]: (obj * obj) list)); box (1L)] [1L; 4L; 4L; 1L]
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [box (1L); box (2L); box (4L); box ("four"); box (5.5); box (7L); box ("8"); box (9.0)] [1L; 2L; 4L; 7L]
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [box ([box (8L)]); box (1L); box ([box (2L); box ("3")]); box ([box (4L)]); box ([box (8L)]); box ([box (8L)])] [1L]
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [box (1L); box ((-8L)); box (4L); box ([box (7L)]); box ([box ([box ((-96L)); box ((-56.012823445328074)); box ("kWifGJ"); box ([box (true); box (false); box (false); box (true)])]); box ("ZAzrtCG"); box (10.705168450500778)]); box ([box (7L)]); box ([]: obj list); box ([box (7L)]); box (31L); box (0L); box ("9"); box ([box (7L)]); box (4L)] [1L; (-8L); 4L; 31L; 0L; 4L]
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [box (2L); box ([box (2L); box ("3"); box (2L)]); box ([box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [2L; 9L]
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [box (1L); box ([]: obj list); box (8L); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (""); box (false)]); box ([box (7L); box (8L)]); box ([box (7L); box (8L)])] [1L; 8L; 9L; 9L]
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [box (0L); box (89L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (2L); box (2L)] [0L; 89L; 2L; 3L; 6L; 2L; 2L]
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("four"); box (9.0); box (3L); box (2L)] [1L; 2L; 3L; 6L; 3L; 2L]
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [box (1L); box ([box (2L); box (2L); box ("3")]); box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box (2L); box ("3")]); box (1L)] [1L; 7L; 1L]
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [box (false); box (false); box ((-6L)); box (false); (null: obj); box (1.3); box (5L); box ([box (5L); box ("7")]); box ((-7L)); box (0L); box ("a"); box (51L); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box (dict [(box ("twPZYf"), box (78L)); (box ("oe"), box ((-17L))); (box ("VAsp"), box (43L)); (box ("bb"), box (54L)); (box ("BuNS"), box (0L)); (box ("PjdhPI"), box ((-34L))); (box ("p"), box ((-91L))); (box ("Zineqra"), box (7L))]); box ([box (5L); box ("7")]); box ([box (5L); box ("7")]); box (5L); box ((-7L))] [(-6L); 5L; (-7L); 0L; 51L; 5L; (-7L)]
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [box (true); box (false); box (1L); box (1.0); box ("1"); box ([box (1L)]); box (dict [(box ("1"), box (1L))]); (null: obj)] [1L]
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [(null: obj)] []
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [box (1L); box (2L); box (3L); box (true); box (false)] [1L; 2L; 3L]
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [box (0L); box (0.0); box ("0"); box (false)] [0L]
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [box (3L); box (3L); box (3L); box (3L); box (3L); box (3L); box (3L); box (3L); box (3L); box (3L)] [3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L]
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [box (1L); box (2L); box (3L); (null: obj); box (4L); box (5L); (null: obj); box (6L)] [1L; 2L; 3L; 4L; 5L; 6L]
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [box (dict ([]: (obj * obj) list)); box ([]: obj list); box ("")] []
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [(null: obj); box (true); box (false); box (""); box (dict ([]: (obj * obj) list)); box ([]: obj list); box (""); box ([]: obj list)] []
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [box (1.23); box ("1"); box (18L); box (15L); box (83L)] [18L; 15L; 83L]
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 601 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([]: obj list)] []
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box ([]: obj list)] [1L; 2L; 4L]
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [box (1L); box ([box (2L); box ("3")]); box ([box (9L); box (4L)]); box ([box (9L); box (4L)]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [1L]
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0)] [2L; 3L; 5L]
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four")] [2L; 3L; 5L]
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [1L]
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false)] [0L; 2L; 4L]
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("e"), box (4L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L)] [61L; 7L]
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [box (true); box (false); (null: obj); box (0.7145384384689315); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [box (61L); box ([box ("3")]); box ([box ("3")]); box ("4"); box ([box (6L)]); box (7L)] [61L; 7L]
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [15L; 4L]
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false)] []
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box (9.0)] [1L; 2L; 3L; 6L]
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [box (1L); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("HGqT"), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2")); (box ("2"), box (6L))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (6L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list)); box ("2")] [1L]
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [box (true); box (false); box (true); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false)] []
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("three"), box ([box (3L); box (1L); box ("ffour")])); (box ("5"), box ([box (3L); box (1L); box ("ffour")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [0L]
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L))]); box (dict [(box ("five"), box (5L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)])] [0L; 2L; 4L]
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [box (1L); box (dict [(box ("2"), box ("def")); (box ("32"), box ("e")); (box ("9"), box ("ZFWxOITt")); (box ("-77"), box ("KrbucqKYo")); (box ("3"), box ("4")); (box ("-7"), box ("cwhDbmHbxo")); (box ("88"), box ("3")); (box ("-39"), box ("b"))]); box ([box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [box ([box (1L); box (3L)]); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L)])] []
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)])] [0L; 2L; 4L]
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (5.6)] [1L; 2L; 4L]
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (false)] [5L; (-7L); 0L]
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 649 HEP_OK_TOKEN"
    check 650 [box (1L); box ([box (2L); box ("3")]); box ([box (9L); box (4L)]); box ([box (9L); box (4L)]); box ([box (5L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L)] [1L; 9L]
    printfn "ok 650 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 651 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box ((-77L))])] [0L]
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L; 61L]
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box ([]: obj list)] [1L; 2L; 4L]
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (dict [(box ("5.6"), box (37.306238284726476)); (box ("35.50077440707028"), box (0.7145384384689315)); (box ("9.0"), box (77.33841772040307))]); (null: obj)] [5L; (-7L); 0L]
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (false)] []
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false)] []
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [box (true); box (false); (null: obj); box (0.7145384384689315); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (6L); box ("7")]); box ([box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [box (dict [(box ("three"), box ([box (3L)]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [box (2L); box (3L); box ("four"); box (5.5); box (8.103551238465293); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four")] [2L; 3L; 5L]
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (dict ([]: (obj * obj) list))] [0L; 2L; 4L]
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("three"), box ([box (3L); box (1L); box ("ffour")])); (box ("5"), box ([box (3L); box (1L); box ("ffour")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [box ([box ("3")]); box (1L); box ([box ("3")]); box ("cusZwMFvpu"); box ([box ("5"); box (6L)]); box (7L)] [1L; 7L]
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [box (dict [(box ("EWGKODI"), box (true)); (box ("3"), box (false)); (box ("fd"), box (false)); (box ("cwhDbmHbxo"), box (false)); (box ("pZrsjm"), box (false)); (box ("bdef"), box (true))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (5L)] [2L; 3L; 5L; 5L]
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [box (2L); box (3L); box ("four"); box (5.5); box (3L); box ("seven"); box ("8"); box (9.0); box (9.0)] [2L; 3L; 3L]
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [box (1L); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("HGqT"), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L))]); box ([box (1L); box (2L); box (3L)]); box ([box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("-43"), box (81L)); (box ("20"), box (9L)); (box ("2"), box ((-45L))); (box ("-87"), box (true))]); box ("2")] [1L]
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box (1.050449309718769); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict [(box ("-58"), box ("three"))]); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L; 61L]
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (false)); (box ("9.0"), box (false)); (box ("-8.01599287644595"), box (true)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box ("seven"); box (9.0); box ("four")] [1L; 2L; 3L]
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)])] [1L]
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict [(box ("-58"), box ("three"))]); box (true); box (false); box (dict [(box ("-58"), box ("three"))])] [0L; 2L; 4L; 61L]
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62"))]); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)])] [0L]
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))])] []
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("7"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ((-77L)); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (5.6)] [1L; 2L; 4L; (-77L)]
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [box (2L); box (3L); box ("four"); box (5.5); box (8.103551238465293); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (2L)] [2L; 3L; 5L; 2L]
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box ("66")); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [box (1L); box ("2"); box (dict [(box ("35.50077440707028"), box (false)); (box ("-15.842422215662566"), box (true)); (box ("35.28128866609691"), box (false)); (box ("48.26663824348839"), box (false)); (box ("37.306238284726476"), box (false)); (box ("8.103551238465293"), box (false)); (box ("71.56718429097134"), box (false)); (box ("5.6"), box (false))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)])] [1L]
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [box (1L); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L)); (box ("sthree"), box (6L))]); box (dict [(box ("six"), box (6L)); (box ("sthree"), box (6L))]); box (dict [(box ("-43"), box (81L)); (box ("20"), box (9L)); (box ("2"), box ((-45L))); (box ("-87"), box (true))]); box ("2")] [1L]
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] [1L; 29L]
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("5"), box (false))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [0L]
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true)] []
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [box (dict [(box ("one"), box (1L))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("seven"), box ("7")); (box ("ieight"), box (3L))])] []
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)]); box ("2")] [0L]
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box (9.0); box (9.0); box ("four"); box (5L); box (5.5); box (5L)] [2L; 3L; 5L; 5L; 5L]
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list)] []
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("22"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L))]); box (dict [(box ("five"), box (5L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list)] []
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ([]: obj list); box ([]: obj list)] [15L; 4L]
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L)])] [1L; 29L]
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (6L)] [61L; 6L]
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("2")); (box ("9"), box ("ZFWxOITt"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("2")); (box ("9"), box ("ZFWxOITt"))])] []
    printfn "ok 699 HEP_OK_TOKEN"
    check 700 [box (1L); box ([box (2L); box ("3")]); box ([box (9L); box (4L)]); box ([box (9L); box (4L)]); box ([box (5L)]); box ([box (5L)]); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (9L); box (4L)])] [1L; 9L; 9L]
    printfn "ok 700 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 701 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("wsYK"); box (0L)] [0L]
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [box (61L); box (62L); box ([box ("3")]); box ([box ("3")]); box ("4"); box ([box (6L)]); box (7L)] [61L; 62L; 7L]
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)])] [1L; 29L]
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L)])] [0L]
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box (7L); box ("8")]); box ("9"); box ([]: obj list); box ([]: obj list); box ([]: obj list)] [15L; 4L]
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [box (2L); box (3L); box ("four"); box (8.103551238465293); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (2L)] [2L; 3L; 5L; 2L]
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list)); box ("2"); box ("2"); box ([box (1L); box (2L); box (3L)])] [1L]
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("77")]); box (0L)] [5L; (-7L); 0L; 0L]
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [box (true); box (false); box (true); box (true); box (true); box (false); box (true); box (false); box (true); box (true)] []
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict ([]: (obj * obj) list)); box (29L); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L; 61L; 29L]
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [box (1L); box (2L); box (3L); box (88L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0)] [1L; 2L; 3L; 88L; 6L]
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (5.6); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict [(box ("cgvOtL"), box (94L)); (box ("NK"), box (38L)); (box (""), box (93L)); (box ("gRqSI"), box (4L))]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [box ([box (2L); box ("3")]); box (7L); box ("KrbucqKYo"); box ([box ("5"); box (6L)]); box (7L)] [7L; 7L]
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [box ([box (2L); box ("3")]); box (7L); box ("KrbucqKYo"); box ([box ("5"); box (6L)]); box (7L); box (7L)] [7L; 7L; 7L]
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([]: obj list); box ([box ("8")]); box ("9"); box ([]: obj list); box ([box ((-52L)); box (39L); box ((-77L)); box ((-85L)); box ((-31L)); box ((-73L)); box ((-27L))]); box ([]: obj list)] [15L; 4L]
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list); box ([box (1L); box ("2")])] []
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [box (20L); box (1L); box ([box (2L); box ("3")]); box ([box (9L); box (4L)]); box ([box (9L); box (4L)]); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L)]); box (9L); box (9L); box ([box (7L); box (8L)])] [20L; 1L; 9L; 9L]
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (false); box (false); box (true)] []
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L; 61L]
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [box (true); box (false); box (true); box (true); box (true); box (false); box (true); box (false); box (true); box (false); box (true)] []
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [box (0L); box (false); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 4L; 61L]
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list)] []
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)])] [0L]
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L))])] []
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5")); (box ("3"), box ("VcusZwMFvpuf"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (15L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [box (false); (null: obj); box (5L); box ((-6L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (dict [(box ("5.6"), box (37.306238284726476)); (box ("35.50077440707028"), box (0.7145384384689315)); (box ("9.0"), box (77.33841772040307))]); (null: obj)] [5L; (-6L); 0L]
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [box (1L); box ([box (5L); box (6L)]); box ([]: obj list); box (dict ([]: (obj * obj) list)); box ("9")] [1L]
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [box ([box (1L); box ("2")]); box ([box (5L); box ("six")]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list)] []
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("5"); box (6L)]); box (7L); box ([box ("5"); box (6L)])] [61L; 7L]
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (6L)]); box ([box (7L); box (8L)]); box (9L); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("7"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (32L); box (4L)]); box ([box (3L); box (32L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (dict [(box ("5.6"), box (37.306238284726476)); (box ("35.50077440707028"), box (0.7145384384689315)); (box ("9.0"), box (77.33841772040307))]); (null: obj)] [5L; (-7L); 0L]
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [box (2L); box (3L); box ("four"); box (5.5); box (8.103551238465293); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (2L); box ("four")] [2L; 3L; 5L; 2L]
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [box (true); box (false); (null: obj); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("77")]); box (0L)] [5L; (-7L); 0L; 0L]
    printfn "ok 749 HEP_OK_TOKEN"
    check 750 [box ([box (2L); box ("3")]); box (7L); box ("cgvOtL"); box ([box ("5"); box (6L)]); box (7L)] [7L; 7L]
    printfn "ok 750 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 751 [box (dict ([]: (obj * obj) list)); box (1L); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("HGqT"), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [box (false); box (false); (null: obj); box (0.7145384384689315); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (6L); box ("7")]); box ([box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (64L); box (31L); box ((-57L)); box (6L); box (20L)]); box ([box (15L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [box (1L); box ([box (5.6); box ((-91.64995486742458)); box (36.87380586293398); box ((-39.73466216049497)); box ((-97.4543891854423)); box ((-34.863898336778206)); box (77.9888126831583); box (1.3)]); box (2L); box ("3"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box ([box ((-63.32672563437423)); box ("one")]); box ([]: obj list); box ([]: obj list)] [1L; 2L]
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [box (dict [(box ("9"), box ([box (3L)]))]); box (dict [(box ("one"), box (1L))]); box (dict [(box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("seven"), box ("7")); (box ("ieight"), box (3L))])] []
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [box ((-1L)); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (20L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [(-1L)]
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [box (false); (null: obj); box (5L); box ((-6L)); box (0L); box ("a"); box ("b"); box (dict [(box ("59.31892072989703"), box ("vbiLqOQgc")); (box ("0.7145384384689315"), box ("cDHYdLb")); (box ("18.49102083179814"), box ("VcusZwMFvpuf")); (box ("-63.32672563437423"), box ("9"))]); box (dict [(box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (dict [(box ("5.6"), box (37.306238284726476)); (box ("35.50077440707028"), box (0.7145384384689315)); (box ("9.0"), box (77.33841772040307))]); (null: obj)] [5L; (-6L); 0L]
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (true)] []
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (3L)] [1L; 2L; 3L; 6L; 3L]
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (1L)] [1L; 1L]
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] []
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [box (true); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (true)] []
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))])] []
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict ([]: (obj * obj) list)); box ("2")] [1L]
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [box (1L); box (dict [(box ("2"), box ("def")); (box ("32"), box ("e")); (box ("9"), box ("ZFWxOITt")); (box ("-77"), box ("KrbucqKYo")); (box ("3"), box ("4")); (box ("-7"), box ("cwhDbmHbxo")); (box ("88"), box ("3")); (box ("-39"), box ("b"))]); box ([box (2L); box (3L)]); box (dict [(box ("six"), box (1L))]); box (dict [(box ("six"), box (1L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [box (dict [(box ("three"), box ([box (3L)]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("ffoursix"), box (false))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("ffoursix"), box (false))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L); box (4L)]); box ([box (5L); box ("six")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] []
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [box (1L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (5.6)] [1L; 4L]
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [box (2L); box (3L); box ("four"); box (5.5); box (8.103551238465293); box (4L); box ("seven"); box ("8"); box (9.0); box ("four")] [2L; 3L; 4L]
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [box ((-1L)); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (20L))]); box ((-57L)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)])] [(-1L); (-57L)]
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box ((-77L)); box ((-77L))]); box ([box (4L); box ((-77L)); box ((-77L))])] [0L]
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list); box ([box (5L); box ("six")])] []
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")])] []
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (29L); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (false)] [2L; 4L; 29L]
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [box (1L); box ("five"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("-43"), box (81L)); (box ("20"), box (9L)); (box ("2"), box ((-45L))); (box ("-87"), box (true))]); box ("2")] [1L]
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [box (0L); box ("2"); box ("22"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box ((-77L)); box ((-77L))]); box ([box (4L); box ((-77L)); box ((-77L))])] [0L]
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [box ([box (1L); box (3L)]); box ("M2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L)])] []
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [box (15L); box (4L); box ([]: obj list); box ([box (7L); box ("8")]); box (dict ([]: (obj * obj) list)); box ("9")] [15L; 4L]
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ((-77L)); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (5.6); box (4L)] [1L; 2L; 4L; (-77L); 4L]
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (false)] [0L; 2L; 4L]
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("wsYK")] []
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)])] [1L]
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62"))]); box (dict [(box ("83.22791903415117"), box ((-63.32672563437423))); (box ("86.22528389061216"), box ([box ((-26.363205548902727))])); (box ("18.49102083179814"), box ([]: obj list)); (box ("-51.84107482467499"), box (false)); (box ("12.372679952362972"), box (49L))])] []
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box (6L)]); box (7L); box ([box ("5"); box (6L)])] [1L; 7L]
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (false); box (false); box (true); box (false)] []
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list)); box ("2")] [1L]
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box (6L); box ("5")]); box ([box ("5"); box (6L); box ("5")]); box (7L); box ([box ("5"); box (6L); box ("5")])] [1L; 7L]
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))])] []
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ((-84L)); box ((-31L)); box (49L); box (4L)]); box ([]: obj list); box ([box (1L); box ("2")])] []
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("KrbucqKYo2"); box (dict ([]: (obj * obj) list)); box ("2")] [1L]
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [box (1L); box ([box (5.6); box ((-91.64995486742458)); box (36.87380586293398); box ((-39.73466216049497)); box ((-97.4543891854423)); box ((-34.863898336778206)); box (77.9888126831583); box (1.3)]); box (2L); box ("3"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box ([box ((-63.32672563437423)); box ("one")]); box ([]: obj list)] [1L; 2L]
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (5L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (2L); box ("four")])); (box ("thrree"), box ([box (2L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("three"), box ([box (2L); box ("four")])); (box ("thrree"), box ([box (2L); box ("four")]))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 799 HEP_OK_TOKEN"
    check 800 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("three"), box ([box (3L); box (1L); box ("ffour")])); (box ("5"), box ([box (3L); box (1L); box ("ffour")]))]); box (dict [(box ("eighEWGKODIt"), box (62L)); (box ("UgeMtOIu"), box (84L)); (box ("H"), box (2L)); (box ("yuCTQ"), box ((-52L))); (box ("KXZN"), box (62L)); (box ("vbiLqOQgc"), box (6L)); (box ("SIPe"), box (73L)); (box ("a"), box (21L)); (box ("7"), box (17L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 800 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 801 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("77")); (box ("eight"), box ((-27L)))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box ((-27L)))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box ((-27L)))])] []
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box (9.0); box ("four"); box (5L); box (5.5); box (5L)] [2L; 3L; 5L; 5L; 5L]
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (7L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box ("66")); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (7L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (7L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (7L))])] []
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [box (1L); box ("2"); box (dict [(box ("abc"), box ((-27.569606066450092)))]); box (dict [(box ("six"), box (6L))]); box (2L); box ("2")] [1L; 2L]
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [box (1L); box (2L); box (3L); box (88L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("seven")] [1L; 2L; 3L; 88L; 6L]
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [box (false); box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true)] []
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L))); (box ("2"), box ((-31L)))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [box (2L); box (3L); box ("four"); box (9.88644526278784); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four")] [2L; 3L; 5L]
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [box (true); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (true); box (true)] []
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [box (5.6); box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (5L); box (3L)] [2L; 3L; 5L; 5L; 3L]
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("22"); box (dict [(box ("six"), box (6L))]); box (1L)] [1L; 29L; 1L]
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [box (1L); box ([box (2L); box (3L)]); box ("2"); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box ([box (2L); box (3L)]); box ([box (4L); box (5L)]); box (1L)] [1L; 1L]
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [box ("a"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("-43"), box (81L)); (box ("20"), box (9L)); (box ("2"), box ((-45L))); (box ("-87"), box (true))]); box ("2"); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [box (dict [(box ("one"), box (1L))]); box (dict [(box ("one"), box (1L))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62"))]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [box (0L); box ("2"); box ("22"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (2L); box (3L)]); box ([box (1L); box (2L); box (2L); box (3L)]); box ([box (4L); box ((-77L)); box ((-77L))]); box ([box (4L); box ((-77L)); box ((-77L))])] [0L]
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([box ((-84L)); box ((-84L)); box (49L); box (4L)]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box ((-84L)); box (49L); box (4L)]); box ([]: obj list)] []
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (6L)]); box (9L); box ([box (7L); box (8L)])] [1L; 9L]
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (false)); (box ("9.0"), box (false)); (box ("-8.01599287644595"), box (true)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] []
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (15L); box (81L); box (false)])] []
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [box ([box (1L); box (3L)]); box ("three"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L)])] []
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [box (true); box (false); (null: obj); box (0.7145384384689315); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [box ([box (false); box ("3"); box (9L); box (6L); box (true); box (true); box ((-15.842422215662566)); box (79L)]); box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([box ((-84L)); box ((-84L)); box (49L); box (4L)]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box ((-84L)); box (49L); box (4L)]); box ([]: obj list)] []
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [box ((-1L)); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (20L))]); box ((-57L)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("a"), box (20L))])] [(-1L); (-57L)]
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [box (20L); box (1L); box ([box (2L); box ("3")]); box ([box (9L); box (3L)]); box ([box (9L); box (3L)]); box ([box (9L); box (3L)]); box ([]: obj list); box ([]: obj list); box ([box (7L); box (8L); box (7L)]); box (9L); box (9L); box ([box (7L); box (8L); box (7L)])] [20L; 1L; 9L; 9L]
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [box (75.4577532294401)] []
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [box (1L); box ([box (2L); box ("3")]); box ([box (5L); box (6L)]); box (1L)] [1L; 1L]
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("b"); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (dict ([]: (obj * obj) list)); box ([]: obj list)] [0L; 2L; 4L]
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("three"), box (3L))])] [1L; 29L]
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box (1L); box ("2")])] []
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [box (2L); box ("eighEWGKODIt"); box (3L); box ("four"); box (5.5); box (5L); box (35.50077440707028); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (5L)] [2L; 3L; 5L; 5L]
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [box (0L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict [(box ("-58"), box ("three"))]); box (true); box (false); box (dict [(box ("-58"), box ("three"))])] [0L; 4L; 61L]
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict ([]: (obj * obj) list)); box ("2"); box (dict ([]: (obj * obj) list)); box ("2"); box ([box (4L); box (5L)])] [1L]
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("7"))]); box (dict [(box ("anNy"), box (false)); (box ("L"), box (true)); (box ("GNjA"), box (false)); (box ("six"), box (true)); (box ("one"), box (false)); (box ("bBHMqFdc"), box (true))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [box (1L); box ([box (2L); box (3L)]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("5"); box (6L); box ("5")]); box (7L); box ([box ("5"); box (6L); box ("5")])] [61L; 7L]
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [box (true); box (false); (null: obj); box (0.7145384384689315); box (5L); box (0.643208239507049); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (6L); box ("7")]); box ([box (6L); box ("7")]); box ((-7L))] [5L; (-7L); 0L; (-7L)]
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box (dict [(box ("cgvOtL"), box (94L)); (box ("NK"), box (38L)); (box (""), box (93L)); (box ("gRqSI"), box (4L))]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [box (0L); box ("2"); box ("22"); box (dict ([]: (obj * obj) list)); box ([box (4L); box ((-77L)); box ((-77L))]); box ([box (4L); box ((-77L)); box ((-77L))])] [0L]
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [box (2L); box (3L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box (2L)] [2L; 3L; 5L; 2L]
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box (6L)]); box (7L); box ([box ("5"); box (6L)]); box ([box ("3")])] [1L; 7L]
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [box (1L); box (dict [(box ("-97.4543891854423"), box (false)); (box ("-49.66051645096719"), box (true)); (box ("-63.32672563437423"), box (false)); (box ("13.184526524844827"), box (true)); (box ("90.21171391091707"), box (true)); (box ("-21.76423177612179"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("HGqT"), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L))]); box (dict [(box ("six"), box ((-6L)))]); box ([box (1L); box (2L); box (3L)]); box ([box (5L); box (4L); box (5L)]); box (dict [(box ("six"), box ((-6L)))]); box ([box (5L); box (4L); box (5L)]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [box (2L); box (3L); box ("four"); box (8.103551238465293); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (2L)] [2L; 3L; 2L]
    printfn "ok 849 HEP_OK_TOKEN"
    check 850 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (4.857451407639946); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 850 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 851 [box (dict [(box ("one"), box (1L))]); box (dict [(box ("one"), box (1L))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L))])] []
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [box (0L); box (false); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (true); box (""); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 4L; 61L]
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [box (1L); box (2L); box (3L); box (88L); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box ("seven")] [1L; 2L; 3L; 88L; 6L]
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [box (true); box (false); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (5.6); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict [(box ("cgvOtL"), box (94L)); (box ("NK"), box (38L)); (box (""), box (93L)); (box ("gRqSI"), box (4L))]); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 2L; 4L]
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box (1L)] [1L; 1L]
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [box (1L); box ([box (5.6); box ((-91.64995486742458)); box (36.87380586293398); box ((-39.73466216049497)); box ((-97.4543891854423)); box ((-34.863898336778206)); box (77.9888126831583); box (1.3)]); box (2L); box ("3"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box ([box ((-63.32672563437423)); box ("one"); box ((-63.32672563437423))]); box ([]: obj list); box (true)] [1L; 2L]
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [box ([box (2L); box ("3")]); box (7L); box ("cgvOtL"); box ([box ("5"); box (6L)]); box (7L); box ([box (2L); box ("3")])] [7L; 7L]
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L); box (4L)]); box ([box (5L); box ("six")])] []
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [box ("9ieight"); box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([box (7L); box ("8"); box (7L)]); box ([]: obj list); box ([box (7L); box ("8"); box (7L)]); box (dict ([]: (obj * obj) list)); box ("9")] [15L; 4L]
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [box (1L); box ("2"); box (5L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("three"), box (3L))])] [1L; 5L]
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [box (true); box (false); (null: obj); box (1.3); box (5L); box ((-7L)); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (5L)] [5L; (-7L); 0L; 5L]
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [box (true); box (false); (null: obj); box (0.7145384384689315); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (6L); box ("7")]); box ([]: obj list)] [5L; (-7L); 0L]
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [box (1L); box ([box (5.6); box ((-91.64995486742458)); box (36.87380586293398); box ((-39.73466216049497)); box ((-97.4543891854423)); box ((-34.863898336778206)); box (77.9888126831583); box (1.3)]); box (2L); box ("3"); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box ([box ((-63.32672563437423)); box ("one")]); box ([]: obj list); box ([]: obj list); box (true)] [1L; 2L]
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [box (2L); box (3L); box ("four"); box (8.103551238465293); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box ("four"); box (2L); box ("four")] [2L; 3L; 5L; 2L]
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("six"), box (5L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (5L))]); box (dict ([]: (obj * obj) list)); box ("2")] [1L]
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict ([]: (obj * obj) list)); box ("2"); box ("2")] []
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [box ((-58L)); box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (true); box (4L)] [(-58L); 0L; 2L; 4L; 4L]
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("5"); box ("piG"); box (6L)]); box (7L)] [61L; 7L]
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [box (true); box (false); (null: obj); box (1.3); box (4L); box ((-7L)); (null: obj); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (5L)] [4L; (-7L); 0L; 5L]
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [box (dict [(box ("61"), box ("b")); (box ("9"), box ("ei")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("ei")); (box ("4"), box ("Vf")); (box ("-58"), box ("5"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6")); (box ("9"), box ((-7L)))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))])] []
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [box (false); (null: obj); box (5L); box ((-6L)); box (0L); box ("a"); box ("b"); box (dict ([]: (obj * obj) list)); box ("bbdef"); box (dict [(box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (dict [(box ("5.6"), box (37.306238284726476)); (box ("35.50077440707028"), box (0.7145384384689315)); (box ("9.0"), box (77.33841772040307))]); (null: obj)] [5L; (-6L); 0L]
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box ((-27L)); box (5L); box ("six")]); box ([box ((-27L)); box (5L); box ("six")]); box ([]: obj list); box ([box ("88"); box ("seven"); box ("8")]); box ([box (15L); box (81L); box (false)])] []
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("7"))]); box (dict [(box ("anNy"), box (false)); (box ("L"), box (true)); (box ("GNjA"), box (false)); (box ("six"), box (true)); (box ("one"), box (false)); (box ("bBHMqFdc"), box (true))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))])] []
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [box (1L); box (2L); box (3L); box ("four"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (2L); box (5.5); box (2L)] [1L; 2L; 3L; 6L; 2L; 2L]
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [box (true); box (false); (null: obj); box (5L); box ((-7L)); box (0L); box ("a"); box ("b"); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")])] [5L; (-7L); 0L]
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [box (1L); box ([box (2L); box ("3")]); box ("ZFWxOITt"); box ([box ("5"); box (6L)]); box (7L)] [1L; 7L]
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box ("5")]); box ([box ("5"); box ("5")]); box (7L); box ([box ("5"); box ("5")])] [1L; 7L]
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [box (1L); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("three"), box (3L))])] [1L; 29L]
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [box (1L); box ("2"); box (dict [(box ("three"), box (3L))]); box ([box (4L); box (5L)])] [1L]
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [box (0L); box (false); box ("3"); box (4L); box ([box (79.39385924319336); box (49.594049472095335); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box ([box (79.39385924319336); box (49.594049472095335); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 4L; 61L]
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("-48.36360896397747"), box (37.306238284726476)); (box ("9.0"), box (0.7145384384689315)); (box ("43.68781663560574"), box (75.06494853429405)); (box ("-27.569606066450092"), box (37.306238284726476))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] []
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [box (0L); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict ([]: (obj * obj) list)); box (29L); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true))]); box (false)] [0L; 2L; 4L; 61L; 29L]
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [box (2L); box (3L); box ("four"); box (5.5); box (8.103551238465293); box (4L); box ("seven"); box (1L); box ("8"); box (9.0); box ("four")] [2L; 3L; 4L; 1L]
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [box (2L); box ("four"); box (5.5); box (5L); box ("seven"); box ("8"); box (9.0); box (9.0); box (2L)] [2L; 5L; 2L]
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L); box ("3")]); box ([box (5L); box ("six")]); box ([]: obj list)] []
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (false)); (box ("9.0"), box (false)); (box ("-8.01599287644595"), box (true)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("-49.66051645096719"), box ((-73L))); (box ("13.184526524844827"), box ((-31L))); (box ("-97.4543891854423"), box (15L)); (box ("78.9818831196215"), box (false)); (box ("-39.73466216049497"), box ((-35L))); (box ("75.06494853429405"), box ((-33L))); (box ("-13.880147275038041"), box (53L)); (box ("97.93873630636239"), box ((-36L)))]); box ([box (4L); box (5L)]); box (dict ([]: (obj * obj) list)); box ("2"); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [box (0L); box ("2"); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ([box (4L); box (5L)])] [0L]
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [box (1L); box (2L); box (2L); box ("four"); box (5.5); box (6L); box ("seven"); box (9.0)] [1L; 2L; 2L; 6L]
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [box (dict [(box ("one"), box (1L)); (box ("def"), box ((-36L)))]); box (dict [(box ("one"), box (1L)); (box ("def"), box ((-36L)))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("one"), box (1L)); (box ("def"), box ((-36L)))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L)); (box ("def"), box ((-36L)))])] []
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [box (1L); box ("2"); box (29L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("22"); box (dict [(box ("six"), box (39L))]); box (dict [(box ("six"), box (39L))])] [1L; 29L]
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [box ("9ieight"); box (15L); box ([box (2L); box (3L)]); box (4L); box ([box (5L); box (6L)]); box ([box (7L); box ("8"); box (7L)]); box ([]: obj list); box ([box (7L); box ("8"); box (7L)]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] [15L; 4L]
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (true); box (false); box (dict ([]: (obj * obj) list)); box ([]: obj list)] [0L; 2L; 4L]
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [box (dict [(box ("Euq"), box ((-51.268307787490144))); (box ("gn"), box (43.68781663560574)); (box ("gRqSI"), box ((-13.324245400181894))); (box ("XgKdCCzUpb"), box ((-90.43508845946826))); (box ("kZqixRtNtY"), box ((-81.52388939145081))); (box ("SLGdJC"), box (5.6)); (box ("EnBsDBhyo"), box ((-69.12207297923977))); (box ("R"), box ((-34.863898336778206))); (box ("daOoxXE"), box (18.49102083179814))]); box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [box (0L); box (false); box (4L); box ([box (79.39385924319336); box (49.594049472095335); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box ([box (79.39385924319336); box (49.594049472095335); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [0L; 4L; 61L]
    printfn "ok 899 HEP_OK_TOKEN"
    check 900 [box (2L); box ("3"); box (4L); box (5.6); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [2L; 4L]
    printfn "ok 900 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 901 [box (0L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L); box (4L)]); box (0L)] [0L; 0L]
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [box (true); box (true); box (true); box (false); box (true); box (true); box (false); box (true); box (false); box (true); box (true); box (true); box (false)] []
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [box (1L); box (dict [(box ("2"), box ("def")); (box ("32"), box ("e")); (box ("9"), box ("ZFWxOITt")); (box ("-77"), box ("KrbucqKYo")); (box ("3"), box ("4")); (box ("-7"), box ("cwhDbmHbxo")); (box ("88"), box ("3")); (box ("-39"), box ("b"))]); box ([box (2L)]); box (dict [(box ("six"), box (1L))]); box ([box (2L)]); box (dict [(box ("six"), box (1L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2")); (box ("2"), box (6L))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("six"), box ("6"))]); box (dict [(box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2")); (box ("2"), box (6L))])] []
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (93L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (93L); box (3L)])] [1L]
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [box ([box (1L); box ("2")]); box ([box (5L); box ("six")]); box ([box ((-77L)); box (73L); box (9L); box (29L)]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list); box ([]: obj list)] []
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box ([]: obj list); box ([]: obj list)] [1L; 2L; 4L]
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box (6L); box ("5")]); box ([box ("5"); box (6L); box ("5")]); box (7L); box ([box ("5"); box (6L); box ("5")]); box (7L)] [1L; 7L; 7L]
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (3L); box (4L); box (5L); box (4L); box (4L)]); box ([box (3L); box (4L); box (5L); box (4L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (3L); box (4L); box (5L); box (4L); box (4L)]); box ([box (3L); box (4L); box (5L); box (4L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))])] []
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box (38L); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box (5.6); box (4L)] [1L; 2L; 4L; 38L; 4L]
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [box (dict [(box ("one"), box (1L))]); box (dict [(box ("one"), box (1L))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))]); box (dict [(box ("one"), box (1L))]); box (dict [(box ("five"), box (6L)); (box ("six"), box (""))])] []
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("qbgoCBzBK"), box (99.70129825332367)); (box (""), box (96.49878140613427)); (box ("d"), box (1.050449309718769)); (box ("gtM"), box (9.435039861338495))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (81L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (81L))])] []
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (false); box ([]: obj list)] [2L; 4L]
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [box ([box ("3")]); box (1L); box ("cusZwMFvpu"); box ([box ("5"); box ("5")]); box (7L); box ([box ("5"); box ("5")]); box (7L)] [1L; 7L; 7L]
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))]); box (dict [(box ("seven"), box ("77")); (box ("eight"), box (8L))])] []
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (true)); (box ("9.0"), box (false)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (true)); (box ("9.0"), box (false)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (2L); box ("four")])); (box ("thrree"), box ([box (2L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("seven"), box ("ffour7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("three"), box ([box (2L); box ("four")])); (box ("thrree"), box ([box (2L); box ("four")]))]); box (dict [(box ("seven"), box ("ffour7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (2L); box ("four")])); (box ("thrree"), box ([box (2L); box ("four")]))])] []
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (93L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (93L); box (3L)]); box (dict [(box ("six"), box (6L))])] [1L]
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box (true); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)])] [0L; 2L; 4L]
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [box (dict [(box ("-97.4543891854423"), box (false)); (box ("-49.66051645096719"), box (true)); (box ("-63.32672563437423"), box (false)); (box ("13.184526524844827"), box (true)); (box ("90.21171391091707"), box (true)); (box ("-21.76423177612179"), box (true))]); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("HGqT"), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L))]); box (dict [(box ("six"), box ((-6L)))]); box ([box (1L); box (2L); box (3L)]); box ([box (5L); box (4L); box (5L); box (4L)]); box ([box (5L); box (4L); box (5L); box (4L)]); box ([box (5L); box (4L); box (5L); box (4L)]); box (dict ([]: (obj * obj) list))] []
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [box (1L); box ("2"); box (5L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box ((-57L)); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box ((-57L)); box (3L)]); box (dict [(box ("three"), box (3L))])] [1L; 5L]
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [box (0L); box ("four"); box ("22"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (2L); box (3L)]); box ([box (1L); box (2L); box (2L); box (3L)]); box ([box (4L); box ((-77L)); box ((-77L))]); box ([box (4L); box ((-77L)); box ((-77L))])] [0L]
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [box ([box ("3")]); box (1L); box ([box ("5"); box (6L)]); box (7L); box ([box ("5"); box (6L)]); box ([box ("3")])] [1L; 7L]
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [box (dict [(box ("EWGKODI"), box (true)); (box ("3"), box (false)); (box ("fd"), box (false)); (box ("cwhDbmHbxo"), box (false)); (box ("pZrsjm"), box (false)); (box ("bdef"), box (true))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))])] []
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [box (1L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box (0L); box (true)] [1L; 2L; 4L; 0L]
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [box (true); box (false); box (true); box (true); box (false); box (true); box (true); box (true); box (true); box (false); box (true)] []
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [box (6.235719294932776); box (0L); box (2L); box ("3"); box (4L); box (5.6); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))])] [0L; 2L; 4L]
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [box (0L); box (2L); box (5L); box ("3"); box (4L); box (7.9826049819970235); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (true); box (true); box (2L)] [0L; 2L; 5L; 4L; 2L]
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [box (1L); box ("2"); box (dict ([]: (obj * obj) list)); box (dict [(box ("six"), box (5L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (5L))]); box (dict ([]: (obj * obj) list)); box ("2"); box (1L)] [1L; 1L]
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [box ([box ("3"); box ("3")]); box ([box ("3"); box ("3")]); box (1L); box ([box (6L)]); box (7L); box ([box (6L)])] [1L; 7L]
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box ("66")); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7"))]); box (dict [(box ("seven"), box ("7"))]); box (dict [(box ("seven"), box ("7"))]); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (4L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L); box (2L)]); box ([box (4L); box (5L); box (4L)]); box (dict [(box ("six"), box (6L))]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L); box (2L)])] []
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [box (true); box (false); (null: obj); box (1.3); box (4L); box ((-7L)); (null: obj); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box ((-87L))); (box ("b"), box (2L))]); box (dict [(box ("a"), box ((-87L))); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (5L); box (5L)] [4L; (-7L); 0L; 5L; 5L]
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [box (1L); box (2L); box (3L); box ("four"); box ("foufr"); box (5.5); box (6L); box ("seven"); box ("8"); box (9.0); box (2L); box (5.5); box (2L)] [1L; 2L; 3L; 6L; 2L; 2L]
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("2")); (box ("9"), box ("ZFWxOITt")); (box ("seveen"), box ("gn"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("2")); (box ("9"), box ("ZFWxOITt")); (box ("seveen"), box ("gn"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("2")); (box ("9"), box ("ZFWxOITt")); (box ("seveen"), box ("gn"))])] []
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box ("66")); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))]); box (dict [(box ("five"), box ("66")); (box ("six"), box ("6"))])] []
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [box ((-57L)); box (2L); box ("3"); box (4L); box ([box (79.39385924319336); box (75.06494853429405); box (35.50077440707028); box (37.306238284726476); box (77.9888126831583); box ((-22.544858750883094)); box (43.68781663560574)]); box (61L); box (dict ([]: (obj * obj) list)); box (true); box (dict [(box ("9.0"), box ("")); (box ("77.9888126831583"), box ("zFA")); (box ("96.49878140613427"), box (15L)); (box ("1.3"), box ("b")); (box ("43.68781663560574"), box (4L)); (box ("37.306238284726476"), box (true)); (box ("5.6"), (null: obj))]); box (false)] [(-57L); 2L; 4L; 61L]
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [box ("2"); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (3L); box (5L); box (4L)]); box ([box (3L); box (5L); box (4L)]); box ([box (1L); box (2L); box (3L)]); box ([box (3L); box (5L); box (4L)]); box (0L)] [0L]
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62")); (box ("NNK"), box ("eight2"))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("62")); (box ("NNK"), box ("eight2"))]); box (dict [(box ("seven"), box ("7"))])] []
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("eighEWGKODIt"), box (7L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("six"), box ("6"))])] []
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("-15.842422215662566"), box (false)); (box ("9.435039861338495"), box (true)); (box ("6.733087772135377"), box (true)); (box ("-69.12207297923977"), box (false)); (box ("-84.39276411726209"), box (false)); (box ("-16.267889483115"), box (false)); (box ("-99.6018588630581"), box (true)); (box ("18.79725092012319"), box (true)); (box ("16.32275391068592"), box (true)); (box ("-10.758925193989825"), box (false))]); box (dict [(box ("five"), box (5L))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L))])] []
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("")); (box ("fi"), box ("6666"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("")); (box ("fi"), box ("6666"))]); box (dict [(box ("five"), box (5L)); (box ("six"), box ("")); (box ("fi"), box ("6666"))]); box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [box ([box ("NKsix"); box (5L); box ("six")]); box ([box (1L); box ("2")]); box ([box ("3"); box (4L); box (4L)]); box ([box ("NKsix"); box (5L); box ("six")])] []
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [box (dict [(box ("one"), box (1L)); (box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L)])); (box ("9"), box ([box (3L)]))]); box (dict [(box ("61"), box ("b")); (box ("9"), box ("eight")); (box ("4"), box ("Vf")); (box ("-58"), box ("5")); (box ("3"), box ("VcusZwMFvpuf"))]); box (dict [(box ("five"), box ((-35L))); (box ("sEWGKODIix"), box (4L))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L)); (box ("ieight"), box (3L))]); box (dict [(box ("five"), box ((-35L))); (box ("sEWGKODIix"), box (4L))]); box (dict [(box ("five"), box ((-35L))); (box ("sEWGKODIix"), box (4L))]); box (dict [(box ("five"), box ((-35L))); (box ("sEWGKODIix"), box (4L))])] []
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [box (dict [(box ("two"), box ("2"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("seven"), box ("7"))]); box (dict ([]: (obj * obj) list)); box (dict [(box ("five"), box (5L)); (box ("six"), box ("6"))]); box (dict [(box ("three"), box ([box (3L); box ("four")]))])] []
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [box ([box (1L); box ("2")]); box ([box ("3"); box (4L)]); box ([box (5L); box ("six")]); box ([]: obj list); box ([box ("seven"); box ("8")]); box ([box ((-84L)); box (49L); box (4L)]); box ([]: obj list); box ([box (1L); box ("2")]); box ([box ("seven"); box ("8")])] []
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [box (1L); box ([box (1L); box (2L); box (0L); box (3L)]); box (dict ([]: (obj * obj) list)); box (dict [(box (""), box (8L)); (box ("vbiLqOQgc"), box (3L)); (box ("cusZwMFvpu"), box (1L)); (box ("four"), box (29L)); (box ("M"), box (88L)); (box ("cwhDbmHbxo"), box ((-36L)))]); box ([box (1L); box (2L); box (0L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box (dict ([]: (obj * obj) list))] [1L]
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [box (1L); box ([box (2L); box (3L); box (3L)]); box ("2"); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box ([box (2L); box (3L); box (3L)]); box ([box (4L); box (5L)]); box (1L)] [1L; 1L]
    printfn "ok 949 HEP_OK_TOKEN"
    check 950 [box (61L); box ([box (1L); box ("3")]); box ("4"); box ([box ("NK"); box (6L)]); box (7L); box ([box ("NK"); box (6L)])] [61L; 7L]
    printfn "ok 950 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 951 [box (true); box (false); (null: obj); box (1.3); box ((-7L)); (null: obj); box (0L); box ("a"); box ("bdef"); box ([]: obj list); box ([]: obj list); box (dict ([]: (obj * obj) list)); box (dict [(box ("a"), box (1L)); (box ("b"), box (2L))]); box ([box (3L); box (4L)]); box ([box (5L); box (6L); box ("7")]); box (5L)] [(-7L); 0L; 5L]
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [box (1L); box ("2"); box (94L); box (dict [(box ("three"), box (3L))]); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box (dict [(box ("six"), box (6L))]); box ([box (1L); box (2L); box (3L)]); box (dict [(box ("three"), box (3L))])] [1L; 94L]
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("VvUwelV"), box (true)); (box ("Eb"), box (true)); (box ("five"), box (false)); (box ("R"), box (false)); (box ("Quo"), box (false)); (box ("SIPe"), box (true)); (box ("jCDAG"), box (false)); (box ("7"), box (false)); (box ("ffour7"), box (false))]); box (dict [(box ("five"), box (6L)); (box ("six"), box ("6"))]); box (dict [(box ("seven"), box ("7")); (box ("eight"), box (8L))])] []
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [box (1L); box ("2"); box ((-84L)); box (dict ([]: (obj * obj) list)); box ([box (1L); box (2L); box (3L)]); box ([box (4L); box (5L)]); box ("KrbucqKYo2"); box (dict ([]: (obj * obj) list)); box ("2")] [1L; (-84L)]
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list)); box (dict [(box ("three"), box ([box (3L); box ("four")]))]); box (dict [(box ("RXB"), box ("three"))]); box (dict [(box ("75.06494853429405"), box (true)); (box ("5.5"), box (false)); (box ("9.0"), box (false)); (box ("-8.01599287644595"), box (true)); (box ("47.41964484826693"), box (false)); (box ("77.33841772040307"), box (true)); (box ("41.03430562738179"), box (false))]); box (dict ([]: (obj * obj) list)); box (dict ([]: (obj * obj) list))] []
    printfn "ok 955 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    chunk0011 ()
    chunk0012 ()
    chunk0013 ()
    chunk0014 ()
    chunk0015 ()
    chunk0016 ()
    chunk0017 ()
    chunk0018 ()
    chunk0019 ()
    printfn "OK"
    0
