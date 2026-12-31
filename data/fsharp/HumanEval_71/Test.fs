module Test

open System
open Solution

let check (c: int) (sideA: float) (sideB: float) (sideC: float) (expected: float) : unit =
    let result = triangleArea sideA sideB sideC
    if not (abs (result - expected) <= 1e-06 + 1e-7 * abs expected) then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 (3.0) (4.0) (5.0) (6.0)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (1.0) (2.0) (10.0) ((-1.0))
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (4.0) (8.0) (5.0) (8.18)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (2.0) (2.0) (2.0) (1.73)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (1.0) (2.0) (3.0) ((-1.0))
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (10.0) (5.0) (7.0) (16.25)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (2.0) (6.0) (3.0) ((-1.0))
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (1.0) (1.0) (1.0) (0.43)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (2.0) (2.0) (10.0) ((-1.0))
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (8.0) (9.0) (15.0) (29.93)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (10.0) (12.0) (15.0) (59.81)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (7.0) (7.0) (10.0) (24.49)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (3.6) (4.8) (6.1) (8.63)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (8.0) (15.0) (17.0) (60.0)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (6.0) (8.0) (10.0) (24.0)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (5.0) (5.0) (8.0) (12.0)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (9.0) (12.0) (15.0) (54.0)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (7.0) (24.0) (25.0) (84.0)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (2.0) (3.0) (4.0) (2.9)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (24.0) (23.0) (25.0) (248.55)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (7.0) (7.0) (7.0) (21.22)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (3.0) (5.0) (4.0) (6.0)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (24.0) (24.0) (25.0) (256.1)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (9.0) (11.0) (15.0) (49.16)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (6.0) (8.0) (4.0) (11.62)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (3.0) (23.0) (25.0) (26.78)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (2.0) (5.0) (4.0) (3.8)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (8.0) (9.0) (17.0) ((-1.0))
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (3.0) (2.0) (3.0) (2.83)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (2.0) (9.0) (2.0) ((-1.0))
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (5.0) (8.0) (8.0) (19.0)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (8.0) (15.0) (2.0) ((-1.0))
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (10.0) (12.0) (3.0) (12.18)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (6.0) (17.0) (4.0) ((-1.0))
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (7.0) (7.0) (11.0) (23.82)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (10.0) (8.0) (7.0) (27.81)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (9.0) (17.0) (17.0) (73.77)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (3.0) (3.0) (4.0) (4.47)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (24.0) (7.0) (5.0) ((-1.0))
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (7.0) (23.0) (17.0) (35.5)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (6.0) (5.0) (10.0) (11.4)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (3.0) (22.0) (25.0) ((-1.0))
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (22.0) (25.0) (25.0) (246.95)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (23.0) (17.0) (17.0) (143.98)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (6.0) (23.0) (10.0) ((-1.0))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (22.0) (25.0) (22.0) (226.3)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (8.0) (14.0) (2.0) ((-1.0))
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (6.0) (24.0) (23.0) (68.95)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (4.8) (7.091641840978975) (6.1) (14.43)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (7.0) (11.0) (17.0) (24.44)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (12.0) (18.0) (8.0) (38.25)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (3.0) (4.0) (4.0) (5.56)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (12.0) (18.0) (3.0) ((-1.0))
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (2.0) (17.0) (10.0) ((-1.0))
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (24.0) (7.0) (6.0) ((-1.0))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (4.0) (10.0) (4.0) ((-1.0))
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (6.0) (8.0) (6.0) (17.89)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (15.0) (7.0) (17.0) (52.37)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (2.0) (3.0) (3.0) (2.83)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (10.0) (7.0) (7.0) (24.49)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (8.0) (15.0) (4.0) ((-1.0))
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (24.0) (25.0) (24.0) (256.1)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (2.0) (4.0) (7.0) ((-1.0))
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (25.0) (25.0) (25.0) (270.63)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (7.0) (11.0) (16.0) (31.94)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (6.0) (5.0) (6.0) (13.64)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (5.0) (9.0) (6.0) (14.14)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (2.0) (2.0) (3.0) (1.98)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (4.0) (3.0) (23.0) ((-1.0))
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (9.0) (8.0) (7.0) (26.83)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (16.0) (25.0) (22.0) (173.64)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (2.0) (1.0) (2.0) (0.97)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (3.0) (3.0) (3.0) (3.9)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (6.0) (23.0) (6.0) ((-1.0))
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (1.0) (17.0) (4.0) ((-1.0))
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (12.0) (13.0) (18.0) (77.95)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (18.0) (17.0) (17.0) (129.8)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (8.0) (9.0) (1.0) ((-1.0))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (8.0) (18.0) (1.0) ((-1.0))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (13.0) (9.0) (12.0) (52.15)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (7.0) (15.0) (15.0) (51.05)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (10.0) (8.0) (8.0) (31.22)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (9.0) (15.0) (15.0) (64.39)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (12.0) (8.0) (15.0) (47.81)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (10.0) (5.0) (5.0) ((-1.0))
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (11.0) (18.0) (8.0) (26.99)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (12.0) (18.0) (17.0) (98.29)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (7.0) (15.0) (8.0) ((-1.0))
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (4.8) (4.8) (4.8) (9.98)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (7.0) (17.0) (17.0) (58.23)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (9.0) (2.0) (3.0) ((-1.0))
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (1.0) (1.0) (1.0) (0.43)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (8.0) (17.0) (8.0) ((-1.0))
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (6.0) (17.0) (22.0) (31.95)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (9.0) (1.0) (7.0) ((-1.0))
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (9.0) (8.0) (10.0) (34.2)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (6.0) (5.0) (5.0) (12.0)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (4.0) (15.0) (2.0) ((-1.0))
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (25.0) (11.0) (15.0) (44.06)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (15.0) (1.0) (15.0) (7.5)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (5.0) (5.0) (10.0) ((-1.0))
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (16.0) (1.0) (15.0) ((-1.0))
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (6.0) (13.0) (6.0) ((-1.0))
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (5.0) (5.0) (5.0) (10.83)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (3.6) (4.8) (3.961122069986524) (6.99)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (3.961122069986524) (4.8) (4.8) (8.66)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (16.0) (14.0) (18.0) (107.33)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (1.0) (4.0) (11.0) ((-1.0))
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (15.0) (2.0) (15.0) (14.97)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (1.0) (1.0) (3.0) ((-1.0))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (3.0) (4.0) (7.0) ((-1.0))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (2.0) (2.0) (5.0) ((-1.0))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (1.5) (2.5) (3.5) (1.62)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (10000.0) (10000.0) (10000.0) (43301270.19)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (3.0) (3.0) (6.0) ((-1.0))
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (10.0) (10.0) (20.0) ((-1.0))
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (1.5) (2.4) (3.7) (1.11)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (2.0) (2.0) (4.0) ((-1.0))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (3.0) (4.0) (12.0) ((-1.0))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (1.5) (2.4) (2.4) (1.71)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (1.0) (20.0) (20.0) (10.0)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (1.5) (2.4) (1.5) (1.08)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (6.0) (10.0) (20.0) ((-1.0))
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (1.0) (1.0) (4.0) ((-1.0))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (1.5) (2.243582514020111) (1.5) (1.12)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (1.5) (3.7) (2.4) (1.11)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (2.243582514020111) (3.5) (2.243582514020111) (2.46)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (3.0) (4.0) (3.0) (4.47)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (1.5) (2.5) (2.4) (1.75)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (12.0) (10.0) (20.0) (45.6)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (1.3641985205078329) (1.5) (1.3641985205078329) (0.85)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (10.0) (6.0) (20.0) ((-1.0))
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (1.642992027072514) (2.4) (2.4) (1.85)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (3.0) (5.0) (6.0) (7.48)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (1.642992027072514) (2.5) (3.5) (1.88)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (12.0) (1.0) (3.0) ((-1.0))
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (1.0) (2.0) (6.0) ((-1.0))
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (1.5) (1.5) (1.5) (0.97)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (6.0) (10.0) (10.0) (28.62)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (12.0) (1.0) (1.0) ((-1.0))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (2.4) (1.4196153211881317) (2.4) (1.63)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (2.5) (4.195352879634535) (2.5) (2.85)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (10000.0) (11.0) (12.0) ((-1.0))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (5.0) (4.0) (6.0) (9.92)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (1.0) (10.0) (20.0) ((-1.0))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (4.0) (3.0) (10.0) ((-1.0))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (10.0) (6.0) (19.0) ((-1.0))
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (4.0) (20.0) (4.0) ((-1.0))
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (3.0) (5.0) (10000.0) ((-1.0))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (6.0) (10.0) (6.0) (16.58)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (1.5) (4.0558686746888934) (2.4) ((-1.0))
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (12.0) (10.0) (7.0) (34.98)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (5.0) (12.0) (5.0) ((-1.0))
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (4.0) (4.0) (20.0) ((-1.0))
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (1.5) (3.7) (1.6354243288923729) ((-1.0))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (4.0) (1.0) (4.0) (1.98)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (12.0) (3.0) (1.0) ((-1.0))
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (1.0) (5.0) (1.0) ((-1.0))
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (20.0) (19.0) (6.0) (57.0)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (1.5) (2.1563641569599024) (4.0558686746888934) ((-1.0))
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (2.0) (4.0) (2.0) ((-1.0))
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (3.0) (10000.0) (7.0) ((-1.0))
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (4.0) (12.0) (4.0) ((-1.0))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (7.0) (3.0) (6.0) (8.94)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (1.5) (1.642992027072514) (1.5) (1.03)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (2.1563641569599024) (1.4196153211881317) (2.4) (1.51)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (12.0) (10.0) (1.0) ((-1.0))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (11.0) (6.0) (19.0) ((-1.0))
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (9.0) (6.0) (20.0) ((-1.0))
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (12.0) (12.0) (3.0) (17.86)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (6.0) (4.0) (6.0) (11.31)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (1.642992027072514) (3.4498437377515523) (3.5) (2.77)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (6.0) (20.0) (20.0) (59.32)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (19.0) (12.0) (10.0) (52.39)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (5.0) (4.0) (4.0) (7.81)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (4.0) (10.0) (6.0) ((-1.0))
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (6.0) (10.0) (21.0) ((-1.0))
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (1.0) (21.0) (1.0) ((-1.0))
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (1.5) (1.6608803064021642) (3.7) ((-1.0))
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (1.5) (4.0558686746888934) (2.1678576332328428) ((-1.0))
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (5.0) (11.0) (12.0) (27.5)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (10000.0) (11.0) (20.0) ((-1.0))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (12.0) (3.0) (3.0) ((-1.0))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (2.262075142531277) (2.1678576332328428) (1.3641985205078329) (1.43)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (4.0) (7.0) (4.0) (6.78)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (3.0) (12.0) (6.0) ((-1.0))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (6.0) (3.0) (3.0) ((-1.0))
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (1.5) (3.7) (2.148304047537571) ((-1.0))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (4.0558686746888934) (2.4) (4.0558686746888934) (4.65)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (1.4196153211881317) (2.4) (2.4) (1.63)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (1.6354243288923729) (2.1563641569599024) (2.560595193053081) (1.75)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (1.5) (1.642992027072514) (2.1678576332328428) (1.23)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (10000.0) (10.0) (20.0) ((-1.0))
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (6.0) (11.0) (12.0) (32.84)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (1.0) (2.0) (4.0) ((-1.0))
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (2.33812767354038) (0.7033385138748636) (2.4) (0.82)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (1.5) (1.1510404896538393) (2.243582514020111) (0.78)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (12.0) (1.0) (2.0) ((-1.0))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (1.5) (2.5) (1.5) (1.04)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (0.8437220480478858) (4.157230829281458) (2.4) ((-1.0))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (11.0) (3.0) (11.0) (16.35)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (21.0) (19.0) (6.0) (55.93)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (1.5) (2.4430443203125956) (2.0977671953307357) (1.56)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (1.4196153211881317) (1.4196153211881317) (1.4196153211881317) (0.87)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (6.0) (4.0) (9.0) (9.56)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (20.0) (4.0) (8.0) ((-1.0))
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (21.0) (5.0) (10.0) ((-1.0))
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (13.0) (11.0) (12.0) (61.48)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (18.0) (6.0) (21.0) (50.06)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (5.0) (10000.0) (10000.0) (25000.0)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (2.0) (3.0) (11.0) ((-1.0))
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (2.0) (4.0) (4.0) (3.87)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (0.9326237111951746) (2.4) (2.4) (1.1)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (6.0) (13.0) (3.0) ((-1.0))
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (2.262075142531277) (2.1678576332328428) (0.6542952965279305) (0.71)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (5.0) (12.0) (12.0) (29.34)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (2.084281061132473) (2.5) (0.9326237111951746) (0.94)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (17.0) (6.0) (21.0) (41.95)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (2.0) (3.0) (18.0) ((-1.0))
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (2.0) (1.0) (4.0) ((-1.0))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (2.5) (3.4498437377515523) (3.7) (4.17)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (1.3641985205078329) (2.243582514020111) (1.5) (1.0)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (4.157230829281458) (4.0558686746888934) (2.4) (4.71)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (1.0) (5.0) (20.0) ((-1.0))
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (20.0) (20.0) (6.0) (59.32)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (2.4430443203125956) (2.4) (1.9698229422274585) (2.18)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (10.0) (20.0) (18.0) (89.8)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (3.0) (6.0) (6.0) (8.71)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (10.0) (13.0) (17.0) (64.81)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (12.0) (13.0) (6.0) (35.89)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (0.622155751870696) (2.084281061132473) (2.5) (0.53)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (10.0) (1.0) (9.0) ((-1.0))
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (10.0) (6.0) (10.0) (28.62)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (21.0) (10.0) (10.0) ((-1.0))
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (11.0) (3.0) (4.0) ((-1.0))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (9.0) (13.0) (19.0) (51.5)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (1.200314718419552) (1.1926090998134464) (2.7631966786277014) ((-1.0))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (10000.0) (20.0) (6.0) ((-1.0))
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (2.243582514020111) (1.5) (1.5) (1.12)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (3.0) (10000.0) (6.0) ((-1.0))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (10.0) (3.0) (2.0) ((-1.0))
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (2.5) (4.442719755691903) (3.7) (4.62)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (6.0) (11.0) (21.0) ((-1.0))
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (12.0) (3.0) (8.0) ((-1.0))
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (6.0) (13.0) (2.0) ((-1.0))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (2.5) (4.195352879634535) (2.243582514020111) (2.32)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (1.3641985205078329) (2.243582514020111) (1.267558555857357) (0.77)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (2.262075142531277) (2.1678576332328428) (2.262075142531277) (2.15)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (6.0) (10000.0) (6.0) ((-1.0))
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (18.0) (20.0) (21.0) (165.51)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (12.0) (4.0) (6.0) ((-1.0))
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (13.0) (20.0) (20.0) (122.94)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (11.0) (4.0) (4.0) ((-1.0))
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (12.0) (3.0) (17.0) ((-1.0))
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (9999.0) (10000.0) (7.0) (34639.28)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (3.9329677858307948) (2.128791392500959) (1.267558555857357) ((-1.0))
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (4.0558686746888934) (0.7033385138748636) (0.7033385138748636) ((-1.0))
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (2.4) (2.4) (2.4) (2.49)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (3.0) (7.0) (7.0) (10.26)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (21.0) (3.0) (10.0) ((-1.0))
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (12.0) (6.0) (6.0) ((-1.0))
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (19.0) (1.0) (4.0) ((-1.0))
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (10000.0) (10000.0) (10001.0) (43304156.7)
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (7.0) (6.0) (5.0) (14.7)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (1.8341166265297297) (1.5) (1.5) (1.09)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (4.0558686746888934) (1.8223871525574837) (4.0558686746888934) (3.6)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (2.3974882322548865) (2.4) (1.9698229422274585) (2.15)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (2.128791392500959) (1.6354243288923729) (2.1563641569599024) (1.62)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (1.3641985205078329) (2.243582514020111) (2.3432505278674434) (1.49)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (9999.0) (6.0) (9999.0) (29997.0)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (5.0) (20.0) (4.0) ((-1.0))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (12.0) (3.0) (2.0) ((-1.0))
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (19.0) (6.0) (19.0) (56.28)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (2.4) (2.1647966283290505) (2.038421077762675) (2.07)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (1.6608803064021642) (0.6542952965279305) (1.6608803064021642) (0.53)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (6.0) (4.0) (12.0) ((-1.0))
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (3.4498437377515523) (3.7) (3.7) (5.65)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (2.084281061132473) (2.1678576332328428) (0.6542952965279305) (0.68)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (8.0) (10000.0) (6.0) ((-1.0))
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (1.0) (4.0) (4.0) (1.98)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (4.0) (12.0) (12.0) (23.66)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (1.0) (3.0) (4.0) ((-1.0))
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (1.0) (5.0) (2.0) ((-1.0))
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (4.157230829281458) (2.4) (2.4) (2.49)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (9.0) (9.0) (9.0) (35.07)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (3.0) (6.0) (3.0) ((-1.0))
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (6.0) (19.0) (20.0) (57.0)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (1.0) (6.0) (2.0) ((-1.0))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (11.0) (9.0) (11.0) (45.17)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (4.0) (6.0) (2.0) ((-1.0))
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (9.0) (12.0) (9.0) (40.25)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (2.1647966283290505) (2.4) (2.4) (2.32)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (8.0) (9999.0) (10000.0) (39684.28)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (10.0) (5.0) (9.0) (22.45)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (1.3641985205078329) (0.8706143907765709) (2.243582514020111) ((-1.0))
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (2.0) (5.0) (2.0) ((-1.0))
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (2.0) (3.0) (17.0) ((-1.0))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (2.128791392500959) (2.243582514020111) (1.5) (1.54)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (6.0) (2.0) (7.0) (5.56)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (1.0) (6.0) (10.0) ((-1.0))
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (8.0) (9.0) (9.0) (32.25)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (1.8271158639570797) (2.262075142531277) (0.6542952965279305) (0.49)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (3.0) (2.0) (11.0) ((-1.0))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (7.0) (13.0) (2.0) ((-1.0))
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (10.0) (20.0) (3.0) ((-1.0))
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (3.4498437377515523) (2.8483563393502944) (2.33812767354038) (3.3)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (3.0) (19.0) (4.0) ((-1.0))
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (2.0) (10001.0) (2.0) ((-1.0))
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (1.5) (1.9329103191414176) (2.4430443203125956) (1.45)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (1.8271158639570797) (2.262075142531277) (0.686661599347447) (0.54)
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (1.3985411647382533) (4.0558686746888934) (2.1678576332328428) ((-1.0))
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (1.5) (2.5) (0.8706143907765709) ((-1.0))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (3.0) (8.0) (3.0) ((-1.0))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (8.0) (3.0) (2.0) ((-1.0))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (9.0) (5.0) (13.0) (16.07)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (21.0) (6.0) (10.0) ((-1.0))
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (2.1678576332328428) (2.1678576332328428) (2.1678576332328428) (2.03)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (0.9426819238709225) (2.33812767354038) (2.33812767354038) (1.08)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (4.0) (10001.0) (13.0) ((-1.0))
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (3.0) (6.0) (4.0) (5.33)
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (4.07628098856003) (4.0558686746888934) (4.07628098856003) (7.17)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (2.4) (2.2818215819260073) (2.494614380837856) (2.47)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (10000.0) (17.0) (17.0) ((-1.0))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (4.0) (18.0) (19.0) (35.62)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (12.0) (6.0) (4.0) ((-1.0))
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (17.0) (3.0) (17.0) (25.4)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (1.5) (1.9329103191414176) (1.9329103191414176) (1.34)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (1.642992027072514) (3.131397785578148) (3.1721622755476457) (2.5)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (10.0) (6.0) (12.0) (29.93)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (13.0) (21.0) (13.0) (80.48)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (21.0) (13.0) (13.0) (80.48)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (11.0) (9.0) (10.0) (42.43)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (18.0) (6.0) (10.0) ((-1.0))
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (21.0) (20.0) (10.0) (98.91)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (20.0) (10.0) (4.0) ((-1.0))
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (10001.0) (12.0) (10001.0) (60005.99)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (12.0) (6.0) (7.0) (14.95)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (1.200314718419552) (0.9463641485630762) (2.7631966786277014) ((-1.0))
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (5.0) (6.0) (6.0) (13.64)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (9999.0) (6.0) (6.0) ((-1.0))
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (11.0) (13.0) (9.0) (48.81)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (1.5) (2.038421077762675) (1.6354243288923729) (1.21)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (10000.0) (1.0) (21.0) ((-1.0))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (0.8437220480478858) (4.157230829281458) (1.6629322548740264) ((-1.0))
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (12.0) (3.0) (12.0) (17.86)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (2.2430034847370095) (1.200314718419552) (1.5) (0.84)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (20.0) (11.0) (12.0) (56.72)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (11.0) (13.0) (8.0) (43.82)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (3.0) (6.0) (7.0) (8.94)
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (1.7425763109349286) (2.036174656564886) (2.036174656564886) (1.6)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (1.0) (21.0) (21.0) (10.5)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (21.0) (4.0) (13.0) ((-1.0))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (3.0) (19.0) (19.0) (28.41)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (1.0) (3.0) (1.0) ((-1.0))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (1.6161161492974772) (2.4430443203125956) (1.6161161492974772) (1.29)
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (9.0) (4.0) (4.0) ((-1.0))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (8.0) (2.0) (2.0) ((-1.0))
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (2.5) (0.8706143907765709) (2.5) (1.07)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (17.0) (12.0) (12.0) (72.0)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (4.0) (3.0) (4.0) (5.56)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (4.0558686746888934) (0.7033385138748636) (2.262075142531277) ((-1.0))
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 (1.5) (2.4430443203125956) (1.82003153357376) (1.36)
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (2.1678576332328428) (1.2865323183268573) (2.1678576332328428) (1.33)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (2.4) (2.2692536905847067) (2.4) (2.4)
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (2.1647966283290505) (3.1362954706820205) (0.7547267194279496) ((-1.0))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (1.0) (5.0) (4.0) ((-1.0))
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (0.6542952965279305) (0.6542952965279305) (0.6542952965279305) (0.19)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (12.0) (11.0) (7.0) (37.95)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (10000.0) (5.0) (10000.0) (25000.0)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (2.1647966283290505) (3.1362954706820205) (3.1362954706820205) (3.19)
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (19.0) (13.0) (10.0) (60.79)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (2.5) (4.195352879634535) (4.195352879634535) (5.01)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (9.0) (11.0) (5.0) (22.19)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (4.0) (3.0) (8.0) ((-1.0))
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (3.131397785578148) (2.036174656564886) (2.036174656564886) (2.04)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (1.8942368652837256) (1.5) (3.7) ((-1.0))
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (5.0) (20.0) (20.0) (49.61)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (10001.0) (2.0) (12.0) ((-1.0))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (9999.0) (6.0) (3.0) ((-1.0))
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (2.374627814375018) (2.1678576332328428) (1.2865323183268573) (1.38)
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (1.642992027072514) (3.4498437377515523) (1.1926090998134464) ((-1.0))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (10001.0) (3.0) (4.0) ((-1.0))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 (19.0) (19.0) (19.0) (156.32)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (1.0) (3.0) (9999.0) ((-1.0))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (1.6161161492974772) (2.4) (1.6161161492974772) (1.3)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (10.0) (4.0) (10.0) (19.6)
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (9999.0) (10000.0) (9999.0) (43295496.59)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (3.0403331185139235) (2.5) (0.9326237111951746) (1.04)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (10.0) (10.0) (4.0) (19.6)
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (10001.0) (6.0) (10000.0) (29581.88)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (3.0) (9.0) (3.0) ((-1.0))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (1.0) (1.0) (12.0) ((-1.0))
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (1.200314718419552) (2.4) (1.4196153211881317) (0.63)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (10000.0) (1.0) (10000.0) (5000.0)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (8.0) (13.0) (3.0) ((-1.0))
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (1.0) (6.0) (11.0) ((-1.0))
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (1.5) (2.2818215819260073) (2.4430443203125956) (1.67)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (2.1678576332328428) (2.1678576332328428) (4.0558686746888934) (1.55)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (1.0) (20.0) (11.0) ((-1.0))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (3.3846415256380586) (2.7631966786277014) (0.7033385138748636) (0.5)
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (12.0) (3.0) (10000.0) ((-1.0))
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (9.0) (3.0) (3.0) ((-1.0))
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (2.1563641569599024) (1.7425763109349286) (1.8467976059297913) (1.55)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (10000.0) (10.0) (17.0) ((-1.0))
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (1.6951729635583077) (1.5) (1.3641985205078329) (0.98)
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (10000.0) (1.0) (11.0) ((-1.0))
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (1.9419930401569185) (1.5) (1.3641985205078329) (1.02)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (11.0) (10000.0) (11.0) ((-1.0))
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (20.0) (4.0) (20.0) (39.8)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (9999.0) (10.0) (9999.0) (49994.99)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (4.0) (4.0) (13.0) ((-1.0))
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (10000.0) (9999.0) (10000.0) (43298383.2)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (5.0) (7.0) (6.0) (14.7)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (1.4196153211881317) (0.9326237111951746) (3.2842576395462033) ((-1.0))
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (5.0) (20.0) (6.0) ((-1.0))
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (3.0) (5.0) (18.0) ((-1.0))
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (0.8437220480478858) (5.3599327367069565) (2.1678576332328428) ((-1.0))
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (2.3974882322548865) (2.4) (2.3974882322548865) (2.49)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (8.0) (3.0) (6.0) (7.64)
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (20.0) (2.0) (3.0) ((-1.0))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (1.3985411647382533) (2.1678576332328428) (2.1678576332328428) (1.43)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (1.3641985205078329) (2.2818215819260073) (2.4430443203125956) (1.53)
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (3.7) (4.9453223141324845) (1.6354243288923729) (2.25)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (2.547296836044605) (2.262075142531277) (1.5) (1.68)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (1.3641985205078329) (1.8942368652837256) (2.4430443203125956) (1.29)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (10.0) (5.0) (17.0) ((-1.0))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (4.0) (17.0) (13.0) ((-1.0))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (4.0558686746888934) (0.7186421266908659) (0.7033385138748636) ((-1.0))
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (2.1678576332328428) (1.6354243288923729) (4.0558686746888934) ((-1.0))
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (10000.0) (17.0) (10000.0) (84999.97)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (3.0403331185139235) (0.9426819238709225) (2.547296836044605) (1.11)
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (1.8617258937082115) (1.5) (1.5) (1.09)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (12.0) (7.0) (6.0) (14.95)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (4.0) (20.0) (20.0) (39.8)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (1.0) (21.0) (11.0) ((-1.0))
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (5.0) (10000.0) (5.0) ((-1.0))
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (4.0) (6.0) (4.0) (7.94)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 (18.0) (2.0) (3.0) ((-1.0))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (1.0) (2.0) (1.0) ((-1.0))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (2.1678576332328428) (1.2865323183268573) (2.4292543231973256) (1.39)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (2.4) (2.1647966283290505) (1.9329103191414176) (1.98)
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (2.4) (4.195352879634535) (4.07628098856003) (4.74)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (2.0) (10000.0) (6.0) ((-1.0))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (4.0) (3.0) (5.0) (6.0)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (5.0) (2.0) (12.0) ((-1.0))
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (2.4292543231973256) (0.6587933722848219) (2.1678576332328428) (0.69)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (1.5) (4.8599085277703695) (4.8599085277703695) (3.6)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (3.0) (6.0) (1.0) ((-1.0))
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (10001.0) (2.0) (10001.0) (10001.0)
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (1.0) (5.0) (19.0) ((-1.0))
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (6.0) (1.0) (2.0) ((-1.0))
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (2.33812767354038) (0.8437220480478858) (1.267558555857357) ((-1.0))
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (2.084281061132473) (0.6542952965279305) (0.6542952965279305) ((-1.0))
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (7.0) (7.0) (12.0) (21.63)
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (2.243154383102723) (2.5) (2.243154383102723) (2.33)
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (2.0) (2.0) (12.0) ((-1.0))
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (4.8599085277703695) (2.5) (2.4) (0.76)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (2.262075142531277) (2.1678576332328428) (2.1678576332328428) (2.09)
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (10.0) (6.0) (2.0) ((-1.0))
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (10000.0) (2.0) (12.0) ((-1.0))
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (2.5736600105589718) (3.4498437377515523) (3.4498437377515523) (4.12)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (4.195352879634535) (4.761807742424063) (4.195352879634535) (8.22)
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (7.0) (7.0) (6.0) (18.97)
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (5.121265754105029) (1.5) (1.5) ((-1.0))
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (21.0) (3.0) (9.0) ((-1.0))
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (3.9329677858307948) (2.128791392500959) (2.128791392500959) (1.6)
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (3.678124396317478) (4.9453223141324845) (1.6354243288923729) (2.19)
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (4.9453223141324845) (1.6354243288923729) (3.678124396317478) (2.19)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (16.0) (17.0) (17.0) (120.0)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (1.6354243288923729) (2.8483563393502944) (2.1563641569599024) (1.75)
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 (2.4292543231973256) (1.3641985205078329) (1.5) (0.92)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (12.0) (10.0) (10.0) (48.0)
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (10001.0) (8.0) (7.0) ((-1.0))
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (11.0) (11.0) (4.0) (21.63)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 (2.1678576332328428) (3.9329677858307948) (3.9329677858307948) (4.1)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (1.9329103191414176) (3.7) (3.7) (3.45)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (12.0) (12.0) (10001.0) ((-1.0))
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (1.5) (1.6354243288923729) (1.6354243288923729) (1.09)
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (1.3641985205078329) (2.457557909382755) (2.4430443203125956) (1.61)
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (6.0) (7.0) (6.0) (17.06)
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (3.678124396317478) (1.5) (3.7) (2.71)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (5.000194727632692) (2.4) (2.2818215819260073) ((-1.0))
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (1.5) (1.3641985205078329) (1.3641985205078329) (0.85)
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (14.0) (19.0) (10.0) (68.09)
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (6.0) (12.0) (6.0) ((-1.0))
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (3.7) (2.1563641569599024) (4.9453223141324845) (3.68)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (2.0) (20.0) (20.0) (19.97)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (7.0) (18.0) (18.0) (61.8)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (14.0) (11.0) (7.0) (37.95)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (5.000194727632692) (2.4) (1.4022164083137756) ((-1.0))
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (17.0) (13.0) (20.0) (109.54)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (6.0) (6.0) (10000.0) ((-1.0))
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (1.200314718419552) (1.1926090998134464) (2.0977671953307357) (0.6)
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (2.4) (2.3065522317615503) (2.038421077762675) (2.16)
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (5.0) (6.0) (5.0) (12.0)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (10.0) (6.0) (17.0) ((-1.0))
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (21.0) (17.0) (12.0) (101.98)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (2.243154383102723) (2.243154383102723) (2.5) (2.33)
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (3.794360538667089) (2.4) (2.2818215819260073) (2.6)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (1.267558555857357) (1.672462725576983) (1.672462725576983) (0.98)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (12.0) (4.0) (20.0) ((-1.0))
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (19.0) (4.0) (20.0) (37.56)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (1.5) (3.7) (1.5) ((-1.0))
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (5.0) (11.0) (11.0) (26.78)
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (12.0) (10.0) (12.0) (54.54)
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (2.457557909382755) (0.6542952965279305) (1.2865323183268573) ((-1.0))
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (2.0) (10000.0) (10000.0) (10000.0)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (17.0) (17.0) (3.0) (25.4)
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (11.0) (20.0) (3.0) ((-1.0))
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (5.0) (8.0) (3.0) ((-1.0))
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (4.0) (3.0) (3.0) (4.47)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (0.6542952965279305) (2.1678576332328428) (4.0558686746888934) ((-1.0))
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (1.9698229422274585) (1.6608803064021642) (1.6608803064021642) (1.32)
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (10.0) (1.0) (12.0) ((-1.0))
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (14.0) (11.0) (13.0) (67.53)
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (12.0) (12.0) (6.0) (34.86)
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 (1.3641985205078329) (2.5736600105589718) (2.036174656564886) (1.38)
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (1.0) (21.0) (12.0) ((-1.0))
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 (10001.0) (1.0) (16.0) ((-1.0))
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (11.0) (12.0) (12.0) (58.66)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 (2.3065522317615503) (2.5) (1.4196153211881317) (1.61)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 (16.0) (11.0) (11.0) (60.4)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 (1.5) (4.0558686746888934) (2.084281061132473) ((-1.0))
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 (1.5806722055724702) (1.3641985205078329) (1.3641985205078329) (0.88)
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 (3.0) (10001.0) (4.0) ((-1.0))
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 (4.0) (9.0) (4.0) ((-1.0))
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 (2.383272874482817) (2.547296836044605) (2.1678576332328428) (2.39)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 (10.0) (2.0) (17.0) ((-1.0))
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (1.31630964374628) (0.7033385138748636) (2.4) ((-1.0))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 (10.0) (3.0) (10.0) (14.83)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (2.084281061132473) (2.5) (0.999057665066928) (1.02)
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (16.0) (11.0) (10001.0) ((-1.0))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (0.8437220480478858) (2.1678576332328428) (0.8437220480478858) ((-1.0))
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 (2.128791392500959) (4.761807742424063) (4.195352879634535) (4.46)
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 (21.0) (21.0) (11.0) (111.47)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 (2.5736600105589718) (2.084281061132473) (2.5) (2.41)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 (8.0) (9.0) (10.0) (34.2)
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 (2.33812767354038) (0.5084534820362593) (2.4) (0.59)
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (8.0) (13.0) (13.0) (49.48)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 (4.0) (2.0) (2.0) ((-1.0))
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 (7.0) (5.0) (10001.0) ((-1.0))
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (4.442719755691903) (2.444385575870246) (5.182676183528757) (5.42)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 (2.5) (1.8942368652837256) (2.4430443203125956) (2.16)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 (1.6161161492974772) (2.2818215819260073) (1.6161161492974772) (1.31)
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 (5.0) (11.0) (2.0) ((-1.0))
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 (1.5) (1.6629322548740264) (3.5) ((-1.0))
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 (6.0) (19.0) (6.0) ((-1.0))
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 (21.0) (19.0) (19.0) (166.27)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (1.0) (12.0) (1.0) ((-1.0))
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (10.0) (5.0) (18.0) ((-1.0))
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 (0.7547267194279496) (5.000194727632692) (3.678124396317478) ((-1.0))
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 (4.195352879634535) (4.761807742424063) (4.379505351125754) (8.48)
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (2.1678576332328428) (0.5084534820362593) (4.0558686746888934) ((-1.0))
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 (4.0) (12.0) (13.0) (23.89)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 (9.0) (13.0) (8.0) (35.5)
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 (1.1172100175191195) (1.5) (1.5) (0.78)
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 (8.0) (12.0) (6.0) (21.33)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 (20.0) (20.0) (4.0) (39.8)
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (5.0) (6.0) (7.0) (14.7)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 (1.5) (1.8763617511124884) (1.5) (1.1)
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 (12.0) (11.0) (8.0) (42.79)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 (8.0) (8.0) (3.0) (11.79)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 (2.560595193053081) (1.4196153211881317) (1.4196153211881317) (0.79)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 (3.0) (14.0) (4.0) ((-1.0))
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 (13.0) (2.0) (2.0) ((-1.0))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 (10.0) (10.0) (10.0) (43.3)
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 (3.2842576395462033) (2.128791392500959) (4.082623609596164) (3.48)
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 (1.5) (1.9419930401569185) (1.82003153357376) (1.29)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 (2.6628618810103504) (2.2692536905847067) (2.4) (2.55)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 (1.3641985205078329) (2.384080250520507) (1.3641985205078329) (0.79)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 (4.0) (15.0) (14.0) (27.81)
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 (1.5) (1.9329103191414176) (2.3360169223640765) (1.44)
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 (2.33812767354038) (2.4) (2.4) (2.45)
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 (4.0) (19.0) (2.0) ((-1.0))
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 (9.0) (1.0) (4.0) ((-1.0))
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 (0.6287252629258216) (0.7547267194279496) (3.678124396317478) ((-1.0))
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 (5.0) (10001.0) (10000.0) (24496.12)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (19.0) (6.0) (8.0) ((-1.0))
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 (2.383272874482817) (2.5130512703414154) (2.547296836044605) (2.66)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 (7.0) (5.0) (7.0) (16.35)
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 (5.0) (8.0) (2.0) ((-1.0))
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 (3.0) (15.0) (4.0) ((-1.0))
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 (1.5) (1.201981374203674) (1.5) (0.83)
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 (10.0) (5.0) (10.0) (24.21)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 (4.0558686746888934) (2.4) (4.579710571475333) (4.86)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 (2.0) (4.0) (5.0) (3.8)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 (19.0) (19.0) (18.0) (150.6)
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 (1.0) (10001.0) (2.0) ((-1.0))
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (5.0) (20.0) (1.0) ((-1.0))
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 (1.4022164083137756) (2.6076642711640567) (1.1805686207244295) ((-1.0))
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 (7.0) (22.0) (21.0) (73.48)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 (1.3641985205078329) (1.267558555857357) (1.3641985205078329) (0.77)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 (8.0) (10.0) (6.0) (24.0)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 (10001.0) (1.0) (4.0) ((-1.0))
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 (20.0) (3.0) (21.0) (28.91)
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 (1.4196153211881317) (2.4) (1.8617258937082115) (1.32)
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (3.4498437377515523) (3.5) (3.5) (5.25)
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 (3.2842576395462033) (3.2842576395462033) (3.2842576395462033) (4.67)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 (10.0) (20.0) (19.0) (93.77)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (1.3985411647382533) (1.3985411647382533) (1.3985411647382533) (0.85)
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 (3.0) (15.0) (11.0) ((-1.0))
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (17.0) (10.0) (22.0) (81.61)
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 (7.0) (2.0) (19.0) ((-1.0))
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 (10000.0) (3.0) (17.0) ((-1.0))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 (4.0) (3.0) (9999.0) ((-1.0))
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (3.0) (18.0) (4.0) ((-1.0))
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (5.121265754105029) (1.5) (1.8000031892339765) ((-1.0))
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (1.200314718419552) (1.200314718419552) (1.5) (0.7)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 (1.0) (1.0) (2.0) ((-1.0))
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (10.0) (20.0) (30.0) ((-1.0))
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (2.0) (3.0) (6.0) ((-1.0))
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (0.5) (0.5) (0.5) (0.11)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 (0.1) (0.2) (0.3) (0.0)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (1000.0) (1000.0) (1.0) (500.0)
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 (10000000000.0) (10000000000.0) (10000000000.0) (4.330127018922193e+19)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (10000000000.0) (10000000000.0) (20000000000.0) ((-1.0))
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 (3.0) (19.0) (20.0) (27.5)
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (10000.0) (1.0) (1.0) ((-1.0))
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 (2.5775891893369485) (2.4) (3.7) (3.08)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (19.0) (20.0) (19.0) (161.55)
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (1.5) (1.5) (3.7) ((-1.0))
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 (10.0) (10.0) (3.0) (14.83)
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 (1.5) (0.8664110443033755) (3.7) ((-1.0))
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 (2.5775891893369485) (2.5775891893369485) (2.5775891893369485) (2.88)
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 (3.0) (2.0) (1.0) ((-1.0))
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 (2.0) (3.0) (5.0) ((-1.0))
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 (4.0) (12.0) (3.0) ((-1.0))
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 (3.0) (3.0) (2.0) (2.83)
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 (7.0) (3.0) (5.0) (6.5)
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 (11.0) (6.0) (11.0) (31.75)
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 (10000.0) (19.0) (10000.0) (94999.96)
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 (20.0) (19.0) (20.0) (167.2)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 (11.0) (9.0) (9.0) (39.18)
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 (9.0) (3.0) (5.0) ((-1.0))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 (1.5) (0.503082583107345) (3.7) ((-1.0))
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 (2.0) (5.0) (12.0) ((-1.0))
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 (11.0) (19.0) (11.0) (52.68)
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 (11.0) (12.0) (4.0) (21.93)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 (1.5) (3.3689705322719385) (3.8779389440890846) (2.5)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (3.7) (0.503082583107345) (1.5) ((-1.0))
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 (19.0) (21.0) (19.0) (166.27)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (3.0) (3.0) (9.0) ((-1.0))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 (2.5775891893369485) (0.503082583107345) (3.4328160926834466) ((-1.0))
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 (2.0) (3.0) (1.0) ((-1.0))
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 (1.5) (2.5775891893369485) (2.5775891893369485) (1.85)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 (1.5) (0.8664110443033755) (2.5) ((-1.0))
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 (11.0) (18.0) (11.0) (56.92)
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 (3.0) (1.0) (2.0) ((-1.0))
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 (18.0) (19.0) (10000.0) ((-1.0))
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 (2.5775891893369485) (3.7) (2.5775891893369485) (3.32)
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 (1.5) (1.9960886727799532) (1.9443319502273428) (1.37)
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 (20.0) (2.0) (4.0) ((-1.0))
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 (3.4328160926834466) (1.5) (1.5) ((-1.0))
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 (1.5) (0.8664110443033755) (1.9938336153289764) (0.6)
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 (2.0) (1.0) (1.0) ((-1.0))
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 (3.0) (3.0) (12.0) ((-1.0))
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 (4.0) (9.0) (3.0) ((-1.0))
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (3.3689705322719385) (0.503082583107345) (3.5) (0.83)
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (4.0) (3.0) (12.0) ((-1.0))
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 (11.0) (20.0) (11.0) (45.83)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 (3.0) (21.0) (20.0) (28.91)
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (3.5058221358099715) (1.9960886727799532) (2.5775891893369485) (2.54)
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 (6.0) (5.0) (2.0) (4.68)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 (3.4328160926834466) (3.6335822420870274) (4.207085238320968) (5.96)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 (4.207085238320968) (0.503082583107345) (3.4328160926834466) ((-1.0))
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 (1.0) (2.0) (5.0) ((-1.0))
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 (9.0) (9.0) (3.0) (13.31)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 (1.9960886727799532) (0.8664110443033755) (3.7) ((-1.0))
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 (2.5775891893369485) (3.5) (2.5775891893369485) (3.31)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 (1.9960886727799532) (4.207085238320968) (3.4328160926834466) (3.39)
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 (1.0) (9.0) (3.0) ((-1.0))
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 (19.0) (10000.0) (19.0) ((-1.0))
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 (9.0) (3.0) (9.0) (13.31)
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 (1.5) (3.5) (4.360176141608689) (2.37)
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 (10.0) (3.0) (3.0) ((-1.0))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 (19.0) (9.0) (4.0) ((-1.0))
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 (3.246902781268715) (4.207085238320968) (3.4328160926834466) (5.45)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 (1.7553134534575479) (2.5) (1.7553134534575479) (1.54)
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (4.207085238320968) (2.5775891893369485) (1.9960886727799532) (1.87)
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 (1.9960886727799532) (1.5) (1.9443319502273428) (1.37)
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 (3.0) (21.0) (9.0) ((-1.0))
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (0.503082583107345) (0.8664110443033755) (1.9938336153289764) ((-1.0))
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 (1.0) (6.0) (1.0) ((-1.0))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 (6.0) (11.0) (6.0) (13.19)
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 (3.5058221358099715) (0.5309244958084296) (2.5) ((-1.0))
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 (10.0) (9.0) (6.0) (26.66)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 (2.0) (10.0) (5.0) ((-1.0))
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 (7.0) (1.0) (1.0) ((-1.0))
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 (2.0) (5.0) (11.0) ((-1.0))
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 (3.7) (3.6335822420870274) (4.207085238320968) (6.32)
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 (3.0) (2.0) (2.0) (1.98)
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 (1.5) (1.9960886727799532) (4.917579198095192) ((-1.0))
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 (18.0) (1.0) (2.0) ((-1.0))
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 (3.3689705322719385) (3.246902781268715) (3.246902781268715) (4.68)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 (10.0) (5.0) (2.0) ((-1.0))
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 (3.0) (21.0) (19.0) (22.3)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 (6.0) (9.0) (20.0) ((-1.0))
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 (8.0) (5.0) (3.0) ((-1.0))
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 (1.5) (1.5) (3.4328160926834466) ((-1.0))
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 (6.0) (4.0) (19.0) ((-1.0))
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 (4.0) (4.0) (12.0) ((-1.0))
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 (2.0) (4.0) (3.0) (2.9)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 (0.5373016430540158) (0.789022824347914) (1.5) ((-1.0))
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 (10001.0) (9.0) (3.0) ((-1.0))
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 (1.0) (1.0) (10.0) ((-1.0))
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 (1.0689146796445856) (1.9960886727799532) (4.917579198095192) ((-1.0))
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 (10.0) (11.0) (20.0) (31.98)
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 (10.0) (7.0) (10001.0) ((-1.0))
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 (1.9960886727799532) (1.5) (3.7) ((-1.0))
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 (11.0) (7.0) (11.0) (36.5)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 (0.789022824347914) (4.163437455766259) (4.163437455766259) (1.64)
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 (4.0) (7.0) (11.0) ((-1.0))
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (2.1577955006176532) (2.5775891893369485) (0.5309244958084296) (0.38)
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 (4.207085238320968) (0.789022824347914) (1.9960886727799532) ((-1.0))
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 (10.0) (3.0) (6.0) ((-1.0))
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 (1.0) (6.0) (10000.0) ((-1.0))
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 (1.0) (4.0) (3.0) ((-1.0))
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 (3.3689705322719385) (1.060745627088426) (3.5058221358099715) (1.79)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 (1.5) (2.32075270734248) (1.5) (1.1)
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 (9.0) (9.0) (10.0) (37.42)
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 (6.0) (1.0) (1.0) ((-1.0))
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 (1.7804616625202718) (3.6335822420870274) (4.207085238320968) (3.22)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 (20.0) (3.0) (19.0) (27.5)
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (1.0689146796445856) (2.3063784440650927) (4.917579198095192) ((-1.0))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 (0.5373016430540158) (1.9960886727799532) (4.917579198095192) ((-1.0))
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 (1.060745627088426) (0.503082583107345) (3.4328160926834466) ((-1.0))
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 (9.0) (4.0) (9.0) (17.55)
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (3.367869620967685) (2.5775891893369485) (3.5) (4.1)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 (1.2532845399179122) (2.32075270734248) (1.5) (0.85)
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 (2.5775891893369485) (0.5309244958084296) (3.4328160926834466) ((-1.0))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 (2.5775891893369485) (0.503082583107345) (3.784199020712859) ((-1.0))
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 (4.207085238320968) (0.503082583107345) (4.207085238320968) (1.06)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 (10.0) (10.0) (8.0) (36.66)
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 (19.0) (2.0) (4.0) ((-1.0))
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 (2.5775891893369485) (3.5) (3.5) (4.19)
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 (1.5) (2.4) (3.459071983029828) (1.5)
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 (3.4328160926834466) (2.32075270734248) (1.9960886727799532) (2.24)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 (3.4328160926834466) (2.5) (1.7553134534575479) (2.11)
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 (7.0) (5.0) (6.0) (14.7)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 (3.0) (10.0) (9.0) (13.27)
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 (2.201886913968485) (3.5) (3.4328160926834466) (3.62)
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 (11.0) (2.0) (11.0) (10.95)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 (1.060745627088426) (4.360176141608689) (3.6335822420870274) (1.53)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 (9.0) (20.0) (20.0) (87.69)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 (7.0) (5.0) (12.0) ((-1.0))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (10.0) (9.0) (9.0) (37.42)
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 (20.0) (7.0) (4.0) ((-1.0))
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 (9.0) (5.0) (9.0) (21.61)
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 (9.0) (3.0) (6.0) ((-1.0))
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 (6.0) (20.0) (6.0) ((-1.0))
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 (20.0) (19.0) (19.0) (161.55)
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 (5.0) (5.0) (6.0) (12.0)
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 (8.0) (3.0) (9.0) (11.83)
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 (3.0) (10.0) (3.0) ((-1.0))
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 (2.0) (6.0) (5.0) (4.68)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 (3.0) (3.0) (21.0) ((-1.0))
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 (0.789022824347914) (2.628975182302735) (4.163437455766259) ((-1.0))
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (6.0) (11.0) (11.0) (31.75)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 (2.1746667368809547) (0.8664110443033755) (3.7) ((-1.0))
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (1.0) (19.0) (20.0) ((-1.0))
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 (3.0) (12.0) (4.0) ((-1.0))
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 (2.0) (2.0) (19.0) ((-1.0))
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (4.0) (9999.0) (2.0) ((-1.0))
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (9.0) (5.0) (5.0) (9.81)
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 (1.0) (11.0) (1.0) ((-1.0))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 (10000.0) (4.0) (4.0) ((-1.0))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 (4.163437455766259) (6.208338272407481) (1.9960886727799532) ((-1.0))
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 (2.5775891893369485) (3.5740269495384656) (3.5) (4.24)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 (1.5) (2.367970294271218) (3.7) (1.01)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 (3.4328160926834466) (4.207085238320968) (4.207085238320968) (6.59)
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 (9.0) (5.0) (3.0) ((-1.0))
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 (4.207085238320968) (4.64480014813984) (4.207085238320968) (8.15)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 (1.0) (7.0) (2.0) ((-1.0))
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 (4.917579198095192) (1.5) (0.3411767253815125) ((-1.0))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 (2.0) (11.0) (11.0) (10.95)
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (2.0) (1.0) (19.0) ((-1.0))
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 (7.0) (8.0) (10000.0) ((-1.0))
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 (10.0) (20.0) (10.0) ((-1.0))
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 (9.0) (10000.0) (10.0) ((-1.0))
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 (4.0) (9999.0) (4.0) ((-1.0))
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 (1.9960886727799532) (1.5) (1.6321291998415466) (1.2)
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (3.5740269495384656) (3.367869620967685) (3.5) (5.24)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 (3.246902781268715) (3.246902781268715) (4.207085238320968) (5.2)
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (9.0) (4.0) (12.0) (13.64)
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 (2.5775891893369485) (2.4) (2.8915419464931533) (2.92)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 (18.0) (10001.0) (5.0) ((-1.0))
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 (1.5) (1.957944137251767) (1.5) (1.11)
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 (4.0) (4.0) (4.0) (6.93)
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 (12.0) (18.0) (11.0) (64.33)
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 (3.0) (3.0) (11.0) ((-1.0))
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 (2.7339212786584164) (4.917579198095192) (3.5) (4.65)
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 (20.0) (18.0) (20.0) (160.75)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 (1.0) (9.0) (4.0) ((-1.0))
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 (11.0) (19.0) (10.0) (42.43)
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 (11.0) (9.0) (20.0) ((-1.0))
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (6.0) (3.0) (6.0) (8.71)
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (4.0) (4.0) (21.0) ((-1.0))
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 (2.32075270734248) (1.8696675963417573) (1.8696675963417573) (1.7)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 (9999.0) (7.0) (5.0) ((-1.0))
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (1.0) (9.0) (1.0) ((-1.0))
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 (9999.0) (3.0) (12.0) ((-1.0))
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 (2.1746667368809547) (2.628975182302735) (1.5) (1.63)
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 (20.0) (7.0) (7.0) ((-1.0))
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 (10001.0) (2.0) (11.0) ((-1.0))
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (20.0) (3.0) (1.0) ((-1.0))
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 (3.5058221358099715) (2.625974596400467) (1.2452726682226072) (1.32)
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 (12.0) (12.0) (4.0) (23.66)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 (2.32075270734248) (1.8696675963417573) (2.32075270734248) (1.99)
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 (11.0) (3.0) (3.0) ((-1.0))
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 (10001.0) (4.0) (3.0) ((-1.0))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (7.0) (5.0) (2.0) ((-1.0))
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 (8.0) (6.0) (3.0) (7.64)
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 (2.0) (19.0) (1.0) ((-1.0))
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 (10001.0) (2.0) (10.0) ((-1.0))
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 (3.246902781268715) (4.207085238320968) (3.246902781268715) (5.2)
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 (9998.0) (9999.0) (3.0) (14140.01)
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 (2.2381102658017995) (3.4328160926834466) (4.207085238320968) (3.83)
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 (4.0) (2.0) (5.0) (3.8)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 (9.0) (21.0) (6.0) ((-1.0))
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 (9.0) (7.0) (10001.0) ((-1.0))
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 (9.0) (2.0) (9.0) (8.94)
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 (10.0) (4.0) (20.0) ((-1.0))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 (2.7809171317859325) (2.8915419464931533) (2.8915419464931533) (3.53)
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 (11.0) (9998.0) (11.0) ((-1.0))
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 (11.0) (11.0) (11.0) (52.39)
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (4.0) (9999.0) (5.0) ((-1.0))
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 (20.0) (11.0) (11.0) (45.83)
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 (3.0) (10001.0) (21.0) ((-1.0))
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 (3.4328160926834466) (2.1577955006176532) (3.030511801987072) (3.23)
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 (2.7809171317859325) (0.3411767253815125) (2.8915419464931533) (0.46)
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 (9.0) (8.0) (10001.0) ((-1.0))
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 (5.0) (11.0) (6.0) ((-1.0))
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 (21.0) (8.0) (21.0) (82.46)
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 (1.7804616625202718) (3.6335822420870274) (1.7804616625202718) ((-1.0))
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 (2.9484977977737055) (3.367869620967685) (3.5) (4.57)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 (3.0) (1.0) (1.0) ((-1.0))
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 (18.0) (3.0) (20.0) (21.18)
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 (3.0) (10001.0) (10001.0) (15001.5)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 (10.0) (19.0) (9998.0) ((-1.0))
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (2.3815043434381975) (1.970201770310558) (2.628975182302735) (2.25)
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 (18.0) (12.0) (1.0) ((-1.0))
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 (20.0) (9998.0) (21.0) ((-1.0))
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 (8.0) (1.0) (9.0) ((-1.0))
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 (2.7809171317859325) (2.001423133273598) (2.8915419464931533) (2.65)
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (8.0) (9.0) (9998.0) ((-1.0))
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 (9.0) (10.0) (3.0) (13.27)
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 (11.0) (10.0) (9.0) (42.43)
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 (1.0) (1.0) (9.0) ((-1.0))
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (3.0) (19.0) (11.0) ((-1.0))
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 (11.0) (1.0) (11.0) (5.49)
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 (10000.0) (11.0) (11.0) ((-1.0))
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 (3.0) (3.0) (8.0) ((-1.0))
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 (0.37177963614389875) (2.5775891893369485) (3.358804199499412) ((-1.0))
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 (9.0) (2.0) (20.0) ((-1.0))
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (2.4) (1.7804616625202718) (2.4) (1.98)
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (0.789022824347914) (1.482460007714667) (1.9960886727799532) (0.51)
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 (3.0) (21.0) (12.0) ((-1.0))
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 (7.0) (4.0) (9.0) (13.42)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 (3.3689705322719385) (3.5) (3.5) (5.17)
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 (3.7) (3.5316349895705246) (4.207085238320968) (6.18)
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 (2.9484977977737055) (3.0318420283066305) (3.5661060159465414) (4.28)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 (10.0) (5.0) (6.0) (11.4)
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 (5.0) (6.0) (19.0) ((-1.0))
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 (9999.0) (9998.0) (7.0) (34635.82)
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 (2.325585792582476) (3.0318420283066305) (3.4328160926834466) (3.45)
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 (2.5775891893369485) (0.40279626268882396) (3.4328160926834466) ((-1.0))
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 (11.0) (12.0) (5.0) (27.5)
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 (2.32075270734248) (0.503082583107345) (3.784199020712859) ((-1.0))
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 (3.7160244561805635) (2.5775891893369485) (2.5775891893369485) (3.32)
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (4.0) (19.0) (4.0) ((-1.0))
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 (11.0) (5.0) (12.0) (27.5)
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (3.246902781268715) (3.246902781268715) (2.4579482734138156) (3.69)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 (2.32075270734248) (1.1315109995443282) (1.1315109995443282) ((-1.0))
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 (7.0) (1.0) (7.0) (3.49)
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 (3.5058221358099715) (2.625974596400467) (3.7) (4.39)
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 (11.0) (9.0) (3.0) (11.05)
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 (11.0) (11.0) (3.0) (16.35)
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 (3.5740269495384656) (0.503082583107345) (3.5740269495384656) (0.9)
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (3.3689705322719385) (0.503082583107345) (3.8341243975029715) (0.34)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 (9.0) (4.0) (8.0) (16.0)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 (9.0) (8.0) (19.0) ((-1.0))
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 (4.0) (2.0) (4.0) (3.87)
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 (0.3411767253815125) (2.5775891893369485) (3.5) ((-1.0))
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (7.0) (11.0) (11.0) (36.5)
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (0.503082583107345) (0.3411767253815125) (3.784199020712859) ((-1.0))
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 (3.4328160926834466) (3.316856186690004) (4.207085238320968) (5.55)
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 (9.0) (10.0) (8.0) (34.2)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 (2.5775891893369485) (4.917579198095192) (3.5) (4.31)
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 (7.0) (10.0) (11.0) (34.29)
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 (11.0) (12.0) (11.0) (55.32)
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 (9.0) (9998.0) (10000.0) (43870.43)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 (10001.0) (3.0) (20.0) ((-1.0))
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 (5.0) (6.0) (4.0) (9.92)
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 (4.0) (10.0) (3.0) ((-1.0))
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 (1.8696675963417573) (1.482460007714667) (0.789022824347914) (0.56)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 (2.678861990883893) (3.5058221358099715) (2.678861990883893) (3.55)
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 (3.5740269495384656) (2.8915419464931533) (3.5) (4.67)
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 (7.0) (8.0) (1.0) ((-1.0))
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 (6.0) (7.0) (7.0) (18.97)
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 (6.0) (7.0) (5.0) (14.7)
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 (5.0) (3.0) (4.0) (6.0)
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 (2.1577955006176532) (0.5309244958084296) (2.1577955006176532) (0.57)
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (2.0) (19.0) (19.0) (18.97)
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (11.0) (11.0) (8.0) (40.99)
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 (7.0) (6.0) (7.0) (18.97)
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 (11.0) (10.0) (10.0) (45.93)
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 (2.5775891893369485) (0.5309244958084296) (0.5309244958084296) ((-1.0))
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 (9998.0) (6.0) (20.0) ((-1.0))
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 (4.917579198095192) (3.5058221358099715) (2.678861990883893) (4.55)
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 (21.0) (6.0) (7.0) ((-1.0))
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 (1.2807265265156114) (1.9960886727799532) (1.957944137251767) (1.2)
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 (3.5118964806288524) (0.5309244958084296) (0.5309244958084296) ((-1.0))
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 (1.1315109995443282) (0.5067302806822526) (3.7) ((-1.0))
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 (18.0) (5.0) (4.0) ((-1.0))
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 (3.6736564663845668) (3.4328160926834466) (2.5) (4.14)
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 (1.5) (4.917579198095192) (4.917579198095192) (3.65)
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 (2.4579482734138156) (2.5775891893369485) (0.5309244958084296) (0.65)
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 (10.0) (11.0) (11.0) (48.99)
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 (1.0) (4.0) (1.0) ((-1.0))
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 (10000.0) (10000.0) (9999.0) (43298383.2)
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 (19.0) (21.0) (10000.0) ((-1.0))
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 (20.0) (6.0) (20.0) (59.32)
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 (10.0) (10.0) (5.0) (24.21)
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 (2.367970294271218) (3.6335822420870274) (4.207085238320968) (4.29)
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 (9.0) (9998.0) (9.0) ((-1.0))
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 (21.0) (10.0) (21.0) (101.98)
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 (7.0) (11.0) (7.0) (23.82)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 (18.0) (20.0) (20.0) (160.75)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 (1.5) (3.5259793391344623) (4.958203166262308) (0.93)
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 (10.0) (10.0) (11.0) (45.93)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 (1.060745627088426) (0.503082583107345) (2.685971027356751) ((-1.0))
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 (10001.0) (5.0) (5.0) ((-1.0))
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 (3.4328160926834466) (3.023833703810185) (1.7553134534575479) (2.65)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 (19.0) (11.0) (11.0) (52.68)
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 (2.678861990883893) (1.482460007714667) (2.678861990883893) (1.91)
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 (2.0) (9.0) (5.0) ((-1.0))
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 (8.0) (4.0) (9.0) (16.0)
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 (9.0) (8.0) (21.0) ((-1.0))
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 (10.0) (3.0) (5.0) ((-1.0))
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 (5.0) (7.0) (5.0) (12.5)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 (2.8915419464931533) (3.8444967857751786) (2.7809171317859325) (4.01)
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 (11.0) (9.0) (8.0) (35.5)
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 (9999.0) (18.0) (2.0) ((-1.0))
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 (10.0) (6.0) (6.0) (16.58)
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 (2.0) (10002.0) (10001.0) (8661.55)
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 (1.8173129323162371) (2.5775891893369485) (3.4328160926834466) (2.3)
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 (9999.0) (6.0) (12.0) ((-1.0))
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 (1.5) (4.360176141608689) (2.5775891893369485) ((-1.0))
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 (3.5058221358099715) (3.4328160926834466) (0.503082583107345) (0.86)
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 (21.0) (19.0) (20.0) (172.34)
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 (2.2381102658017995) (2.620487660007657) (6.208338272407481) ((-1.0))
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 (2.592531646989002) (3.0318420283066305) (3.4328160926834466) (3.79)
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 (11.0) (11.0) (6.0) (31.75)
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 (21.0) (19.0) (10001.0) ((-1.0))
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 (0.52105239573242) (3.7) (3.7) (0.96)
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 (1.8495977887811454) (2.4) (2.7495530227213765) (2.18)
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 (4.0) (8.0) (4.0) ((-1.0))
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 (2.0) (3.0) (7.0) ((-1.0))
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 (9999.0) (2.0) (5.0) ((-1.0))
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 (2.3815043434381975) (3.7) (2.367970294271218) (2.75)
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 (3.7) (3.6335822420870274) (3.7) (5.86)
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 (10000.0) (9998.0) (7.0) (33537.66)
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 (8.0) (3.0) (3.0) ((-1.0))
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 (3.784199020712859) (4.958203166262308) (3.784199020712859) (7.09)
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 (1.8696675963417573) (1.2807265265156114) (1.8696675963417573) (1.12)
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 (1.0) (9.0) (20.0) ((-1.0))
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 (20.0) (20.0) (20.0) (173.21)
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 (0.8317897724869179) (3.3689705322719385) (3.8779389440890846) (1.18)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 (0.5309244958084296) (3.529512511196066) (1.9960886727799532) ((-1.0))
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 (3.4328160926834466) (4.705954992842067) (1.5) (1.59)
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 (3.0) (2.0) (8.0) ((-1.0))
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 (11.0) (19.0) (19.0) (100.03)
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 (6.0) (19.0) (19.0) (56.28)
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 (20.0) (21.0) (10.0) (98.91)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 (1.2807265265156114) (3.5058221358099715) (3.5058221358099715) (2.21)
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 (3.1220118375734565) (4.64480014813984) (4.64480014813984) (6.83)
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 (1.475401013148001) (2.3136608539481305) (4.360176141608689) ((-1.0))
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 (21.0) (3.0) (1.0) ((-1.0))
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 (7.0) (3.0) (7.0) (10.26)
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 (8.0) (2.0) (9999.0) ((-1.0))
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 (1.9960886727799532) (2.5775891893369485) (2.5775891893369485) (2.37)
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 (3.0) (6.0) (5.0) (7.48)
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 (4.0) (9.0) (8.0) (16.0)
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 (10001.0) (19.0) (10001.0) (95009.46)
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 (0.789022824347914) (2.7819271644061514) (1.9960886727799532) (0.08)
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 (20.0) (2.0) (20.0) (19.97)
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 (7.0) (1.0) (10002.0) ((-1.0))
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 (9998.0) (21.0) (21.0) ((-1.0))
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 (4.899278040010196) (4.958203166262308) (3.784199020712859) (8.61)
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 (2.5775891893369485) (1.2734979643607847) (2.377135444015496) (1.51)
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 (0.3411767253815125) (4.163437455766259) (6.208338272407481) ((-1.0))
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 (2.1746667368809547) (0.8664110443033755) (0.8664110443033755) ((-1.0))
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 (4.0) (1.0) (5.0) ((-1.0))
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 (3.5058221358099715) (2.625974596400467) (1.4996802745331441) (1.81)
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 (3.6335822420870274) (1.4996802745331441) (4.207085238320968) (2.67)
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 (19.0) (9999.0) (13.0) ((-1.0))
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 (2.678861990883893) (2.678861990883893) (1.482460007714667) (1.91)
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 (6.0) (18.0) (11.0) ((-1.0))
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 (10000.0) (3.0) (7.0) ((-1.0))
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 (4.0) (3.0) (10002.0) ((-1.0))
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 (11.0) (10.0) (8.0) (38.53)
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 (4.207085238320968) (0.503082583107345) (2.678861990883893) ((-1.0))
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 (4.782093300355605) (4.018999343642049) (2.8915419464931533) (5.8)
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 (4.0) (11.0) (8.0) (12.29)
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 (10001.0) (10002.0) (5.0) (24498.57)
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 (3.0) (11.0) (11.0) (16.35)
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
