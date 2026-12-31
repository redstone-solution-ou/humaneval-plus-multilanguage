module Test

open System
open Solution

let sameResult (result: RealNumber option) (expected: RealNumber option) : bool =
    match result, expected with
    | Some (Float r), Some (Float e) ->
        e.Equals(r) || abs (r - e) <= 1e-06 + 1e-7 * abs e
    | _ -> result = expected

let check (c: int) (a: RealNumber) (b: RealNumber) (expected: RealNumber option) : unit =
    let result = compareOne a b
    if not (sameResult result expected) then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 (Integer (1I)) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (Integer (1I)) (Float (2.5)) ((Some (Float (2.5))))
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (Integer (2I)) (Integer (3I)) ((Some (Integer (3I))))
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (Integer (5I)) (Integer (6I)) ((Some (Integer (6I))))
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (Integer (1I)) (Text ("2,3")) ((Some (Text ("2,3"))))
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (Text ("5,1")) (Text ("6")) ((Some (Text ("6"))))
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (Text ("1")) (Text ("2")) ((Some (Text ("2"))))
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (Text ("1")) (Integer (1I)) (None)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (Integer (3I)) (Integer (3I)) (None)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (Integer ((-1I))) (Integer ((-1I))) (None)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (Integer (0I)) (Integer (0I)) (None)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (Float ((-2.5))) (Float (2.5)) ((Some (Float (2.5))))
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (Integer (10I)) (Text ("10.0")) (None)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (Text ("5,000")) (Integer (5000I)) ((Some (Integer (5000I))))
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (Text ("7.3")) (Float (7.3)) (None)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (Integer ((-3I))) (Text ("-3.0")) (None)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (Text ("-4,1")) (Text ("-4.0")) ((Some (Text ("-4.0"))))
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (Float ((-2.0))) (Integer (3I)) ((Some (Integer (3I))))
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (Integer (1I)) (Integer (0I)) ((Some (Integer (1I))))
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (Text ("77.3")) (Text ("7.3")) ((Some (Text ("77.3"))))
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (Integer (10I)) (Integer (0I)) ((Some (Integer (10I))))
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (Float ((-1.0425166390148266))) (Float ((-1.123543564552395))) ((Some (Float ((-1.0425166390148266)))))
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (Text ("5,000")) (Integer (4999I)) ((Some (Integer (4999I))))
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (Text ("773.3")) (Text ("7.3")) ((Some (Text ("773.3"))))
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (Integer (1I)) (Integer ((-1I))) ((Some (Integer (1I))))
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (Text ("7.3")) (Float ((-2.5))) ((Some (Text ("7.3"))))
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (Integer (5000I)) (Integer (0I)) ((Some (Integer (5000I))))
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (Integer (4999I)) (Integer (5000I)) ((Some (Integer (5000I))))
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (Integer (4999I)) (Integer ((-1I))) ((Some (Integer (4999I))))
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (Text ("7.3")) (Float ((-2.0))) ((Some (Text ("7.3"))))
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (Integer ((-1I))) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (Text ("7.30")) (Text ("-3.0")) ((Some (Text ("7.30"))))
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (Integer (10I)) (Text ("77.3")) ((Some (Text ("77.3"))))
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (Integer (5001I)) (Integer (0I)) ((Some (Integer (5001I))))
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (Integer (5000I)) (Integer (5001I)) ((Some (Integer (5001I))))
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (Integer (5000I)) (Integer (5000I)) (None)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (Integer (0I)) (Integer (5001I)) ((Some (Integer (5001I))))
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (Float ((-2.0))) (Float (2.5)) ((Some (Float (2.5))))
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (Integer (10I)) (Integer ((-1I))) ((Some (Integer (10I))))
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (Text ("5,0050")) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (Integer (11I)) (Integer (10I)) ((Some (Integer (11I))))
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (Text ("7.3")) (Text ("7.3")) (None)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (Integer ((-1I))) (Integer ((-3I))) ((Some (Integer ((-1I)))))
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (Integer (10I)) (Integer (10I)) (None)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (Integer (10I)) (Text ("1.0")) ((Some (Integer (10I))))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (Integer (0I)) (Integer (4999I)) ((Some (Integer (4999I))))
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (Text ("5,000")) (Text ("5,000")) (None)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (Integer (4999I)) (Integer (5001I)) ((Some (Integer (5001I))))
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (Text ("773.3")) (Integer (5000I)) ((Some (Integer (5000I))))
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (Integer (5000I)) (Integer (3I)) ((Some (Integer (5000I))))
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (Integer (2I)) (Integer (1I)) ((Some (Integer (2I))))
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (Text ("5,000")) (Text ("05,000")) (None)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (Integer (0I)) (Integer ((-1I))) ((Some (Integer (0I))))
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (Integer (3I)) (Integer (0I)) ((Some (Integer (3I))))
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (Integer (3I)) (Integer ((-1I))) ((Some (Integer (3I))))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (Integer ((-1I))) (Text ("77.3")) ((Some (Text ("77.3"))))
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (Integer (1I)) (Integer (5001I)) ((Some (Integer (5001I))))
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (Integer (5001I)) (Integer ((-3I))) ((Some (Integer (5001I))))
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (Float (1.496091849454374)) (Float (2.5)) ((Some (Float (2.5))))
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (Float ((-2.0))) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (Integer ((-1I))) (Integer ((-2I))) ((Some (Integer ((-1I)))))
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (Integer ((-3I))) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (Float ((-1.0425166390148266))) (Float ((-1.0425166390148266))) (None)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (Integer (9I)) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (Integer (5002I)) (Integer ((-3I))) ((Some (Integer (5002I))))
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (Integer (1I)) (Integer (1I)) (None)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (Float (1.496091849454374)) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (Integer (4999I)) (Integer (1I)) ((Some (Integer (4999I))))
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (Integer (1I)) (Integer (9I)) ((Some (Integer (9I))))
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (Integer ((-3I))) (Integer ((-3I))) (None)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (Integer (0I)) (Integer (1I)) ((Some (Integer (1I))))
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (Integer ((-3I))) (Integer ((-2I))) ((Some (Integer ((-2I)))))
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (Text ("11.0")) (Text ("1.0")) ((Some (Text ("11.0"))))
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (Text ("7.3")) (Text ("-4,1")) ((Some (Text ("7.3"))))
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (Integer (10I)) (Integer (5000I)) ((Some (Integer (5000I))))
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (Integer (5002I)) (Integer (5000I)) ((Some (Integer (5002I))))
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (Integer ((-3I))) (Integer (5000I)) ((Some (Integer (5000I))))
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (Float (7.3)) (Float (7.3)) (None)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (Text ("7.3")) (Float (1.496091849454374)) ((Some (Text ("7.3"))))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (Float ((-2.0))) (Integer (5002I)) ((Some (Integer (5002I))))
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (Integer (41I)) (Integer (40I)) ((Some (Integer (41I))))
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (Text ("-4.0")) (Text ("-4.0")) (None)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (Float (2.5)) (Integer (5002I)) ((Some (Integer (5002I))))
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (Integer (4999I)) (Integer (4999I)) (None)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (Integer (1I)) (Integer ((-2I))) ((Some (Integer (1I))))
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (Float ((-1.123543564552395))) (Float (2.5)) ((Some (Float (2.5))))
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (Integer (9I)) (Text ("77.3")) ((Some (Text ("77.3"))))
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (Integer (41I)) (Integer ((-2I))) ((Some (Integer (41I))))
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (Integer (5000I)) (Integer (2I)) ((Some (Integer (5000I))))
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (Integer (9I)) (Text ("10.0")) ((Some (Text ("10.0"))))
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (Float ((-1.123543564552395))) (Integer (3I)) ((Some (Integer (3I))))
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (Float ((-2.0))) (Float ((-2.0))) (None)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (Integer (5002I)) (Text ("77.3")) ((Some (Integer (5002I))))
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (Integer (10I)) (Integer (5002I)) ((Some (Integer (5002I))))
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (Integer (1I)) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (Integer (11I)) (Integer (0I)) ((Some (Integer (11I))))
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (Integer (5000I)) (Integer (4998I)) ((Some (Integer (5000I))))
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (Float (1.496091849454374)) (Float ((-1.0425166390148266))) ((Some (Float (1.496091849454374))))
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (Integer ((-2I))) (Integer (4999I)) ((Some (Integer (4999I))))
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (Text ("7.33")) (Text ("7.3")) ((Some (Text ("7.33"))))
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (Integer ((-2I))) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (Text ("-4,1")) (Text ("7.3")) ((Some (Text ("7.3"))))
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (Integer (10I)) (Text ("-4,1")) ((Some (Integer (10I))))
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (Integer (40I)) (Integer ((-2I))) ((Some (Integer (40I))))
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (Integer (11I)) (Integer (11I)) (None)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (Text ("05,000")) (Text ("1.0")) ((Some (Text ("05,000"))))
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (Text ("11.0")) (Text ("77.3")) ((Some (Text ("77.3"))))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (Integer ((-3I))) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (Float ((-9.876))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (Text ("-8,9")) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (Text ("1.23")) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (Text ("-6.7")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (Text ("3")) (Text ("3.0")) (None)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (Text ("-2")) (Text ("-2.0")) (None)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (Text ("0")) (Integer (0I)) (None)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (Integer (1I)) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (Text ("1.25")) (Text ("1,250")) (None)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (Text ("1,45")) (Text ("1.25")) ((Some (Text ("1,45"))))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (Text ("15,415")) (Text ("1,45")) ((Some (Text ("15,415"))))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (Text ("3")) (Text ("1.25")) ((Some (Text ("3"))))
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (Text ("6.7")) (Text ("1.25")) ((Some (Text ("6.7"))))
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (Text ("1,45")) (Text ("1.225")) ((Some (Text ("1,45"))))
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (Text ("1.25")) (Text ("1.25")) (None)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (Text ("1,45")) (Integer (0I)) ((Some (Text ("1,45"))))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (Text ("0")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (Text ("1.25")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (Text ("00")) (Integer (0I)) (None)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (Text ("15.25")) (Text ("1.25")) ((Some (Text ("15.25"))))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (Float ((-7.915238266264661))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (Text ("7")) (Text ("1.25")) ((Some (Text ("7"))))
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (Integer (1I)) (Integer ((-3I))) ((Some (Integer (1I))))
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (Text ("1")) (Text ("1.125")) ((Some (Text ("1.125"))))
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (Integer (1I)) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (Text ("3,415")) (Text ("41,45")) ((Some (Text ("41,45"))))
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (Float ((-8.74973784205587))) (Float ((-9.876))) ((Some (Float ((-8.74973784205587)))))
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (Text ("-9.123")) (Text ("-9.123")) (None)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (Text ("-9.12")) (Text ("-9.123")) ((Some (Text ("-9.12"))))
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (Text ("1.205")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (Text ("3")) (Text ("15.25")) ((Some (Text ("15.25"))))
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (Integer ((-3I))) (Float ((-7.915238266264661))) ((Some (Integer ((-3I)))))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (Text ("-2.0")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (Text ("00")) (Text ("00")) (None)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (Text ("3")) (Text ("1.205")) ((Some (Text ("3"))))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (Text ("1.225")) (Text ("1.225")) (None)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (Text ("-8,9")) (Text ("00")) ((Some (Text ("00"))))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (Text ("1.23")) (Text ("1.225")) ((Some (Text ("1.23"))))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (Text ("15.25")) (Text ("15.25")) (None)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (Text ("3")) (Text ("1.215")) ((Some (Text ("3"))))
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (Text ("6.7")) (Text ("-15,4159")) ((Some (Text ("6.7"))))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (Text ("1,250")) (Text ("1.2")) ((Some (Text ("1,250"))))
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (Text ("3.0")) (Text ("-2.0")) ((Some (Text ("3.0"))))
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (Text ("16.7")) (Text ("16.7")) (None)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (Text ("15,415")) (Text ("1")) ((Some (Text ("15,415"))))
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (Text ("41,45")) (Text ("41,45")) (None)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (Integer ((-2I))) (Integer ((-3I))) ((Some (Integer ((-2I)))))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (Float (2.767386384178415)) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (Text ("41,45")) (Text ("4,45")) ((Some (Text ("41,45"))))
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (Text ("145")) (Text ("145")) (None)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (Text ("-6.7")) (Text ("-2.0")) ((Some (Text ("-2.0"))))
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (Float ((-7.654))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (Text ("00")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (Float ((-8.74973784205587))) (Float ((-8.74973784205587))) (None)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (Text ("1.23")) (Text ("16.7")) ((Some (Text ("16.7"))))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (Text ("1,45")) (Text ("1,45")) (None)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (Text ("0")) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (Text ("1,45")) (Text ("1,4")) ((Some (Text ("1,45"))))
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (Text ("1,45")) (Text ("1,")) ((Some (Text ("1,45"))))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (Text ("33")) (Text ("1.25")) ((Some (Text ("33"))))
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (Text ("00")) (Integer ((-1I))) ((Some (Text ("00"))))
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (Float ((-12.967215344684003))) (Float ((-4.51094653769451))) ((Some (Float ((-4.51094653769451)))))
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (Text ("1.20")) (Text ("33.0")) ((Some (Text ("33.0"))))
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (Text ("1.23")) (Text ("-6.7")) ((Some (Text ("1.23"))))
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (Text ("1.23")) (Text ("1.125")) ((Some (Text ("1.23"))))
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (Text ("1.215")) (Text ("1.215")) (None)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (Text ("1")) (Text ("15,415")) ((Some (Text ("15,415"))))
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (Text ("1.25")) (Text ("6337")) ((Some (Text ("6337"))))
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (Text ("-.123")) (Text ("-.123")) (None)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (Text ("0")) (Integer ((-1I))) ((Some (Text ("0"))))
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (Text ("1.25")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (Text ("1.23")) (Text ("1.1")) ((Some (Text ("1.23"))))
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (Text ("0")) (Text ("0")) (None)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (Text ("33.0")) (Text ("1.215")) ((Some (Text ("33.0"))))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (Text ("1")) (Text ("1.225")) ((Some (Text ("1.225"))))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (Text ("1.0205")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (Text ("0")) (Integer ((-2I))) ((Some (Text ("0"))))
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (Text ("415")) (Text ("41,45")) ((Some (Text ("415"))))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (Float ((-12.774935986016603))) (Float ((-12.967215344684003))) ((Some (Float ((-12.774935986016603)))))
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (Text (".0")) (Text ("-2.0")) ((Some (Text (".0"))))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (Text ("1.1")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (Text ("1.23")) (Text ("1.23")) (None)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (Text ("000")) (Text ("1,")) ((Some (Text ("1,"))))
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (Text ("415")) (Text ("415")) (None)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (Text ("2151,250")) (Text ("1.2155")) ((Some (Text ("2151,250"))))
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (Integer ((-2I))) (Integer ((-1I))) ((Some (Integer ((-1I)))))
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (Float ((-7.915238266264661))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (Text ("3")) (Text ("3")) (None)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (Text ("-9.12")) (Text ("415")) ((Some (Text ("415"))))
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (Text ("1.20")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (Float ((-12.774935986016603))) (Float ((-12.774935986016603))) (None)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (Integer (34I)) (Integer ((-2I))) ((Some (Integer (34I))))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (Text ("-2.000")) (Text ("-2.0")) (None)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (Text ("41,45")) (Text ("6.7")) ((Some (Text ("41,45"))))
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (Text ("11.23")) (Text ("1.225")) ((Some (Text ("11.23"))))
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (Text ("-9.12")) (Text ("1.1")) ((Some (Text ("1.1"))))
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (Text ("1,250")) (Text ("1,250")) (None)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (Text ("1.2")) (Text ("-9.1")) ((Some (Text ("1.2"))))
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (Text ("1.1")) (Text ("33")) ((Some (Text ("33"))))
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (Text ("-6.7")) (Text ("1.23")) ((Some (Text ("1.23"))))
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (Text ("63371.25")) (Text ("-2")) ((Some (Text ("63371.25"))))
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (Text ("115.25")) (Text ("15.25")) ((Some (Text ("115.25"))))
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (Text ("1,45")) (Text ("0")) ((Some (Text ("1,45"))))
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (Text ("1,4")) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (Integer ((-3I))) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (Integer ((-2I))) (Integer ((-2I))) (None)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (Text ("333")) (Text ("1.1")) ((Some (Text ("333"))))
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (Integer ((-2I))) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (Text ("-2.000")) (Text ("-9.1")) ((Some (Text ("-2.000"))))
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (Text ("1.0205")) (Text ("1.1")) ((Some (Text ("1.1"))))
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (Text ("-8,9")) (Text ("-8,9")) (None)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (Text ("-2.0")) (Text ("16.7")) ((Some (Text ("16.7"))))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (Text ("1.03")) (Text ("-6.7")) ((Some (Text ("1.03"))))
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (Text ("3.0")) (Text ("-2.")) ((Some (Text ("3.0"))))
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (Text ("1.23")) (Text ("415")) ((Some (Text ("415"))))
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (Text ("33")) (Text ("1.205")) ((Some (Text ("33"))))
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (Text ("330003")) (Text ("1.25")) ((Some (Text ("330003"))))
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (Float ((-6.4514534689514935))) (Float ((-9.876))) ((Some (Float ((-6.4514534689514935)))))
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (Text ("63371.25")) (Text ("1.0205")) ((Some (Text ("63371.25"))))
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (Text ("1.1")) (Text ("1.2")) ((Some (Text ("1.2"))))
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (Text ("11")) (Text ("1.225")) ((Some (Text ("11"))))
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (Text ("00")) (Integer ((-3I))) ((Some (Text ("00"))))
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (Text ("000")) (Integer ((-2I))) ((Some (Text ("000"))))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (Integer (1I)) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (Text ("333")) (Text ("333")) (None)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (Text ("1.23")) (Text ("41,45")) ((Some (Text ("41,45"))))
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (Text ("-2.000")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (Text ("115.25")) (Text ("11.23")) ((Some (Text ("115.25"))))
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (Text ("-.123")) (Text ("4,45")) ((Some (Text ("4,45"))))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (Text ("-6.7")) (Text ("16.7")) ((Some (Text ("16.7"))))
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (Float ((-8.298650833465093))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (Text ("1.205")) (Integer ((-1I))) ((Some (Text ("1.205"))))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (Text ("-2.0")) (Text ("1.20000")) ((Some (Text ("1.20000"))))
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (Text ("00")) (Text ("0")) (None)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (Text ("41,45")) (Text ("000")) ((Some (Text ("41,45"))))
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (Integer ((-2I))) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (Text ("33")) (Text ("4,45")) ((Some (Text ("33"))))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (Text ("15")) (Text ("1.25")) ((Some (Text ("15"))))
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (Text ("1.323")) (Text ("1.23")) ((Some (Text ("1.323"))))
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (Float ((-7.014581866391794))) (Float ((-7.915238266264661))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (Text ("15,4115")) (Text ("6337")) ((Some (Text ("6337"))))
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (Integer (1I)) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (Text (".7")) (Text ("16.7")) ((Some (Text ("16.7"))))
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (Text ("7")) (Text ("7")) (None)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (Float ((-8.298650833465093))) (Float ((-12.967215344684003))) ((Some (Float ((-8.298650833465093)))))
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (Text ("333")) (Text ("33")) ((Some (Text ("333"))))
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (Text ("000")) (Text ("00")) (None)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (Float ((-7.654))) (Float ((-7.654))) (None)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (Integer (35I)) (Integer ((-2I))) ((Some (Integer (35I))))
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (Text ("15.25")) (Text ("21.25")) ((Some (Text ("21.25"))))
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (Text ("5")) (Text ("-2.0")) ((Some (Text ("5"))))
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (Integer ((-1I))) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (Text ("1.1")) (Text ("1.1")) (None)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (Text ("1.205")) (Text ("1.205")) (None)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (Text ("415")) (Text ("-9.12")) ((Some (Text ("415"))))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (Text ("-8,9")) (Text ("3113")) ((Some (Text ("3113"))))
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (Text ("-9.12")) (Text ("3")) ((Some (Text ("3"))))
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (Text ("6.7")) (Text ("3,415")) ((Some (Text ("6.7"))))
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (Text ("1.23")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (Text ("21.20")) (Text ("00")) ((Some (Text ("21.20"))))
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (Text ("3113")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (Float ((-15.232196952601557))) (Float ((-5.75363867961704))) ((Some (Float ((-5.75363867961704)))))
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (Text ("11")) (Text ("1.125")) ((Some (Text ("11"))))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (Text ("13.323")) (Text ("1.323")) ((Some (Text ("13.323"))))
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (Text ("11")) (Text ("1.20")) ((Some (Text ("11"))))
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (Integer (12I)) (Integer (11I)) ((Some (Integer (12I))))
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (Text ("-84,45")) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (Integer (84I)) (Integer ((-2I))) ((Some (Integer (84I))))
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (Integer ((-3I))) (Integer ((-1I))) ((Some (Integer ((-1I)))))
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (Text ("13.323")) (Text ("1.225")) ((Some (Text ("13.323"))))
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (Text ("1.23")) (Text ("15.25")) ((Some (Text ("15.25"))))
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (Text ("145")) (Text ("1.0205")) ((Some (Text ("145"))))
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (Integer (1I)) (Integer (35I)) ((Some (Integer (35I))))
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (Text ("-2.000")) (Text ("-9.123")) ((Some (Text ("-2.000"))))
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (Text ("3300")) (Text ("4,45")) ((Some (Text ("3300"))))
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (Text ("3,415")) (Text ("0")) ((Some (Text ("3,415"))))
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (Text ("3415")) (Text ("3,415")) ((Some (Text ("3415"))))
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (Text ("1.00000001")) (Text ("21.25")) ((Some (Text ("21.25"))))
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (Text ("33.0")) (Text ("33.0")) (None)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (Float (2.767386384178415)) (Float ((-7.654))) ((Some (Float (2.767386384178415))))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (Text ("000")) (Text ("-2.000")) ((Some (Text ("000"))))
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (Float ((-15.232196952601557))) (Float ((-15.232196952601557))) (None)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (Text ("5")) (Text ("-15,4159")) ((Some (Text ("5"))))
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (Float (2.767386384178415)) (Float ((-8.226976895748662))) ((Some (Float (2.767386384178415))))
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (Text ("1.00000001")) (Text ("41,45")) ((Some (Text ("41,45"))))
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (Text ("-6.75")) (Text ("-6.00075")) ((Some (Text ("-6.00075"))))
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (Float ((-8.900537956858544))) (Float ((-12.774935986016603))) ((Some (Float ((-8.900537956858544)))))
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (Text ("-9.12")) (Text ("1.11")) ((Some (Text ("1.11"))))
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (Text ("-6.00075")) (Text ("7")) ((Some (Text ("7"))))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (Text ("0")) (Integer (84I)) ((Some (Integer (84I))))
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (Text ("-6.7")) (Text ("15,4115")) ((Some (Text ("15,4115"))))
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (Text ("1.133000323")) (Text ("1.33000323")) ((Some (Text ("1.33000323"))))
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (Text ("-6.75")) (Text ("21.25")) ((Some (Text ("21.25"))))
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (Integer (12I)) (Integer (12I)) (None)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (Text ("1.1")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (Float ((-5.75363867961704))) (Float ((-12.774935986016603))) ((Some (Float ((-5.75363867961704)))))
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (Text ("6337")) (Text ("-84,45")) ((Some (Text ("6337"))))
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (Text ("11.1")) (Text ("1.1")) ((Some (Text ("11.1"))))
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (Float (3.712550934925414)) (Float (2.767386384178415)) ((Some (Float (3.712550934925414))))
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (Text ("-8,9")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (Text ("-9.12")) (Text ("-9.12")) (None)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (Text ("6.7")) (Text ("-15,41159")) ((Some (Text ("6.7"))))
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (Float ((-7.654))) (Float ((-4.5668177959472835))) ((Some (Float ((-4.5668177959472835)))))
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (Text ("-6.7")) (Text ("-6.7")) (None)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (Integer (1I)) (Integer (70I)) ((Some (Integer (70I))))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (Text ("125")) (Text ("21.25")) ((Some (Text ("125"))))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (Text ("15,41")) (Text ("1")) ((Some (Text ("15,41"))))
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (Text ("1.000000001")) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (Text ("-2.0")) (Text ("115.25")) ((Some (Text ("115.25"))))
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (Text ("-15,41159")) (Text ("11.23")) ((Some (Text ("11.23"))))
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (Float ((-9.13887722899935))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (Text ("-2.000")) (Text ("1.125")) ((Some (Text ("1.125"))))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (Text ("00")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (Text ("11.23")) (Text ("11.23")) (None)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (Integer ((-3I))) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (Text ("41,4")) (Text ("4,45")) ((Some (Text ("41,4"))))
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (Integer ((-2I))) (Integer (70I)) ((Some (Integer (70I))))
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (Integer (34I)) (Integer (34I)) (None)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (Integer ((-4I))) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (Text ("1.20")) (Text ("1.20")) (None)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (Text ("-9.12")) (Text ("44")) ((Some (Text ("44"))))
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (Text ("-6.7")) (Text ("41,45")) ((Some (Text ("41,45"))))
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (Text ("151,411115")) (Text ("15,4115")) ((Some (Text ("151,411115"))))
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (Text ("-6.7")) (Text ("3415")) ((Some (Text ("3415"))))
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (Text ("-.123")) (Text ("1.23")) ((Some (Text ("1.23"))))
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (Text ("1.20000")) (Text ("1.215")) ((Some (Text ("1.215"))))
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (Float ((-12.967215344684003))) (Float ((-12.967215344684003))) (None)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (Text ("-9.1")) (Text ("1.23")) ((Some (Text ("1.23"))))
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (Text ("1.23")) (Text ("1225")) ((Some (Text ("1225"))))
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (Text ("4,45")) (Text ("4,45")) (None)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (Text ("-.123")) (Text ("1415.23")) ((Some (Text ("1415.23"))))
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (Text ("15,41")) (Text ("11")) ((Some (Text ("15,41"))))
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (Text ("1.23")) (Text ("13.02125")) ((Some (Text ("13.02125"))))
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (Text ("1.02205")) (Text ("1.02205")) (None)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (Text ("77")) (Text ("7")) ((Some (Text ("77"))))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (Integer ((-4I))) (Integer ((-3I))) ((Some (Integer ((-3I)))))
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (Text ("6.7")) (Text ("11")) ((Some (Text ("11"))))
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (Text ("115.25")) (Text ("-2")) ((Some (Text ("115.25"))))
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (Float ((-8.648925493228285))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (Float ((-12.774935986016603))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (Text ("-2.0044")) (Text ("000")) ((Some (Text ("000"))))
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (Text ("415")) (Text ("1415.23")) ((Some (Text ("1415.23"))))
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (Text (".0")) (Text ("115.25")) ((Some (Text ("115.25"))))
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (Integer ((-2I))) (Integer (1I)) ((Some (Integer (1I))))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (Text (".7")) (Text ("3.0")) ((Some (Text ("3.0"))))
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (Text ("41,45")) (Text ("1.1")) ((Some (Text ("41,45"))))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (Text ("1,545")) (Text ("3415")) ((Some (Text ("3415"))))
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (Text ("00")) (Text ("1.03")) ((Some (Text ("1.03"))))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (Text ("-8,9")) (Float ((-9.761009327429885))) ((Some (Text ("-8,9"))))
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (Float (2.8215418518706716)) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (Text ("-2.0")) (Text ("1.11")) ((Some (Text ("1.11"))))
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (Float ((-7.014581866391794))) (Float ((-7.014581866391794))) (None)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (Float ((-7.947227268681752))) (Float ((-7.947227268681752))) (None)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 (Text ("1.225")) (Text ("15,4115")) ((Some (Text ("15,4115"))))
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (Float (2.8215418518706716)) (Float ((-7.014581866391794))) ((Some (Float (2.8215418518706716))))
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (Text ("-8,9")) (Text ("13.02125")) ((Some (Text ("13.02125"))))
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (Text ("41,4")) (Text ("33")) ((Some (Text ("41,4"))))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (Float ((-10.397627547678898))) (Float ((-11.107660229810385))) ((Some (Float ((-10.397627547678898)))))
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (Text ("-9.12")) (Text ("11.23")) ((Some (Text ("11.23"))))
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (Text ("-125.00075")) (Text ("7")) ((Some (Text ("7"))))
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (Text ("1.20000")) (Text ("1.00000001")) ((Some (Text ("1.20000"))))
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (Integer ((-1I))) (Integer (33I)) ((Some (Integer (33I))))
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (Text ("0011")) (Text ("0011")) (None)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (Integer (2I)) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (Text ("1225")) (Text ("13.02125")) ((Some (Text ("1225"))))
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (Text ("1.25")) (Text ("-2")) ((Some (Text ("1.25"))))
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (Float (2.767386384178415)) (Float (4.569736337135209)) ((Some (Float (4.569736337135209))))
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (Text ("-2")) (Text ("-2")) (None)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (Text ("1,45")) (Text ("145")) ((Some (Text ("145"))))
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (Text ("000")) (Integer ((-3I))) ((Some (Text ("000"))))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (Integer ((-1I))) (Integer (35I)) ((Some (Integer (35I))))
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (Text ("33")) (Text ("33")) (None)
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (Text ("155")) (Text ("15")) ((Some (Text ("155"))))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (Integer ((-1I))) (Integer (36I)) ((Some (Integer (36I))))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 (Text ("-8,9")) (Text ("000")) ((Some (Text ("000"))))
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (Text ("1,250")) (Text ("151,411115")) ((Some (Text ("151,411115"))))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (Text ("63371.25")) (Text ("6337")) ((Some (Text ("63371.25"))))
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (Float ((-12.774935986016603))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (Text ("1,545")) (Text ("3333300")) ((Some (Text ("3333300"))))
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (Float ((-8.648925493228285))) (Float ((-98.33564388101799))) ((Some (Float ((-8.648925493228285)))))
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (Text ("00")) (Text ("-9.123")) ((Some (Text ("00"))))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (Text ("0")) (Text ("-9.123")) ((Some (Text ("0"))))
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (Text ("415")) (Text ("-9.1")) ((Some (Text ("415"))))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (Text ("155")) (Text ("155")) (None)
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (Text ("1")) (Text ("-9.12")) ((Some (Text ("1"))))
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (Float ((-5.75363867961704))) (Float ((-7.654))) ((Some (Float ((-5.75363867961704)))))
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (Text ("1.000000001")) (Text ("1.000000001")) (None)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (Text ("00")) (Text ("3,415")) ((Some (Text ("3,415"))))
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (Float ((-9.761009327429885))) (Float ((-8.226976895748662))) ((Some (Float ((-8.226976895748662)))))
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (Text ("1.205")) (Text ("1.00000001")) ((Some (Text ("1.205"))))
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (Text ("115.25")) (Text ("15,415")) ((Some (Text ("115.25"))))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (Float ((-6.4514534689514935))) (Float ((-7.654))) ((Some (Float ((-6.4514534689514935)))))
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (Float ((-6.122895581745484))) (Float ((-6.122895581745484))) (None)
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (Integer ((-1I))) (Integer (38I)) ((Some (Integer (38I))))
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (Text ("15500")) (Text ("67.7")) ((Some (Text ("15500"))))
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (Float (4.569736337135209)) (Float (2.767386384178415)) ((Some (Float (4.569736337135209))))
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (Text ("11.23")) (Text (".7")) ((Some (Text ("11.23"))))
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (Text ("16.7")) (Text ("16.77")) ((Some (Text ("16.77"))))
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (Text ("33")) (Text ("77")) ((Some (Text ("77"))))
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (Text ("12257")) (Text ("13.02125")) ((Some (Text ("12257"))))
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (Text ("-6.00075")) (Text ("-6.00075")) (None)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (Text ("-15,4159")) (Text ("63371.25")) ((Some (Text ("63371.25"))))
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (Text ("1.125")) (Text ("11.125")) ((Some (Text ("11.125"))))
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (Text ("55")) (Text ("5")) ((Some (Text ("55"))))
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (Text ("03415")) (Text ("1,45")) ((Some (Text ("03415"))))
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (Text ("1,5")) (Text ("1.25")) ((Some (Text ("1,5"))))
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (Text ("1,45")) (Text ("00")) ((Some (Text ("1,45"))))
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (Float ((-69.38740384414959))) (Float ((-69.38740384414959))) (None)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (Integer (1I)) (Text ("11")) ((Some (Text ("11"))))
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (Text ("-8,9")) (Text (".0")) ((Some (Text (".0"))))
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (Float ((-8.648925493228285))) (Float ((-8.74973784205587))) ((Some (Float ((-8.648925493228285)))))
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (Text ("2151,250")) (Text ("-2")) ((Some (Text ("2151,250"))))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (Text ("1")) (Text ("12251")) ((Some (Text ("12251"))))
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (Text ("-91.12")) (Text ("-9.12")) ((Some (Text ("-9.12"))))
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (Text ("41.22515")) (Text ("-9.1")) ((Some (Text ("41.22515"))))
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (Text (".7")) (Text ("1.2155")) ((Some (Text ("1.2155"))))
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (Text ("33.0")) (Text ("-2.0")) ((Some (Text ("33.0"))))
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (Text ("1.233")) (Text ("1.23")) ((Some (Text ("1.233"))))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (Text ("-9.1")) (Text ("1.0000")) ((Some (Text ("1.0000"))))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (Text ("41,455")) (Text ("-9.1")) ((Some (Text ("41,455"))))
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (Text ("415")) (Text ("414,45")) ((Some (Text ("415"))))
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (Text ("1.125")) (Text ("-8,9")) ((Some (Text ("1.125"))))
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (Text ("4,45")) (Text ("1.1")) ((Some (Text ("4,45"))))
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (Text ("000")) (Integer (0I)) (None)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (Text ("63371.25")) (Text ("3415")) ((Some (Text ("63371.25"))))
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (Float ((-9.13887722899935))) (Float ((-4.5668177959472835))) ((Some (Float ((-4.5668177959472835)))))
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (Text ("333")) (Text ("3333")) ((Some (Text ("3333"))))
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (Text ("-15,41593")) (Text ("3333")) ((Some (Text ("3333"))))
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (Integer ((-3I))) (Integer (84I)) ((Some (Integer (84I))))
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 (Text ("1,45")) (Text ("41,45")) ((Some (Text ("41,45"))))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (Integer (36I)) (Integer (84I)) ((Some (Integer (84I))))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (Text ("41,4")) (Text ("1,")) ((Some (Text ("41,4"))))
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (Text ("-9.12")) (Text ("-15,4159")) ((Some (Text ("-9.12"))))
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (Text ("151.25")) (Text ("-2.0")) ((Some (Text ("151.25"))))
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (Text ("12257")) (Text ("-9.1")) ((Some (Text ("12257"))))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (Text ("1.3300023")) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (Text ("1.2155")) (Text ("155")) ((Some (Text ("155"))))
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (Integer ((-4I))) (Integer ((-2I))) ((Some (Integer ((-2I)))))
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (Float ((-7.915238266264661))) (Float ((-4.51094653769451))) ((Some (Float ((-4.51094653769451)))))
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (Text ("6337")) (Text ("1.215")) ((Some (Text ("6337"))))
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (Text ("12215")) (Text ("1225")) ((Some (Text ("12215"))))
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (Text ("5")) (Text ("16.77")) ((Some (Text ("16.77"))))
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (Text ("-2.0")) (Text ("1.02205")) ((Some (Text ("1.02205"))))
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (Integer (75I)) (Integer ((-68I))) ((Some (Integer (75I))))
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (Integer ((-68I))) (Integer ((-68I))) (None)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (Text ("151.235")) (Text ("155")) ((Some (Text ("155"))))
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (Float ((-7.945789698508423))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (Text ("0")) (Text ("1,5")) ((Some (Text ("1,5"))))
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (Text ("00")) (Integer (84I)) ((Some (Integer (84I))))
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (Text ("3333300")) (Text ("13415,545")) ((Some (Text ("3333300"))))
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (Text ("-9.12")) (Text ("444")) ((Some (Text ("444"))))
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (Text ("1.2205")) (Text ("1.00000001")) ((Some (Text ("1.2205"))))
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (Float ((-12.774935986016603))) (Float ((-7.915238266264661))) ((Some (Float ((-7.915238266264661)))))
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (Text ("15500")) (Text ("41,45")) ((Some (Text ("15500"))))
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (Text ("777")) (Text ("000")) ((Some (Text ("777"))))
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (Text ("00")) (Text ("3300")) ((Some (Text ("3300"))))
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (Text ("1")) (Text ("1")) (None)
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (Text ("03415")) (Text ("1.23")) ((Some (Text ("03415"))))
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (Float ((-7.654))) (Float ((-12.774935986016603))) ((Some (Float ((-7.654)))))
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (Text ("1.20")) (Text ("0011")) ((Some (Text ("0011"))))
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (Text ("-9.123")) (Text ("1.5")) ((Some (Text ("1.5"))))
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (Integer (11I)) (Integer (34I)) ((Some (Integer (34I))))
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 (Text ("111")) (Text ("1")) ((Some (Text ("111"))))
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (Float ((-15.232196952601557))) (Float ((-7.014581866391794))) ((Some (Float ((-7.014581866391794)))))
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (Float ((-69.90474800626136))) (Float ((-69.38740384414959))) ((Some (Float ((-69.38740384414959)))))
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (Text ("00")) (Text ("151.25")) ((Some (Text ("151.25"))))
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 (Text ("-9444.12")) (Text ("-9.12")) ((Some (Text ("-9.12"))))
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (Text ("15")) (Text ("15")) (None)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (Text ("11.23")) (Text ("11.123")) ((Some (Text ("11.23"))))
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (Float ((-15.232196952601557))) (Float ((-5.649489992448723))) ((Some (Float ((-5.649489992448723)))))
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (Integer (0I)) (Integer ((-4I))) ((Some (Integer (0I))))
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (Text ("1.0000000001")) (Text ("1.000000001")) ((Some (Text ("1.000000001"))))
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (Float ((-9.876))) (Float ((-9.876))) (None)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (Text ("-91.1215")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (Text ("0")) (Text ("-91.1215")) ((Some (Text ("0"))))
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (Text ("55")) (Text ("-2.0")) ((Some (Text ("55"))))
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (Text ("3113")) (Text ("151.235")) ((Some (Text ("3113"))))
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (Text ("-91.12")) (Text ("1.2333330025")) ((Some (Text ("1.2333330025"))))
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (Text ("0")) (Text ("-2")) ((Some (Text ("0"))))
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (Text ("-125.00075")) (Text ("77")) ((Some (Text ("77"))))
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (Text ("13415,5451")) (Text ("1")) ((Some (Text ("13415,5451"))))
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (Text ("00")) (Text ("01.03")) ((Some (Text ("01.03"))))
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (Integer (34I)) (Integer (35I)) ((Some (Integer (35I))))
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (Text ("3,4415")) (Text ("3,4415")) (None)
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (Float ((-8.298650833465093))) (Float ((-12.0138597047669))) ((Some (Float ((-8.298650833465093)))))
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (Integer (34I)) (Integer (0I)) ((Some (Integer (34I))))
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (Text ("115.25")) (Text ("115.25")) (None)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (Text ("-84,45")) (Text ("-2.0")) ((Some (Text ("-2.0"))))
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (Float ((-14.727099773983543))) (Float ((-9.876))) ((Some (Float ((-9.876)))))
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (Text ("1,45")) (Text ("-9.1")) ((Some (Text ("1,45"))))
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (Text ("63371.25")) (Text ("63371.25")) (None)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (Text ("-15,41159")) (Text ("-2.0")) ((Some (Text ("-2.0"))))
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (Text ("1,545")) (Text ("-84,45")) ((Some (Text ("1,545"))))
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (Float ((-8.298650833465093))) (Float ((-8.298650833465093))) (None)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (Text ("414,45")) (Text ("414,45")) (None)
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (Text ("11")) (Text ("21.125")) ((Some (Text ("21.125"))))
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (Text ("1.5")) (Text ("1.233")) ((Some (Text ("1.5"))))
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (Integer ((-1I))) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (Text ("1,250")) (Text ("1.2155")) ((Some (Text ("1,250"))))
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (Text ("111.23")) (Text ("11.23")) ((Some (Text ("111.23"))))
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (Text ("1")) (Text ("15,41")) ((Some (Text ("15,41"))))
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (Text ("1.25")) (Text ("1.33003")) ((Some (Text ("1.33003"))))
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (Text ("1.2205")) (Text ("1.000000001")) ((Some (Text ("1.2205"))))
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (Text ("-91.1215")) (Text ("-2.0")) ((Some (Text ("-2.0"))))
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (Text ("11.223")) (Text ("11.23")) ((Some (Text ("11.23"))))
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (Text ("3415")) (Text ("3415")) (None)
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (Text ("-15,4159")) (Text ("13415,5451")) ((Some (Text ("13415,5451"))))
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (Integer (11I)) (Integer (2I)) ((Some (Integer (11I))))
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 (Text ("-6.050075")) (Text ("-6.00075")) ((Some (Text ("-6.00075"))))
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (Text ("33")) (Text ("-9.123")) ((Some (Text ("33"))))
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 (Integer (1I)) (Integer ((-4I))) ((Some (Integer (1I))))
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (Float ((-5.75363867961704))) (Float ((-4.9122923154404425))) ((Some (Float ((-4.9122923154404425)))))
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 (Text ("-6.050075")) (Text ("-6.050075")) (None)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 (Integer (38I)) (Integer ((-50I))) ((Some (Integer (38I))))
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 (Text ("9.1")) (Text ("-9.1")) ((Some (Text ("9.1"))))
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 (Text ("6337")) (Text ("-.123")) ((Some (Text ("6337"))))
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 (Float ((-7.915238266264661))) (Float ((-8.22566929632332))) ((Some (Float ((-7.915238266264661)))))
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 (Text ("0")) (Text ("77")) ((Some (Text ("77"))))
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 (Text ("3333")) (Text ("33")) ((Some (Text ("3333"))))
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 (Float ((-9.084182019357039))) (Float ((-9.084182019357039))) (None)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (Text ("-2.0044")) (Text ("-2")) ((Some (Text ("-2"))))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 (Text ("13.02125")) (Text ("13.02125")) (None)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (Text ("1.23")) (Text ("63371.275")) ((Some (Text ("63371.275"))))
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (Text ("15500")) (Text ("1.5")) ((Some (Text ("15500"))))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (Text ("3415")) (Text ("1.2")) ((Some (Text ("3415"))))
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 (Float ((-5.649489992448723))) (Float ((-7.959931287366305))) ((Some (Float ((-5.649489992448723)))))
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 (Text ("1.2034155")) (Text ("1.205")) ((Some (Text ("1.205"))))
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 (Integer ((-68I))) (Integer (12I)) ((Some (Integer (12I))))
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 (Text ("1.22205")) (Text ("1.2205")) ((Some (Text ("1.22205"))))
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 (Text ("115")) (Text ("1.225")) ((Some (Text ("115"))))
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (Text ("55")) (Text ("-2.0044")) ((Some (Text ("55"))))
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 (Text ("1,54533")) (Text ("33")) ((Some (Text ("33"))))
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 (Text ("444")) (Text ("12251")) ((Some (Text ("12251"))))
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (Text ("0")) (Text ("1.5")) ((Some (Text ("1.5"))))
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 (Text ("1.02125")) (Text ("13.02125")) ((Some (Text ("13.02125"))))
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 (Text ("-6.7333")) (Text ("3333")) ((Some (Text ("3333"))))
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 (Text ("1.2155")) (Text ("-6.050075")) ((Some (Text ("1.2155"))))
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 (Text ("-6.75")) (Text ("33")) ((Some (Text ("33"))))
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 (Text ("-11159")) (Text ("-15,41159")) ((Some (Text ("-15,41159"))))
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 (Text ("1.2")) (Text ("1,45")) ((Some (Text ("1,45"))))
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (Text ("-2.0")) (Text ("-2.0")) (None)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (Text ("215150")) (Text ("2151,2550")) ((Some (Text ("215150"))))
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 (Text ("1.0205")) (Text ("1,4")) ((Some (Text ("1,4"))))
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 (Text ("1.125")) (Text ("11.23")) ((Some (Text ("11.23"))))
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (Text ("41,4")) (Text ("3,415")) ((Some (Text ("41,4"))))
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 (Text ("115.255")) (Text ("115.25")) ((Some (Text ("115.255"))))
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 (Float ((-4.51094653769451))) (Float ((-5.4389252401123995))) ((Some (Float ((-4.51094653769451)))))
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 (Text ("41533")) (Text ("1415.23")) ((Some (Text ("41533"))))
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 (Text ("1.020000")) (Text ("1.00000001")) ((Some (Text ("1.020000"))))
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 (Text ("414")) (Text ("41,4")) ((Some (Text ("414"))))
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (Float ((-7.654))) (Float ((-9.761009327429885))) ((Some (Float ((-7.654)))))
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 (Text ("15500")) (Text ("1515")) ((Some (Text ("15500"))))
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 (Text ("000")) (Text ("000")) (None)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 (Float (3.14)) (Float ((-6.122895581745484))) ((Some (Float (3.14))))
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 (Text ("3300")) (Text ("3300")) (None)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 (Text ("1.0205")) (Text ("11.1")) ((Some (Text ("11.1"))))
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 (Text ("1.02125")) (Text ("3,415")) ((Some (Text ("3,415"))))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 (Text ("01.03")) (Text ("0")) ((Some (Text ("01.03"))))
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 (Text ("1.5")) (Text ("3,44115")) ((Some (Text ("3,44115"))))
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 (Text ("1.2034155")) (Text ("1.2034155")) (None)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 (Text ("1225")) (Text ("1225")) (None)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 (Text ("11")) (Text ("115")) ((Some (Text ("115"))))
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 (Text ("1.2333330025")) (Text ("-91.12")) ((Some (Text ("1.2333330025"))))
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 (Text ("3113")) (Text ("-2")) ((Some (Text ("3113"))))
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 (Text ("-6.00075")) (Text ("77")) ((Some (Text ("77"))))
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 (Text ("1.1333000323")) (Text ("1.1333000323")) (None)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 (Float ((-9.876))) (Float ((-13.001526912961886))) ((Some (Float ((-9.876)))))
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 (Text ("15500")) (Text ("67.")) ((Some (Text ("15500"))))
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 (Text ("12215")) (Text ("11225")) ((Some (Text ("12215"))))
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (Text ("-2.")) (Text ("-2.000")) (None)
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 (Text ("3,4341515")) (Text ("3,4341515")) (None)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 (Text ("13.323")) (Text ("1.23")) ((Some (Text ("13.323"))))
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 (Text ("5")) (Text ("16.7")) ((Some (Text ("16.7"))))
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 (Float ((-8.74973784205587))) (Float ((-5.75363867961704))) ((Some (Float ((-5.75363867961704)))))
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 (Text ("-9444.12")) (Text ("1.2205")) ((Some (Text ("1.2205"))))
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 (Text ("15,41000")) (Text ("15,41000")) (None)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 (Text ("1,45")) (Integer ((-50I))) ((Some (Text ("1,45"))))
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 (Text ("1.2125")) (Text ("1.2")) ((Some (Text ("1.2125"))))
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 (Float (3.712550934925414)) (Float ((-6.06088794991491))) ((Some (Float (3.712550934925414))))
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 (Float ((-7.947227268681752))) (Float (2.767386384178415)) ((Some (Float (2.767386384178415))))
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (Float ((-98.33564388101799))) (Float ((-9.084182019357039))) ((Some (Float ((-9.084182019357039)))))
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 (Text ("701.037")) (Text ("77")) ((Some (Text ("701.037"))))
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 (Text ("1.23335")) (Text ("9.1")) ((Some (Text ("9.1"))))
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 (Integer (75I)) (Integer (1I)) ((Some (Integer (75I))))
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 (Text ("1.20")) (Text ("13.323")) ((Some (Text ("13.323"))))
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 (Text ("0")) (Text ("1.03")) ((Some (Text ("1.03"))))
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 (Text ("1.123")) (Text ("-6.7")) ((Some (Text ("1.123"))))
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 (Text ("1.22205")) (Text ("15,4115")) ((Some (Text ("15,4115"))))
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (Text ("-15,41159")) (Integer (0I)) ((Some (Integer (0I))))
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 (Text ("-15,41593113")) (Text ("155")) ((Some (Text ("155"))))
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 (Text ("13.323")) (Text ("-9.123")) ((Some (Text ("13.323"))))
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (Float ((-69.90474800626136))) (Float ((-5.75363867961704))) ((Some (Float ((-5.75363867961704)))))
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 (Text ("1.20")) (Text ("11")) ((Some (Text ("11"))))
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (Text ("-6.7")) (Text ("155")) ((Some (Text ("155"))))
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 (Text ("12.2155")) (Text ("1.2155")) ((Some (Text ("12.2155"))))
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 (Text ("1.02205")) (Text ("1225")) ((Some (Text ("1225"))))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 (Text ("3,4415")) (Text ("71.33003")) ((Some (Text ("71.33003"))))
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (Text ("44115")) (Text ("4415")) ((Some (Text ("44115"))))
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (Text ("441,45")) (Text ("441,45")) (None)
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (Text ("13415,5451")) (Text ("13415,5451")) (None)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 (Text ("1,")) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (Integer (1I)) (Text ("1.")) (None)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (Integer (100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000I)) (Integer (2I)) ((Some (Integer (100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000I))))
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (Float ((-1.0))) (Text ("-2,3")) ((Some (Float ((-1.0)))))
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 (Text ("5,1")) (Integer ((-6I))) ((Some (Text ("5,1"))))
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (Text ("1.1")) (Text ("1.0")) ((Some (Text ("1.1"))))
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 (Text ("1.")) (Integer (1I)) (None)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (Text ("0.0")) (Integer (0I)) (None)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 (Float ((-11.11171337843259))) (Float ((-9.876))) ((Some (Float ((-9.876)))))
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (Text ("-23")) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 (Text ("-2.0")) (Text ("-2")) (None)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (Float ((-7.654))) (Text ("-9.123")) ((Some (Float ((-7.654)))))
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (Integer (0I)) (Integer ((-3I))) ((Some (Integer (0I))))
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 (Float ((-11.11171337843259))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 (Float (3.14)) (Float (3.14)) (None)
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 (Text ("-3.023")) (Text ("-9.123")) ((Some (Text ("-3.023"))))
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 (Text ("-26.73")) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 (Float (3.14)) (Float (3.5098365670180556)) ((Some (Float (3.5098365670180556))))
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 (Integer ((-3I))) (Integer (0I)) ((Some (Integer (0I))))
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 (Text ("0")) (Integer ((-3I))) ((Some (Text ("0"))))
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 (Text ("1.2")) (Text ("1.25")) ((Some (Text ("1.25"))))
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 (Float (3.5098365670180556)) (Float (3.14)) ((Some (Float (3.5098365670180556))))
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 (Text ("1,250")) (Text ("-3.023")) ((Some (Text ("1,250"))))
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 (Integer (1I)) (Text ("1.2")) ((Some (Text ("1.2"))))
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 (Text ("1,45")) (Text ("1.23")) ((Some (Text ("1,45"))))
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 (Text ("-26.73")) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 (Text ("-6.7")) (Text ("-2")) ((Some (Text ("-2"))))
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 (Text ("-2")) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 (Text (".2")) (Text ("1.2")) ((Some (Text ("1.2"))))
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 (Float ((-11.11171337843259))) (Float ((-11.11171337843259))) (None)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 (Float (4.452161057484629)) (Float ((-9.876))) ((Some (Float (4.452161057484629))))
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (Float (4.452161057484629)) (Float (4.452161057484629)) (None)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 (Text ("3.0")) (Text ("3.0")) (None)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (Float ((-11.931240615627274))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 (Text ("-9.123")) (Text ("-2.03")) ((Some (Text ("-2.03"))))
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 (Text ("1,250")) (Text ("1.00000001")) ((Some (Text ("1,250"))))
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 (Text ("1,250")) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 (Float ((-9.876))) (Float ((-9.707613442054273))) ((Some (Float ((-9.707613442054273)))))
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 (Text ("-23")) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 (Text ("1,250")) (Text ("11.00000001")) ((Some (Text ("11.00000001"))))
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 (Float ((-5.403249230556667))) (Text (".2")) ((Some (Text (".2"))))
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 (Text ("-2.0")) (Text ("-9.123")) ((Some (Text ("-2.0"))))
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 (Text ("-3.023")) (Float ((-7.654))) ((Some (Text ("-3.023"))))
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 (Text ("-2")) (Text ("-9.123")) ((Some (Text ("-2"))))
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 (Text ("6.7")) (Text ("6.7")) (None)
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 (Float ((-9.514520957128042))) (Float ((-9.876))) ((Some (Float ((-9.514520957128042)))))
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 (Float ((-9.514520957128042))) (Float ((-9.514520957128042))) (None)
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 (Text ("23")) (Integer (0I)) ((Some (Text ("23"))))
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 (Float (1.9155795783061915)) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (Integer (11I)) (Integer ((-2I))) ((Some (Integer (11I))))
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (Float ((-9.876))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 (Float ((-9.876))) (Float ((-9.514520957128042))) ((Some (Float ((-9.514520957128042)))))
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 (Float ((-5.403249230556667))) (Float ((-7.654))) ((Some (Float ((-5.403249230556667)))))
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (Text ("-9.123")) (Text ("-2.0")) ((Some (Text ("-2.0"))))
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 (Text ("0")) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 (Float ((-9.514520957128042))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 (Text ("1.00000001")) (Text ("-6.7")) ((Some (Text ("1.00000001"))))
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 (Text ("-21.00000001")) (Text ("-2")) ((Some (Text ("-2"))))
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 (Float ((-6.410274451315487))) (Text ("0")) ((Some (Text ("0"))))
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 (Float ((-9.876))) (Float ((-12.944537034527363))) ((Some (Float ((-9.876)))))
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 (Float (2.1344375030805596)) (Float (2.1344375030805596)) (None)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 (Text ("1,250")) (Text ("-2.03")) ((Some (Text ("1,250"))))
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 (Float (2.506774567617957)) (Float (1.6388390454446027)) ((Some (Float (2.506774567617957))))
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 (Text ("-3.023")) (Text ("-3.023")) (None)
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 (Text ("23")) (Text ("1.000000001")) ((Some (Text ("23"))))
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 (Float (2.506774567617957)) (Float (1.0206072532818764)) ((Some (Float (2.506774567617957))))
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 (Text ("1.000000000")) (Text ("1.000000001")) ((Some (Text ("1.000000001"))))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 (Float ((-4.636255829707621))) (Float ((-8.997546011069746))) ((Some (Float ((-4.636255829707621)))))
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 (Float ((-6.410274451315487))) (Text ("3")) ((Some (Text ("3"))))
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 (Text ("1.23")) (Text ("-9.2")) ((Some (Text ("1.23"))))
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (Float ((-7.654))) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 (Text ("-2.73")) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 (Float ((-11.651945761505571))) (Float ((-9.876))) ((Some (Float ((-9.876)))))
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (Float ((-4.636255829707621))) (Float ((-4.636255829707621))) (None)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 (Integer ((-4I))) (Text ("0")) ((Some (Text ("0"))))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 (Text ("116.700000001")) (Text ("1.000000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 (Text ("1.000000001")) (Text ("-9.2")) ((Some (Text ("1.000000001"))))
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 (Text ("116.700000001")) (Text ("116.700000001")) (None)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 (Text ("1.000000000")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 (Text ("-8,9")) (Text ("6.77")) ((Some (Text ("6.77"))))
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 (Integer ((-2I))) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 (Float ((-6.104752540884294))) (Float ((-9.876))) ((Some (Float ((-6.104752540884294)))))
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 (Text ("-8,9")) (Float ((-7.934743523840704))) ((Some (Float ((-7.934743523840704)))))
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 (Float ((-9.514520957128042))) (Float ((-6.104752540884294))) ((Some (Float ((-6.104752540884294)))))
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 (Float ((-9.05245650953129))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 (Float ((-11.11171337843259))) (Float ((-11.931240615627274))) ((Some (Float ((-11.11171337843259)))))
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 (Float (2.091017020991142)) (Float (2.091017020991142)) (None)
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 (Float ((-5.403249230556667))) (Float ((-5.403249230556667))) (None)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 (Text ("116.700000001")) (Text ("-9.2")) ((Some (Text ("116.700000001"))))
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 (Float ((-9.686625445264218))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 (Float (3.1711504871820364)) (Float (3.14)) ((Some (Float (3.1711504871820364))))
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 (Text ("116.7000000001")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 (Integer (0I)) (Text ("-22")) ((Some (Integer (0I))))
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 (Float ((-11.651945761505571))) (Float ((-11.651945761505571))) (None)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 (Text ("1,250")) (Text ("11.0000000100")) ((Some (Text ("11.0000000100"))))
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 (Float ((-4.636255829707621))) (Float (3.1711504871820364)) ((Some (Float (3.1711504871820364))))
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 (Text ("-22")) (Text ("-22")) (None)
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 (Text ("11.0000000100")) (Text ("11.0000000100")) (None)
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 (Text ("-9")) (Text ("-9.123")) ((Some (Text ("-9"))))
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 (Float (3.14)) (Float (2.091017020991142)) ((Some (Float (3.14))))
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 (Text ("-2.73")) (Text ("-2.03")) ((Some (Text ("-2.03"))))
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 (Text ("-2.03")) (Text ("-2.03")) (None)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 (Float ((-5.980190696257784))) (Text ("3")) ((Some (Text ("3"))))
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 (Text ("-33.023")) (Text ("-3.023")) ((Some (Text ("-3.023"))))
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (Text ("6.7")) (Text ("-2.0")) ((Some (Text ("6.7"))))
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 (Float (3.865653910216933)) (Float (4.073918637875315)) ((Some (Float (4.073918637875315))))
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 (Text ("31.2")) (Text ("33")) ((Some (Text ("33"))))
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 (Text ("-2.023")) (Text ("-2.03")) ((Some (Text ("-2.023"))))
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 (Float ((-5.980190696257784))) (Float ((-9.514520957128042))) ((Some (Float ((-5.980190696257784)))))
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 (Float ((-8.374241519953129))) (Float ((-8.374241519953129))) (None)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 (Text ("23")) (Text ("-9.123")) ((Some (Text ("23"))))
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 (Integer ((-3I))) (Float (1.8062716857029506)) ((Some (Float (1.8062716857029506))))
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 (Float (3.1711504871820364)) (Float (3.1711504871820364)) (None)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 (Text ("-2")) (Text ("-22")) ((Some (Text ("-2"))))
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 (Float ((-6.104752540884294))) (Float (1.6388390454446027)) ((Some (Float (1.6388390454446027))))
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (Float ((-5.980190696257784))) (Float (2.079441987825791)) ((Some (Float (2.079441987825791))))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 (Float (3.5119518593157366)) (Float (2.506774567617957)) ((Some (Float (3.5119518593157366))))
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 (Float ((-6.410274451315487))) (Text ("-2.00")) ((Some (Text ("-2.00"))))
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 (Text ("116.7000000001")) (Text ("-6.7")) ((Some (Text ("116.7000000001"))))
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (Float ((-6.410274451315487))) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 (Text ("-8,9")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 (Integer (1I)) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 (Float (1.8180729788847423)) (Float (1.7876030675945356)) ((Some (Float (1.8180729788847423))))
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 (Float ((-8.906662049468062))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 (Float ((-5.980190696257784))) (Float ((-9.804910491929277))) ((Some (Float ((-5.980190696257784)))))
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 (Float ((-11.651945761505571))) (Float ((-12.944537034527363))) ((Some (Float ((-11.651945761505571)))))
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 (Text ("-89")) (Text ("-8,9")) ((Some (Text ("-8,9"))))
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 (Float (1.1541131551442234)) (Float (2.1344375030805596)) ((Some (Float (2.1344375030805596))))
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 (Float ((-9.707613442054273))) (Float ((-9.707613442054273))) (None)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 (Float ((-8.906662049468062))) (Float ((-11.11171337843259))) ((Some (Float ((-8.906662049468062)))))
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 (Text ("23")) (Text ("33")) ((Some (Text ("33"))))
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 (Float (4.063414424831626)) (Float (4.073918637875315)) ((Some (Float (4.073918637875315))))
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 (Text ("31.23")) (Text ("1.23")) ((Some (Text ("31.23"))))
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 (Float ((-11.617559750797245))) (Float ((-9.707613442054273))) ((Some (Float ((-9.707613442054273)))))
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 (Float ((-11.651945761505571))) (Float ((-9.05245650953129))) ((Some (Float ((-9.05245650953129)))))
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 (Float (1.8062716857029506)) (Float ((-9.514520957128042))) ((Some (Float (1.8062716857029506))))
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 (Text ("-9.123")) (Text ("-26.73")) ((Some (Text ("-9.123"))))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (Text ("-2.73")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 (Float (4.063414424831626)) (Float ((-9.755810211622222))) ((Some (Float (4.063414424831626))))
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 (Float ((-9.208288330318375))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 (Integer (0I)) (Integer (49I)) ((Some (Integer (49I))))
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 (Text ("1,5250")) (Text ("11.00000001")) ((Some (Text ("11.00000001"))))
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 (Float ((-11.651945761505571))) (Float (1.1541131551442234)) ((Some (Float (1.1541131551442234))))
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 (Float ((-7.7849907211524485))) (Float ((-8.997546011069746))) ((Some (Float ((-7.7849907211524485)))))
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 (Text ("1.00000001")) (Text ("11.00000001")) ((Some (Text ("11.00000001"))))
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 (Float ((-9.804910491929277))) (Float (2.8877032195044543)) ((Some (Float (2.8877032195044543))))
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 (Text ("-29.123")) (Text ("-21.00000001")) ((Some (Text ("-21.00000001"))))
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 (Float (1.8180729788847423)) (Float ((-9.514520957128042))) ((Some (Float (1.8180729788847423))))
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 (Text ("1.000000001")) (Text ("-29.123")) ((Some (Text ("1.000000001"))))
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (Float (3.898938614903911)) (Float (3.1711504871820364)) ((Some (Float (3.898938614903911))))
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 (Float ((-8.543777712835121))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (Text ("-2.00")) (Text ("3.0")) ((Some (Text ("3.0"))))
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 (Text ("-26.73")) (Text ("11.0000000100")) ((Some (Text ("11.0000000100"))))
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 (Text ("1.2")) (Text ("-2.00")) ((Some (Text ("1.2"))))
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (Float ((-4.636255829707621))) (Float ((-11.651945761505571))) ((Some (Float ((-4.636255829707621)))))
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (Text ("1,45")) (Text ("-21.00000001")) ((Some (Text ("1,45"))))
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 (Float ((-11.651945761505571))) (Float ((-18.187100371299287))) ((Some (Float ((-11.651945761505571)))))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 (Text ("3.0")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 (Text ("116.7000000001")) (Text ("-9.123")) ((Some (Text ("116.7000000001"))))
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 (Text ("1.000000001")) (Text ("11.0000000100")) ((Some (Text ("11.0000000100"))))
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 (Text ("-2.03")) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 (Integer (2I)) (Integer (2I)) (None)
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 (Float (1.9155795783061915)) (Float ((-11.651945761505571))) ((Some (Float (1.9155795783061915))))
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 (Float (4.452161057484629)) (Float (2.506774567617957)) ((Some (Float (4.452161057484629))))
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 (Float (1.8180729788847423)) (Float (1.8180729788847423)) (None)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 (Text ("3.")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 (Text ("-9.2")) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (Float (3.5119518593157366)) (Float (4.452161057484629)) ((Some (Float (4.452161057484629))))
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 (Text ("-9.2")) (Text ("-9.2")) (None)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 (Text ("116.700000001")) (Text ("1.0001")) ((Some (Text ("116.700000001"))))
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 (Text (".2")) (Text (".2")) (None)
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 (Float (2.6874712351441374)) (Float ((-9.514520957128042))) ((Some (Float (2.6874712351441374))))
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 (Text (".2")) (Text ("-9.123")) ((Some (Text (".2"))))
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (Integer (0I)) (Integer (2I)) ((Some (Integer (2I))))
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 (Float ((-4.636255829707621))) (Float (3.865653910216933)) ((Some (Float (3.865653910216933))))
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (Text (".2")) (Text ("-2.023")) ((Some (Text (".2"))))
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 (Text ("-9.1213")) (Text ("-9.1213")) (None)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 (Text ("31.2")) (Text ("-9.2")) ((Some (Text ("31.2"))))
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 (Float ((-11.651945761505571))) (Float (4.073918637875315)) ((Some (Float (4.073918637875315))))
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 (Text ("3.")) (Text ("33.")) ((Some (Text ("33."))))
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 (Text ("23")) (Float ((-11.11171337843259))) ((Some (Text ("23"))))
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 (Float ((-11.651945761505571))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 (Text ("-2.023")) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 (Float ((-9.686625445264218))) (Float ((-9.686625445264218))) (None)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 (Float (1.7459388376772054)) (Float (1.322437089578019)) ((Some (Float (1.7459388376772054))))
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 (Float ((-7.934743523840704))) (Float (2.226295551080672)) ((Some (Float (2.226295551080672))))
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 (Text ("-6.72")) (Text ("1.00000001")) ((Some (Text ("1.00000001"))))
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (Float (2.2929741837650237)) (Float (1.322437089578019)) ((Some (Float (2.2929741837650237))))
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (Float (4.063414424831626)) (Float (3.14)) ((Some (Float (4.063414424831626))))
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 (Float (4.031158731806144)) (Float ((-9.514520957128042))) ((Some (Float (4.031158731806144))))
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 (Integer ((-3I))) (Integer (12I)) ((Some (Integer (12I))))
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (Integer (0I)) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 (Text ("3.0")) (Text ("1.2")) ((Some (Text ("3.0"))))
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 (Text ("1123700000001")) (Text ("116.700000001")) ((Some (Text ("1123700000001"))))
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 (Integer ((-2I))) (Float (1.8062716857029506)) ((Some (Float (1.8062716857029506))))
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 (Float ((-9.707613442054273))) (Float ((-9.686625445264218))) ((Some (Float ((-9.686625445264218)))))
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (Float ((-4.636255829707621))) (Float ((-15.114554817875211))) ((Some (Float ((-4.636255829707621)))))
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 (Text ("-21.00000001")) (Text ("-21.00000001")) (None)
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 (Float (1.6388390454446027)) (Float (1.6388390454446027)) (None)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 (Text ("-99.2")) (Text ("-99.2")) (None)
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 (Float (1.8180729788847423)) (Float ((-6.410274451315487))) ((Some (Float (1.8180729788847423))))
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 (Float ((-11.651945761505571))) (Float (0.2002599393512665)) ((Some (Float (0.2002599393512665))))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (Text ("8,9")) (Text ("-8,9")) ((Some (Text ("8,9"))))
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 (Float ((-9.804910491929277))) (Float ((-9.686625445264218))) ((Some (Float ((-9.686625445264218)))))
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 (Float ((-7.187050569843611))) (Float (2.1344375030805596)) ((Some (Float (2.1344375030805596))))
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 (Text ("31.23")) (Text ("1.000000001")) ((Some (Text ("31.23"))))
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 (Integer ((-3I))) (Integer ((-4I))) ((Some (Integer ((-3I)))))
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 (Float (4.031158731806144)) (Float ((-9.804910491929277))) ((Some (Float (4.031158731806144))))
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 (Float (3.898938614903911)) (Float ((-5.403249230556667))) ((Some (Float (3.898938614903911))))
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 (Float (2.6874712351441374)) (Float (2.6874712351441374)) (None)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 (Integer (12I)) (Integer (2I)) ((Some (Integer (12I))))
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 (Text ("-9.2")) (Text ("11.0000000100")) ((Some (Text ("11.0000000100"))))
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 (Text ("1.000000001")) (Text ("1.0000001")) ((Some (Text ("1.0000001"))))
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 (Text ("-9.2")) (Text ("00100")) ((Some (Text ("00100"))))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 (Float (1.6412621306995587)) (Float (1.6388390454446027)) ((Some (Float (1.6412621306995587))))
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 (Float ((-18.187100371299287))) (Float ((-6.410274451315487))) ((Some (Float ((-6.410274451315487)))))
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 (Text ("-3.023")) (Text ("-2")) ((Some (Text ("-2"))))
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (Float (1.6388390454446027)) (Float ((-11.931240615627274))) ((Some (Float (1.6388390454446027))))
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 (Text ("1123700000001")) (Text ("3.0")) ((Some (Text ("1123700000001"))))
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 (Text ("1.0010000001")) (Text ("1.000000001")) ((Some (Text ("1.0010000001"))))
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 (Text ("111.0000")) (Text ("11.0000000100")) ((Some (Text ("111.0000"))))
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 (Text ("-22")) (Text ("-26.73")) ((Some (Text ("-22"))))
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 (Float (3.8141252898018707)) (Float (3.7057202433370326)) ((Some (Float (3.8141252898018707))))
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 (Text ("-9.123")) (Text ("-9.1323")) ((Some (Text ("-9.123"))))
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 (Float (3.865653910216933)) (Float (2.6874712351441374)) ((Some (Float (3.865653910216933))))
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 (Float ((-5.980190696257784))) (Float ((-6.631137567433889))) ((Some (Float ((-5.980190696257784)))))
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 (Text ("-2.0")) (Float ((-7.654))) ((Some (Text ("-2.0"))))
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 (Float (3.5119518593157366)) (Float ((-9.707613442054273))) ((Some (Float (3.5119518593157366))))
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 (Text ("-20.03")) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 (Float ((-4.076712034563361))) (Float ((-9.05245650953129))) ((Some (Float ((-4.076712034563361)))))
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 (Float (1.6388390454446027)) (Float (2.8877032195044543)) ((Some (Float (2.8877032195044543))))
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (Float ((-6.410274451315487))) (Text ("00")) ((Some (Text ("00"))))
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 (Integer (11I)) (Integer (1I)) ((Some (Integer (11I))))
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 (Text ("31.2")) (Text ("-9.123")) ((Some (Text ("31.2"))))
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 (Float (3.5605751592559205)) (Float ((-9.876))) ((Some (Float (3.5605751592559205))))
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 (Text ("00100")) (Text ("1.23")) ((Some (Text ("00100"))))
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (Float (4.063414424831626)) (Float ((-9.208288330318375))) ((Some (Float (4.063414424831626))))
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 (Float ((-5.403249230556667))) (Float ((-6.410274451315487))) ((Some (Float ((-5.403249230556667)))))
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 (Text ("1.25")) (Text ("-9.123")) ((Some (Text ("1.25"))))
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 (Float ((-7.934743523840704))) (Float ((-7.934743523840704))) (None)
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (Float ((-9.344465870872105))) (Float ((-8.468456444880985))) ((Some (Float ((-8.468456444880985)))))
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 (Text ("1.0010000001")) (Text ("11.000000010")) ((Some (Text ("11.000000010"))))
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 (Integer ((-3I))) (Text ("0")) ((Some (Text ("0"))))
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 (Text ("-9.123")) (Text ("1.000000000")) ((Some (Text ("1.000000000"))))
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 (Text ("116.700000001")) (Text ("-9.92")) ((Some (Text ("116.700000001"))))
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 (Text ("1.001")) (Text ("-6.7")) ((Some (Text ("1.001"))))
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (Text ("33.")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (Text ("-9.")) (Text ("-9.2")) ((Some (Text ("-9."))))
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 (Integer ((-4I))) (Integer ((-4I))) (None)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 (Text ("-9.11223")) (Text ("-9.11223")) (None)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 (Float (1.5604055856320835)) (Float (1.1541131551442234)) ((Some (Float (1.5604055856320835))))
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 (Float (4.073918637875315)) (Float (4.452161057484629)) ((Some (Float (4.452161057484629))))
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 (Float (3.7057202433370326)) (Float (3.7057202433370326)) (None)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 (Text ("-6.72")) (Text ("-9.123")) ((Some (Text ("-6.72"))))
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 (Float ((-3.105257478570193))) (Float ((-4.636255829707621))) ((Some (Float ((-3.105257478570193)))))
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 (Text ("-9")) (Text ("-93.123")) ((Some (Text ("-9"))))
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 (Float ((-8.468456444880985))) (Float (5.408759332706278)) ((Some (Float (5.408759332706278))))
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 (Text ("11.0000000010")) (Text ("11.0000000010")) (None)
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 (Text ("-20.03")) (Text ("116.7000000001")) ((Some (Text ("116.7000000001"))))
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 (Float ((-13.993306012707142))) (Float (3.5119518593157366)) ((Some (Float (3.5119518593157366))))
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 (Float ((-11.651945761505571))) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (Float ((-5.403249230556667))) (Float ((-9.755810211622222))) ((Some (Float ((-5.403249230556667)))))
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 (Float ((-20.35575943991219))) (Float ((-8.468456444880985))) ((Some (Float ((-8.468456444880985)))))
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (Float (2.1344375030805596)) (Float (4.452161057484629)) ((Some (Float (4.452161057484629))))
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 (Float ((-5.129467798985429))) (Float ((-7.654))) ((Some (Float ((-5.129467798985429)))))
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 (Text ("1.00000001")) (Text ("-9.123")) ((Some (Text ("1.00000001"))))
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 (Float ((-11.328754454519512))) (Text (".2")) ((Some (Text (".2"))))
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 (Float ((-8.906662049468062))) (Float ((-11.210098728611017))) ((Some (Float ((-8.906662049468062)))))
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 (Integer (12I)) (Integer (1I)) ((Some (Integer (12I))))
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 (Text ("-2201")) (Text ("-212.00000001")) ((Some (Text ("-212.00000001"))))
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (Float (3.898938614903911)) (Float (3.898938614903911)) (None)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 (Float ((-9.876))) (Float ((-6.104752540884294))) ((Some (Float ((-6.104752540884294)))))
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 (Float ((-9.755810211622222))) (Float (3.865653910216933)) ((Some (Float (3.865653910216933))))
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 (Float ((-6.104752540884294))) (Float (1.4502280067005207)) ((Some (Float (1.4502280067005207))))
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 (Text (".2")) (Text ("1232")) ((Some (Text ("1232"))))
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (Float (3.14)) (Float (1.9155795783061915)) ((Some (Float (3.14))))
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (Float (3.5605751592559205)) (Float ((-13.304004571051902))) ((Some (Float (3.5605751592559205))))
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 (Float ((-18.187100371299287))) (Float ((-8.468456444880985))) ((Some (Float ((-8.468456444880985)))))
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 (Text ("1.000000000")) (Text ("-9.1233")) ((Some (Text ("1.000000000"))))
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 (Text ("1,5250")) (Text ("1,5250")) (None)
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 (Integer ((-5I))) (Integer ((-4I))) ((Some (Integer ((-4I)))))
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 (Float ((-8.056337912443711))) (Float ((-8.997546011069746))) ((Some (Float ((-8.056337912443711)))))
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 (Text ("11.000000010")) (Text ("11.000000010")) (None)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 (Float (1.9155795783061915)) (Float (1.9155795783061915)) (None)
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 (Text ("33")) (Text ("116.7000000001")) ((Some (Text ("116.7000000001"))))
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 (Float ((-11.651945761505571))) (Float (0.6862384998319798)) ((Some (Float (0.6862384998319798))))
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 (Float (3.14)) (Float (1.3891044281947666)) ((Some (Float (3.14))))
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 (Text ("-26.73")) (Text (".2")) ((Some (Text (".2"))))
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 (Integer (10I)) (Integer (11I)) ((Some (Integer (11I))))
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 (Float ((-12.623799923993685))) (Float ((-11.651945761505571))) ((Some (Float ((-11.651945761505571)))))
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 (Integer (0I)) (Integer (48I)) ((Some (Integer (48I))))
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 (Float ((-11.651945761505571))) (Float ((-11.328754454519512))) ((Some (Float ((-11.328754454519512)))))
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 (Float (1.5604055856320835)) (Float (1.5604055856320835)) (None)
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 (Float ((-9.686625445264218))) (Float ((-9.707613442054273))) ((Some (Float ((-9.686625445264218)))))
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (Float ((-11.05875160279082))) (Float ((-11.651945761505571))) ((Some (Float ((-11.05875160279082)))))
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (Float (2.1873356443842775)) (Float (1.9155795783061915)) ((Some (Float (2.1873356443842775))))
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 (Float ((-6.484980695659161))) (Float ((-6.642959048484541))) ((Some (Float ((-6.484980695659161)))))
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 (Text ("1,20")) (Text ("-3.023")) ((Some (Text ("1,20"))))
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 (Float (3.5119518593157366)) (Float (1.4502280067005207)) ((Some (Float (3.5119518593157366))))
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 (Float ((-9.064301674215525))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 (Float ((-13.962701352806974))) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 (Float ((-9.804910491929277))) (Float (4.073918637875315)) ((Some (Float (4.073918637875315))))
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 (Float (2.581352134350697)) (Float (3.14)) ((Some (Float (3.14))))
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 (Float (0.8812652369326962)) (Float (1.1019679079350322)) ((Some (Float (1.1019679079350322))))
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 (Float ((-5.436029261483907))) (Float ((-9.876))) ((Some (Float ((-5.436029261483907)))))
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 (Text ("-30.023")) (Text ("-9.123")) ((Some (Text ("-9.123"))))
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 (Integer (11I)) (Integer ((-3I))) ((Some (Integer (11I))))
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 (Float ((-7.934743523840704))) (Float (1.1541131551442234)) ((Some (Float (1.1541131551442234))))
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 (Float ((-22.122410199397468))) (Float ((-8.468456444880985))) ((Some (Float ((-8.468456444880985)))))
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 (Text ("-9")) (Text ("3.0")) ((Some (Text ("3.0"))))
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 (Float (1.910960686555556)) (Float (3.865653910216933)) ((Some (Float (3.865653910216933))))
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 (Float (1.5604055856320835)) (Float ((-4.636255829707621))) ((Some (Float (1.5604055856320835))))
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 (Float ((-5.436029261483907))) (Float ((-5.436029261483907))) (None)
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 (Float ((-13.056145599512103))) (Float (3.5119518593157366)) ((Some (Float (3.5119518593157366))))
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 (Float (2.1344375030805596)) (Float ((-13.962701352806974))) ((Some (Float (2.1344375030805596))))
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 (Float ((-6.887985839769855))) (Float ((-8.906662049468062))) ((Some (Float ((-6.887985839769855)))))
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 (Text ("11.000000001")) (Text ("1,5250")) ((Some (Text ("11.000000001"))))
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 (Integer ((-3I))) (Integer (49I)) ((Some (Integer (49I))))
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 (Text ("1,20")) (Text ("1,20")) (None)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 (Float (1.6388390454446027)) (Float (2.0493903471747634)) ((Some (Float (2.0493903471747634))))
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 (Text (".2")) (Text ("-9.92")) ((Some (Text (".2"))))
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 (Float (1.7459388376772054)) (Float (1.7459388376772054)) (None)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 (Text ("1,250")) (Text ("-9.1213")) ((Some (Text ("1,250"))))
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 (Float ((-11.617559750797245))) (Float ((-9.514520957128042))) ((Some (Float ((-9.514520957128042)))))
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 (Float (1.5604055856320835)) (Float (3.865653910216933)) ((Some (Float (3.865653910216933))))
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 (Float (2.226295551080672)) (Float (1.4502280067005207)) ((Some (Float (2.226295551080672))))
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 (Text ("-9.1213")) (Text ("-91.1213")) ((Some (Text ("-9.1213"))))
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 (Float (2.091017020991142)) (Float (2.971135439138305)) ((Some (Float (2.971135439138305))))
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 (Float ((-15.114554817875211))) (Float ((-13.962701352806974))) ((Some (Float ((-13.962701352806974)))))
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 (Text ("116.700000001")) (Text ("1.0010000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 (Text ("-8,99")) (Text ("-8,9")) ((Some (Text ("-8,9"))))
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 (Text ("00100")) (Text ("00100")) (None)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 (Text ("-2.0300")) (Text ("1232")) ((Some (Text ("1232"))))
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 (Text ("1.3323")) (Text ("31.23")) ((Some (Text ("31.23"))))
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 (Text ("-29.123")) (Text ("116.700000001")) ((Some (Text ("116.700000001"))))
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 (Text ("-2.0300")) (Text ("-8,9")) ((Some (Text ("-2.0300"))))
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 (Float (2.226295551080672)) (Float (1.9861619902493355)) ((Some (Float (2.226295551080672))))
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 (Float (3.898938614903911)) (Float (4.044626695207136)) ((Some (Float (4.044626695207136))))
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 (Float ((-8.056337912443711))) (Float ((-4.636255829707621))) ((Some (Float ((-4.636255829707621)))))
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 (Text ("11237000000011,5250")) (Float (1.322437089578019)) ((Some (Text ("11237000000011,5250"))))
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 (Float ((-6.887985839769855))) (Float ((-8.976482342288637))) ((Some (Float ((-6.887985839769855)))))
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 (Float (2.581352134350697)) (Float ((-12.38768626074286))) ((Some (Float (2.581352134350697))))
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 (Float ((-13.962701352806974))) (Float ((-5.980190696257784))) ((Some (Float ((-5.980190696257784)))))
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 (Float (3.14)) (Float (2.7956678864919873)) ((Some (Float (3.14))))
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 (Integer (3I)) (Integer ((-4I))) ((Some (Integer (3I))))
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 (Float (3.14)) (Float (4.488747947339361)) ((Some (Float (4.488747947339361))))
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 (Float (1.3891044281947666)) (Float ((-6.104752540884294))) ((Some (Float (1.3891044281947666))))
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 (Integer ((-63I))) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 (Float (4.063414424831626)) (Float ((-11.617559750797245))) ((Some (Float (4.063414424831626))))
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 (Text ("116.7000000001")) (Text ("1,250")) ((Some (Text ("116.7000000001"))))
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 (Float (2.1964045622059976)) (Float (1.8830987968399917)) ((Some (Float (2.1964045622059976))))
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 (Integer ((-3I))) (Float (2.971135439138305)) ((Some (Float (2.971135439138305))))
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 (Text ("31.23")) (Text ("-2.023")) ((Some (Text ("31.23"))))
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 (Float (1.8062716857029506)) (Float ((-8.374241519953129))) ((Some (Float (1.8062716857029506))))
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 (Float (1.1541131551442234)) (Float (1.1541131551442234)) (None)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 (Float (1.4502280067005207)) (Float ((-15.114554817875211))) ((Some (Float (1.4502280067005207))))
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 (Float ((-5.403249230556667))) (Float ((-13.962701352806974))) ((Some (Float ((-5.403249230556667)))))
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 (Text ("150")) (Text ("51,250")) ((Some (Text ("150"))))
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 (Text ("1.0010000001")) (Text ("6.7")) ((Some (Text ("6.7"))))
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 (Float (2.226295551080672)) (Float (2.226295551080672)) (None)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 (Float (4.419932179709408)) (Float (1.322437089578019)) ((Some (Float (4.419932179709408))))
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 (Integer (0I)) (Integer (10I)) ((Some (Integer (10I))))
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 (Float ((-9.876))) (Float (5.408759332706278)) ((Some (Float (5.408759332706278))))
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 (Float (1.784943491672312)) (Float (2.0493903471747634)) ((Some (Float (2.0493903471747634))))
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 (Float ((-11.94746282248088))) (Float ((-11.651945761505571))) ((Some (Float ((-11.651945761505571)))))
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 (Float (1.322437089578019)) (Float (1.322437089578019)) (None)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 (Float (2.226295551080672)) (Float ((-7.934743523840704))) ((Some (Float (2.226295551080672))))
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 (Float ((-9.804910491929277))) (Float (2.757142833975825)) ((Some (Float (2.757142833975825))))
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 (Float (1.6412621306995587)) (Float (1.6412621306995587)) (None)
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 (Float (2.2669562582463536)) (Float (1.8062716857029506)) ((Some (Float (2.2669562582463536))))
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 (Float (1.2806826733888153)) (Float (2.6845541156529644)) ((Some (Float (2.6845541156529644))))
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 (Float ((-5.980190696257784))) (Float (2.6874712351441374)) ((Some (Float (2.6874712351441374))))
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 (Text ("-9.2")) (Text ("51,250")) ((Some (Text ("51,250"))))
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 (Float ((-9.707613442054273))) (Float (3.5605751592559205)) ((Some (Float (3.5605751592559205))))
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 (Float ((-9.514520957128042))) (Float (2.1964045622059976)) ((Some (Float (2.1964045622059976))))
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 (Float ((-14.862049118108715))) (Float ((-12.000815116055994))) ((Some (Float ((-12.000815116055994)))))
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 (Text ("1123700000001")) (Text ("1123700000001")) (None)
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 (Text ("3")) (Text ("33.0")) ((Some (Text ("33.0"))))
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 (Float (1.5700165584201082)) (Float (1.1541131551442234)) ((Some (Float (1.5700165584201082))))
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 (Float (1.1019679079350322)) (Float (1.1019679079350322)) (None)
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 (Float ((-12.944537034527363))) (Float ((-12.944537034527363))) (None)
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 (Text ("-2.0")) (Text ("3.0")) ((Some (Text ("3.0"))))
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 (Float ((-9.514520957128042))) (Float ((-9.208288330318375))) ((Some (Float ((-9.208288330318375)))))
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 (Text ("1,250")) (Text ("1,2550")) ((Some (Text ("1,2550"))))
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 (Float ((-22.122410199397468))) (Float ((-9.876))) ((Some (Float ((-9.876)))))
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 (Integer (2I)) (Integer (49I)) ((Some (Integer (49I))))
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 (Float ((-9.208288330318375))) (Float ((-8.997546011069746))) ((Some (Float ((-8.997546011069746)))))
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 (Text ("-21.00000001")) (Text ("33.")) ((Some (Text ("33."))))
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 (Float ((-9.514520957128042))) (Float ((-7.654))) ((Some (Float ((-7.654)))))
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 (Float ((-11.617559750797245))) (Float ((-11.617559750797245))) (None)
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 (Float ((-5.980190696257784))) (Float ((-15.114554817875211))) ((Some (Float ((-5.980190696257784)))))
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 (Float (1.6412621306995587)) (Float ((-7.654))) ((Some (Float (1.6412621306995587))))
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 (Float ((-6.104752540884294))) (Float (1.9455316441084491)) ((Some (Float (1.9455316441084491))))
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 (Float (1.9155795783061915)) (Float (3.1711504871820364)) ((Some (Float (3.1711504871820364))))
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 (Float (2.1140423577676475)) (Float (1.6388390454446027)) ((Some (Float (2.1140423577676475))))
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 (Text ("11.00000001")) (Text ("11.00000001")) (None)
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 (Float (1.8062716857029506)) (Float ((-8.997546011069746))) ((Some (Float (1.8062716857029506))))
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 (Float ((-7.654))) (Float ((-9.804910491929277))) ((Some (Float ((-7.654)))))
    printfn "ok 1005 HEP_OK_TOKEN"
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
    chunk0020 ()
    printfn "OK"
    0
