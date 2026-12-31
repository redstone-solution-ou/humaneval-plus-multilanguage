module Test

open System
open Solution

let check (c: int) (x: string) (n: string) (expected: bool) : unit =
    let result = simplify x n
    if result <> expected then
        failwithf "case %d: simplify %A %A returned %b, expected %b" c x n result expected

let chunk0000 () =
    check 0 "1/5" "5/1" true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "1/6" "2/1" false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "5/1" "3/1" true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "7/10" "10/2" false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "2/10" "50/10" true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "7/2" "4/2" true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "11/6" "6/1" true
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "2/3" "5/2" false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "5/2" "3/5" false
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "2/4" "8/4" true
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "2/4" "4/2" true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "1/5" "1/5" false
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "3/4" "4/3" true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "6/8" "3/4" false
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "1/6" "6/1" true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "2/3" "3/2" true
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "9/12" "12/9" true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "15/17" "17/15" true
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "8/11" "11/8" true
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "13/19" "19/13" true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "20/25" "25/20" true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "3/8" "8/3" true
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "17/15" "15/117" false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "12/9" "17/15" false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "6/8" "33/4" false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "12/9" "112/9" false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "616/6" "6/1" true
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "12/9" "12/9" false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "205/25" "20/25" false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "98/3" "19/13" false
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "12/9" "13/19" false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "9/12" "9/12" false
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "3/2" "2/3" true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "13/19" "17/15" false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "133/19" "13/19" false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "3/2" "3/2" false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "119/13" "119/13" false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "205/25" "112/9" false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "2/3" "2/3" false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "1319/13" "119/13" false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "119/13" "1319/13" false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "133/19" "616/6" false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "8/3" "3/8" true
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "4/3" "19/13" false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "15/17" "3/2" false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "1112/9" "112/9" false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "225/20" "19/13" false
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "119/1" "119/1" true
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "23/2" "3/2" false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "68/8" "33/4" false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "13/199" "13/19" false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "2055/25" "112/9" false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "33/4" "33/4" false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "8/3" "33/2" true
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "4/3" "17/15" false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "15/117" "15/117" false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "6/1" "17/15" false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "3/19" "13/19" false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "133/19" "133/19" true
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "3/88" "3/8" false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "3/8" "83/3" false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "15/17" "112/9" false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "20/25" "112/9" false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "112/9" "205/225" false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "2055/25" "205/25" false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "133/19" "19/13" false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "15/117" "3/2" false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "19/13" "19/13" false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "6/8" "3/88" false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "933/4" "9/12" false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "13/1999" "13/19" false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "19/13" "19/3" false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "8/1" "8/11" false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "23/2" "616/6" false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "17/15" "15/1117" false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "15/117" "17/15" false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "119/1" "4/3" false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "8/811" "11/8" false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "33/44" "33/44" false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "1119/1" "119/1" true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "17/15" "6/8" false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "33/4" "33/34" false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "1112/9" "1112/9" false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "13/19" "3/119" false
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "2/3" "22/3" false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "1/6" "1/6" false
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "8/3" "8/3" false
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "2225/20" "2225/20" false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "2055/25" "22/3" false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "25/20" "1199/1" false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "13/1999" "12/9" false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "119/13" "1119/13" false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "1333/19" "133/19" false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "3/88" "33/8" false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "1119/1" "4/3" true
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "13/19" "13/19" false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "3/888" "3/888" false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "15/1117" "15/117" false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "13/199" "17/15" false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "33/34" "3/22" false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "3/119" "13/19" false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "13/1999" "13/1999" false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "1119/1" "1119/1" true
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "61612/9" "6/6" false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "3/4" "8/3" true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "1199/1" "1199/1" true
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "199/13" "19/313" false
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "19/3" "19/13" false
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "1119/13" "1119/13" false
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "1333/19" "133/1" true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "1333/19" "1333/19" false
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "25/20" "8/3" false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "2/3" "8/13" false
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "23/52" "16/17" false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "11/7" "13/77" false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "99/100" "11/9" false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "3/8" "7/25" false
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "467/736" "453/384" false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "37/55" "176/9" false
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "597/275" "380/241" false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "943/29" "163/58" false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "857/291" "921/739" false
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "468/136" "453/384" false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "3/8" "3/8" false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "921/739" "921/739" false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "111/7" "13/77" false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "7/25" "7/25" false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "467/736" "857/291" false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "176/17" "8/13" false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "453/384" "453/384" false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "176/17" "3/8" false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "163/58" "857/291" false
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "943/29" "453/384" false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "5597/275775" "380/241" false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "23/52" "23/52" false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "11/9" "453/384" false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "467/736" "11/9" false
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "467/736" "467/736" false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "467/736" "5597/275775" false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "4553/384" "453/384" false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "5597/275775" "163/58" false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "857/29" "921/739" false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "11/9" "176/17" false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "11/9" "5597/275775" false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "3/8" "13/77" false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "111/7" "176/669" false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "11/9" "176/9" false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "467/7636" "467/7636" false
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "5597/2757775" "163/58" false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "9231/739" "921/739" false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "6467/736" "468/136" false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "5597/2757775" "176/669" false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "111/7" "111/7" false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "11/9" "453/3384" false
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "3/8" "943/29" false
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "11/7" "943/29" false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "11/99" "453/3384" false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "163/58" "163/58" false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "380/241" "380/241" false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "453/384" "1111/7" false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "1111/7" "11/7" false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "9943/29" "163/58" false
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "4553/384" "453/38" false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "111/7" "468/136" false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "23/52" "380/241" false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "11/7" "11/7" false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "857/291" "857/291" false
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "11/99" "4453/3844" false
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "453/384" "7/25" false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "453/3384" "163/58" false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "176/17" "176/17" false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "5597/2757775" "857/291" false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "453/38" "3/8" false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "11/99" "44534/3844" false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "453/3384" "9943/29" false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "9943/29" "11/99" false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "453/38" "13/77" false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "13/77" "13/77" false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "92331/739" "92331/739" false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "1111/7" "3/8" false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "8/3" "8/13" false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "597/275" "597/275" false
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "173/77" "173/77" false
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "5597/2757775" "467/736" false
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "467/7636" "3/8" false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "11/99" "921/739" false
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "111/7" "467/736" false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "11/9" "11/9" false
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "467/736" "4767/736" false
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "3/8" "163/58" false
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "921/739" "468/136" false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "3/8" "3/88" false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "9943/29" "4553/384" false
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "857/291" "4453/3844" false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "468/136" "468/136" false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "380/241" "9943/29" false
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "8/3" "468/136" false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "467/736" "467/7736" false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "467/7736" "467/7736" false
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "380/241" "468/136" false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "468/136" "2/3" false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "9943/29" "13/77" false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "5597/2757775" "8579/291" false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "2/3" "453/38" false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "7/2" "597/275" false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "467/7636" "11/9" false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "37/55" "453/38" false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "37/55" "37/55" false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "7/25" "3/8" false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "176/669" "8/13" false
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "1111/7" "13/77" false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "9943/29" "8/13" false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "999/100" "11/9" false
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "1111/7" "83/8" false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "453/38" "4677/7736" false
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "8/3" "468/6" true
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "3080/24" "3080/241" false
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "8468/6" "468/6" true
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "4677/7736" "468/136" false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "173/77" "37/55" false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "45353/3" "4553/3" false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "9943/29" "11/9" false
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "111/7" "1111/7" false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "5597/2757775" "161111/78" false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "467/736" "111/9" false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "467/736" "9943/29" false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "176/9" "11/9" false
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "9231/739" "176/669" false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "9943/29" "453/38" false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "4674/7436" "4674/7436" false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "921/739" "468/6" false
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "7/2" "999/100" false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "9999/0100" "11/9" false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "48468/636" "857/291" false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "467/7736" "16/17" false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "23/51217" "176/17" false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "453/3384" "453/3384" false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "8/3" "5597/2755775" false
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "467/736" "47677/736" false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "4674/7436" "4453/3844" false
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "453/384" "453/38" false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "453353/3" "45535/3" false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "163/58" "3/8" false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "6467/736" "11/9" false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "5597/2755775" "380/241" false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "3080/241" "453/384" false
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "9231/739" "45535/3" false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "5597/2757775" "597/275" false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "92331/739" "468/136" false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "8857/291" "857/291" false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "233/52" "380/241" false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "1111/7" "1111/7" false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "9231/739" "5597/2755775" false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "9943/29" "191/99" false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "4767/736" "16/17" false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "9231/739" "9231/739" false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "453/38" "3080/24" false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "4688/136" "468/136" false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "4688/1386" "468/136" false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "1653/58" "857/291" false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "857/291" "453/3384" false
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "3080/241" "3080/241" false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "111/99" "921/739" false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "921/739" "467/736" false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "7/2" "4677/7736" false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "4367/736" "4367/736" false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "468/336" "111/9" false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "453/38" "453/38" false
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "233/52" "4367/736" false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "857/29" "857/29" false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "4/136" "468/136" false
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "5597/25757775" "5597/2757775" false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "467/736" "11/19" false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "857/291" "45535/3" false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "1111/7" "468/136" false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "4367/736" "233/52" false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "467/7636" "176/669" false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "3/8" "9231/739" false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "33/8" "13/77" false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "8/13" "13/77" false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "453/38" "8/13" false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "4674/74436" "46674/7436" false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "111/17" "111/7" false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "4553/384" "233/52" false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "5597/275775" "1653/58" false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "30802/24" "3080/241" false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "467/77636" "467/77636" false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "37/55" "3/8" false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "3/8" "11/7" false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "111/17" "11/99" false
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "1111/7" "5597/2757775" false
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "111/9" "11/9" false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "83/8" "163/58" false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "4367/736" "83/8" false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "453/338436" "468/136" false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "8453/384" "8453/384" false
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "30802/24" "467/736" false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "5597/2757775" "5597/2757775" false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "11/7" "4677/7736" false
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "453/38" "33/8" false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "4688/1386" "30802/24" false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "48468/636" "467/736" false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "45535/3" "45535/3" false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "4553/384" "9999/0100" false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "333/8" "33/8" false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "5597/27557575" "5597/2755775" false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "5597/2757775" "857/7291" false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "1613/58" "5597/2757775" false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "8/13" "857/7291" false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "176/669" "453/384" false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "3080/241" "7/255" false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "453/3384" "1653/58" false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "47677/736" "23/52" false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "453/38" "4688/136" false
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "453/3384" "11/9" false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "99/100" "111/17" false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "47677/7736" "4677/7736" false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "468/136" "30802/24" false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "46477/7736" "4677/7736" false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "3/8" "380/241" false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "33467/76368" "333/8" false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "9943/29" "34553/384" false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "4453/3844" "1613/58" false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "47677/7736" "11/9" false
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "1653/58" "8/13" false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "4/1136" "4/1136" false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "4674/74436" "4674/744346" false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "11/7" "467/7736" false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "453353/3" "6467/736" false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "30802/24" "176/9" false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "11/7" "11/77" false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "9999/0100" "3080/241" false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "11/7" "3467/7736" false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "176/17" "176/717" false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "1613/58" "3080/241" false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "77/2" "48468/636" false
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "176/669" "37/55" false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "176/9" "176/9" false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "4767/736" "9999/0100" false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "9231/739" "9221/739" false
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "30802/24" "3080/24" false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "467/736" "467/7366" false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "7/255" "4688/136" false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "11711/7" "3/8" false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "8577/291" "857/291" false
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "5453/84" "453/84" false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "3080/24" "3080/24" false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "11/7" "857/291" false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "161111/78" "1111/7" false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "943/29" "45111/9984" false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "468/136" "5597/25757775" false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "467/736" "4637/736" false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "11/9" "1111/7" false
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "467/7336" "111/9" false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "380/241" "468/13" false
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "943/29" "11/9" false
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "47677/7736" "47677/7736" false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "27/2" "7/2" false
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "4677/7366" "4677/7366" false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "1613/58" "57597/2757775" false
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "467/77636" "597/275" false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "316533/58" "8/13" false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "11/99" "11/99" false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "9999/01" "9999/010" false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "47674/7436" "3/88" false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "453/83384" "1653/58" false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "4637/77636" "467/77636" false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "8453/384" "8433/384" false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "45553/384" "9999/0100" false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "455553/384" "4353/38" false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "455553/384" "13/77" false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "5597/2755775" "3180/241" false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "453/384" "943/29" false
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "9999/010" "176/9" false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "46477/7736" "9231/739" false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "9443/29" "163/538" false
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "45553/384" "453/84" false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "46477/7736" "46477/7736" false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "468/136" "453/38" false
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "1653/558" "1653/58" false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "9999/0100" "9999/0100" false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "44534/3844" "44534/3844" false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "3080/1" "3080/1" true
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "11/9" "911/9" false
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "30802/24" "47677/7736" false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "453/3338436" "453/338436" false
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "5597/2757775" "1857/7291" false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "47677/7736" "8857/291" false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "4637/77636" "9943/29" false
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "3/8" "45553/384" false
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "4/11136" "4/1136" false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "5597/2757775" "857/21" false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "173/77" "163/58" false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "34674/74434688" "3/88" false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "163/538" "163/538" false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "8857/291" "8857/291" false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "7/25" "453/384" false
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "4637/77636" "163/58" false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "2/3" "11/9" false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "37/5" "37/55" false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "468/136" "380/241" false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "4553/384" "4637/7364" false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "467/736" "4767/4736" false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "8/13" "8/13" false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "77/2" "3/8" false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "468/13" "468/13" true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "453/338436" "1653/558" false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "435383/38" "43583/38" false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "45553/384" "453/884" false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "8857/291" "7/2" false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "11/7" "49999/0100" false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "357/55" "176/9" false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "4553/3" "163/5" false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "9221/739" "857/291" false
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "911/9" "911/9" false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "467/77636" "9231/739" false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "5597/25757775" "453/3384" false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "11/99" "9943/29" false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "161111/78" "3080/1" false
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "8453/384" "4637/77636" false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "4677/7736" "4677/7736" false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "308435383/384" "4637/7364" false
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "16/17" "176/9" false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "85577/291" "857/291" false
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "1111/7" "467/736" false
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "8857/291" "233/52" false
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "34674/74434688" "3/8" false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "5597/2755775" "5597/2755775" false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "176/669" "47677/736" false
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "453/384" "921/739" false
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "4767/36" "999/100" false
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "6467/736" "4677/7736" false
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "5597/25757775" "8577/291" false
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "3080/241" "176/9" false
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "4674/7436" "44534/3844" false
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "30802/24" "47677/77366" false
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "4637/77636" "46367/77636" false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "27/2" "27/2" false
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "3080/241" "453/3384" false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "111/17" "1111/7" false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "176/669" "5597/275775" false
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "468/1136" "27/2" false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "176/9" "46367/77636" false
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "8857/291" "3/8" false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "857/7291" "1111/17" false
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "30800/241" "3080/241" false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "13/77" "4677/7366" false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "4674/7436" "8857/291" false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "46477/7736" "4674/74436" false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "4453/3844" "4767/4736" false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "8453/384" "857/291" false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "7/255" "453/84" false
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "111/9" "4688/136" false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "9231/739" "163/5" false
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "161111/178" "161111/78" false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "3080/204" "3080/24" false
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "9999/01559557575" "9999/01" false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "5453/84" "545/84" false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "6467/736" "6467/736" false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "43/384" "9999/0100" false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "8/1325" "3/8" false
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "3/346768" "3/346768" false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "921/739" "3/3446768" false
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "1653/58" "453/338436" false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "380/241" "9999/0100" false
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "77/2" "37/55" false
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "48427/236" "48427/236" false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "3/8" "23/52" false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "467/7736" "9443/29" false
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "4553/384" "4553/384" false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "3080/204" "453/384" false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "380/2" "468/13" true
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "857/29" "85577/291" false
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "161111/78" "9999/010" false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "1111/17" "921/739" false
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "316533/58" "316533/58" false
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "316533/58" "11/9" false
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "23/521217" "23/521217" false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "943/29" "921/739" false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "3080/241" "30830/241" false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "545/84" "3080/241" false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "7467/736" "467/7366" false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "233/52" "9221/739" false
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "5453/384" "921/739" false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "111/9" "111/9" false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "47677/736" "9999/01" false
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "30800/241559757775" "161111/78" false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "111/17" "111/17" false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "11/9" "111/9" false
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "176/717" "453/38" false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "857/7291" "7/25" false
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "468/336" "468/336" false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "8453/384" "453/3384" false
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "48468/66" "48468/6" false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "1111/7" "11711/7" true
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "466477/7736" "9999/010" false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "467/76" "467/7366" false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "11/77" "9999/0100" false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "47677/77366" "453/3384336" false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "476767/7736" "47677/7736" false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "1611111/78" "1611/178" false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "48468/6" "9999/010" false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "857/291" "9999/01" false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "911/9" "8857/291" false
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "163/538" "467/736" false
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "57597/275775" "467/736" false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "16/17" "4674/744346" false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "346477/7736" "9231/739" false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "7/2" "11711/7" false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "467/7736" "4677/7366" false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "1111/17" "161111/78" false
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "11/199" "4688/1386" false
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "4674/744346" "467/7636" false
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "30800/241559757775" "30800/241559757775" false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "4308435383/384" "4637/7364" false
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "1653/58" "111/17" false
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "37/55" "161111/78" false
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "4676/76" "5453/84" false
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "4467/7636" "467/7636" false
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "468/136" "163/5" false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "4/11136" "233/552" false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "4677/7736" "467/7636" false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "857/5291" "453/3384" false
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "453/3384" "453/384" false
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "453/38" "1613/58" false
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "11711/7" "453/38" false
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "4353/38" "380/241" false
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "37/55" "1776/9" false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "4674/7436" "4674/744346" false
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "357/55" "357/55" false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "9999/010" "9999/010" false
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "9943/29" "48468/8636" false
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "468/136" "11/77" false
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "453/38" "7467/736" false
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "34553/384" "857/291" false
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "233/5532" "4677/7736" false
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "48468/8636" "163/58" false
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "1363/568" "47677/7736" false
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "3080/204" "453/3384" false
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "83/8" "357/55" false
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "4367/736" "5597/775" false
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "161111/78" "9999/0910" false
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "7/255" "7/255" false
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "4553/384" "4688/1386" false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "84453/384" "333/8" false
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "176/669" "467/7736" false
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "4853/3384" "4853/3384" false
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "47677/7736" "8468/6" false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "9999/01" "7/25" false
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "111/9" "3080/24" false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "6467/736" "9999/010" false
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "7/25" "4767/736" false
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "33467/76368" "3/8" false
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "9999/0910" "4677/7736" false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "11711/7" "44534/3844" false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "8/3" "468/6136" false
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "9999/01" "99999/010" false
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "3080/1" "380/241" false
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "4674/7436" "4637/77636" false
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "11/7" "711/77" false
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "2/3" "7/255" false
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "11/19" "380/241" false
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "34674/744346888" "3/88" false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "346874/744346888" "34674/7443646888" false
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "467/7636" "46367/77636" false
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "1857/7291" "1857/7291" false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "4767/736" "37/55" false
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "48468/66" "4453/3844" false
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "453/84" "8453/84" false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "7/255" "3080/204" false
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "8453/384" "34553/384" false
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "857/7291" "9231/739" false
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "857/8291" "857/8291" false
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "4553/384" "7/255" false
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "11/77" "9221/739" false
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "99999/010" "9999/010" false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "4688/1386" "13/77" false
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "453/884" "4533/884" false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "818757/291" "81857/291" false
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "46367/77636" "176/17" false
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "34553/384" "9999/910" false
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "7/2" "9943/29" false
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "11/199" "48468/66" false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "453/384" "233/52" false
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "4767/7736" "467/776" false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "3080/1" "43853/3384" false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "46744/744346" "4674/744346" false
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "467/77636" "48468/66" false
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "8857/291" "308435383/384" false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "467/77346" "9443/29" false
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "34674/744346888" "3/8" false
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "3/8" "33/8" false
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "857/5291" "3/8" false
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "921/739" "9443/29" false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "6467/7636" "111/9" false
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "46744/7436" "4674/7436" false
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "4674/7436" "8433/384" false
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "16/17" "3180/241" false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "1653/58" "459999/0108436" false
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "11/999" "453/3384" false
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "467/77636" "467/736" false
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "11/9" "5597/25757775" false
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "30802/24" "921/739" false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "11711/7" "4367/736" false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "3080/241" "11/9" false
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "176/17" "11/9" false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "308435383/384" "47677/7736" false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "233/25532" "233/25532" false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "233/552" "176/9" false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "176/6669" "453/384" false
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "3/24" "30802/24" false
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "176/17" "34674/7443646888" false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "6467/7366" "6467/736" false
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "23/521217" "37/5" false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "6467/736" "4674/744346" false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "11/17" "467/7736" false
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "11/7" "9943/29" false
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "467/766" "467/766" false
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "857/21" "857/21" false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "453/384" "1613/58" false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "8857/291" "921/739" false
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "1/3" "3/1" true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "1/99999" "99999/1" true
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "1/1" "1/1" true
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "1/10" "10/100" false
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "1/10" "100/10" true
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "1/1000000000" "999999999/1" false
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "999999999/1" "1/1000000000" false
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "999999/1" "1/999999" true
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "16311/9" "163/58" false
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "597/275" "23/52" false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "23/52" "7/25" false
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "943/29" "7/25" false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "711/7" "711/7" false
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "711/7" "11/9" false
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "16311/9" "163/558" false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "380/241" "943/29" false
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "23/5271" "921/739" false
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "16/117" "16/17" false
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "163/558" "163/558" false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "3280/241" "380/241" false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "163/58" "16/17" false
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "23/5" "7/25" false
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "9291/739" "857/291" false
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "99/100" "16311/9" false
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "943/29" "380/241" false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "711/7" "11/19" false
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "467/736" "163/558" false
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "11/7" "380/241" false
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "11/19" "921/739" false
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "380/241" "8/113" false
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "943/29" "943/29" false
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "8/113" "8/13" false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "597/275" "23/522" false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "857/291" "921/73" false
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "9176/9" "23/5" false
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "380/241" "943/9" false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "16/117" "163/558" false
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "8/113" "8/113" false
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "23/52" "99/100" false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "8/13" "7/25" false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "16311/9" "7/25" false
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "23/522" "23/522" false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "857/291" "943/29" false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "9291/739" "857/9291" false
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "16/17" "380/241" false
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "16/117" "16/117" false
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "3280/241" "380/2" false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "943/29" "9176/9" false
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "8/113" "38/113" false
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "3/8" "921/73" false
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "23/5" "857/291" false
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "857/291" "23/5" false
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "16/117" "23/5" false
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "943/9" "921/739" false
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "8/113" "380/241" false
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "380/2" "3280/241" false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "23/5" "23/5" false
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "921/73" "921/73" false
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "380/2" "921/73" false
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "8523/5922291" "8523/522291" false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "857/2991" "23/5" false
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "597/275" "7/25" false
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "16311/9" "9291/739" false
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "921/739" "99/100" false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "8/113" "38/13" false
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "8/113" "23/5" false
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "23/252" "99/100" false
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "163/558" "8523/5922291" false
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "8/13" "7/725" false
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "8523/5922291" "23/5922291" false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "380/2" "16311/9" false
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "3880/241" "380/241" false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "711/7" "380/241" false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "921/7939" "99/100" false
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "9291/739" "8577/291" false
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "16163/5588" "1683/58" false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "7/25" "16311/9" false
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "857/291" "9493/29" false
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "7/725" "7/725" false
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "921/7939" "8/113" false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "11/9" "7/725" false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "7/77225" "7/725" false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "8577/291" "8577/291" false
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "943/29" "11/19" false
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "11/7" "1683/58" false
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "176/9" "8523/522291" false
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "3803/2" "380/2" true
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "380/2" "8/113" false
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "23/252" "38/113" false
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "9176/9" "9176/9" false
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "11/9" "3880/241" false
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "16/17" "16/17" false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "597/275" "8523/522291" false
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "921/7939" "921/7939" false
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "16311/9" "467/736" false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "9176/9" "7/25" false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "857/291" "1683/58" false
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "23/5922291" "453/384" false
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "921/773" "921/73" false
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "597/275" "23/5" false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "9493/329" "11/19" false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "0380/241" "380/241" false
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "7/25" "8577/291" false
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "943/9" "16/17" false
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "2/252" "138/113" false
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "9493/29" "857/291" false
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "9176/9" "11/7" false
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "9176/79" "1683/58" false
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "7/25" "176/9" false
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "6116/17" "6116/17" false
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "921/73" "9217/73" false
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "921/7939" "921/773" false
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "3921/73" "3921/73" false
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "16311/9" "943/9" false
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "380/241" "380/24" false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "9176/79" "38/13" false
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "857/291" "9943/29" false
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "16/17" "16853/58" false
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "99/100" "99/100" false
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "943/29" "16853/58" false
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "857/2991" "857/2991" false
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "23/71" "11/119" false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "23/71" "16/17" false
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "23/25" "23/25" false
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "23/5" "380/2401" false
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "857/9291" "23/5" false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "1/9" "7/725" false
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "3880/241" "943/9" false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "3803/2" "23/52" false
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "4380/24" "380/24" false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "380/241" "9176/9" false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "4380/24" "3880/241" false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "7/725" "7/7275" false
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "8/113" "943/9" false
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "99/100" "999/100" false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "85233803/2291" "8523/522291" false
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "597/275" "8/113" false
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "857/29911" "857/2991" false
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "18/13" "7/725" false
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "943/9" "2/3" false
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "8577/29911" "857/2991" false
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "9493/29" "380/24" false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "9217/73" "380/2" false
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "857/291" "8523/5922291" false
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "999/100" "943/9" false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "11/9" "857/2991" false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "163/58" "921/73" false
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "380/2401" "38/13" false
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "921/7939" "23/25" false
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "37/55" "0380/241" false
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "16683/58" "1683/58" false
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "380/241" "8577/291" false
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "921/7939" "388/1313" false
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "163311/9" "943/9" false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "111/9" "2/252" false
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "857/291" "38/13" false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "597/275" "72/25" false
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "23/5922291" "8577/291" false
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "7/725" "23/25" false
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "16311/9" "138/113" false
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "8/13" "23/5" false
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "111/9" "380/241" false
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "99/100" "380/4241" false
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "1716/17" "176/117" false
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "943/9" "943/9" false
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "380/24" "380/241" false
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "921/3" "921/73" false
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "380/241" "111/9" false
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "03080/241" "99/100" false
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "116683/5817" "16853/58" false
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "2857/929" "857/929" false
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "976/79" "1683/58" false
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "857/929" "921/739" false
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "921/739" "7/25" false
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "16883/58" "1683/58" false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "163111/9" "163111/9" false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "23/5" "16/17" false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "16163/5588" "1683/588" false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "943/29" "16853/658" false
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "921/7939" "111/9" false
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "233/522" "23/522" false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "9291/739" "38/113" false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "857/2991" "99/100" false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "857/2591" "857/291" false
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "176/9" "3921/73" false
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "857/29911" "31683/5841" false
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "8523/522291" "8523/522291" false
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "597/27" "597/275" false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "163/9" "916311/9" false
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "388/1313" "38/113" false
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "176/117" "176/117" false
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "16883/58" "380/241" false
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "7/77225" "11/9" false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "176/9" "6176/9" false
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "380/241" "3/5" false
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "1/9" "11/119" false
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "9291/7399" "11/9" false
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "11/9" "8/13" false
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "380/241" "11/9" false
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "943/29" "97176/9" false
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "943/29" "7/7275" false
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "9493/29" "11/19" false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "380/4241" "111/9" false
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "16683/58" "943/2" false
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "8523/5922291" "1683/58" false
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "3803/2" "16/17" false
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "857/2991" "8/13" false
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "857/21" "3/13" false
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "380/24" "16/17" false
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "23/5922291" "23/252" false
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "991683/58" "921/7939" false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "921/799" "8/113" false
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "380/24" "11/19" false
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "991683/58" "380/2" false
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "857/291" "9211/739" false
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "1831/13" "7/725" false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "31683/5841" "31683/5841" false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "857/2991" "380/241" false
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "11/19" "11/19" false
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "16163/5588" "16163/5588" false
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "380/244" "380/24" false
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "711/7" "921/773" false
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "8523/522291" "943/9" false
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "163/558" "921/13" false
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "857/2291" "38/13" false
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "3921/73" "979176/9" false
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "9217/73" "380/41" false
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "380/244" "9176/9" false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "138/1113" "138/1183" false
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "597/2975" "380/241" false
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "23/25" "921/7939" false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "31683/58461" "31683/5841" false
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "8577/2921" "8577/291" false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "1/373" "9291/739" false
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "163/558" "163/5558" false
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "138/1183" "380/241" false
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "176/117" "3880/241" false
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "11/9" "999/100" false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "11/19" "31683/5841" false
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "31683/5841" "163/58" false
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "16853/658" "943/29" false
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "2/252" "31683/5841" false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "3/5" "7/25" false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "168553/658" "943/29" false
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "38800/241" "943/9" false
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "597/2975" "3880/241" false
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "916311/9" "3916311/9" false
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "8577/291" "85777/291" false
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "38/241" "3880/241" false
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "857/9291" "857/9291" false
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "467/736" "4674/736" false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "3380/41" "380/41" false
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "1/9" "1/9" false
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "857/291" "23/71" false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "3803/2" "138/1113" false
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "921/739" "921/13" false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "9999/9100" "999/100" false
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "85388/13131" "9211/739" false
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "23/522" "11/19" false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "6176/9" "11/9" false
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "9291/739" "16311/9" false
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "131683/584619" "16311/9" false
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "857/21" "921/73" false
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "7/725" "23/5922291" false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "8577/291" "111/9" false
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "380/24" "380/24" false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "85738/13291" "85738/13291" false
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "23/522" "4674/736" false
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "597/2975" "597/2975" false
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "138/113" "8/13" false
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "233/522" "8577/291" false
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "23/25" "380/4241" false
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "116853/58" "16853/58" false
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "1831/13" "99/100" false
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "921/7939" "921/13" false
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "168353/58" "16853/58" false
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "999/100" "4674/736" false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "23/5" "116853/58" false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "16853/58" "16853/58" false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "16683/58" "7/725" false
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "3803/2" "111/9" false
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "11/17" "380/241" false
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "9943/29" "138/113" false
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "16683/58" "9999/9100" false
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "163/5558" "16/17" false
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "138/113" "857/291" false
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "138/1183" "3804/241" false
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "7/725" "111/9" false
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "943/2" "857/2991" false
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "8/1813" "38/13" false
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "467/736" "857/21" false
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "711/7" "453/384" false
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "857/2991" "8523/522291" false
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "16311/19" "16311/9" false
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "921/7939" "11/119" false
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "16311/9" "9999/9100" false
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "380/241" "9423/29" false
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "11/77" "11/77" false
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "11/17" "7/725" false
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "1/373" "23/52" false
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "921/799" "921/799" false
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "921/7" "9217/7" false
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "7/225" "9493/29" false
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "921/7939" "03080/241" false
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "943/2" "1683/58" false
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "716/17" "16/17" false
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "163/558" "9493/29" false
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "921/79379" "921/7939" false
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "85777/291" "943/2" false
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "3/5" "4674/736" false
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "11/17" "11/17" false
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "9493/29" "9493/29" false
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "716/17" "3380/41" false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "168553/658" "168553/658" false
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "111/9" "2857/929" false
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "976/79" "976/79" false
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "1168531/58" "16853/58" false
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "597/2975" "138/1113" false
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "16/117" "16853/58" false
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "176/9" "380/4241" false
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "16311/9" "921/73" false
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "3921/73" "857/291" false
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "85388/13131" "9211/7" false
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "138/1113" "138/1113" false
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "3/8" "23/5271" false
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "99/100" "85388/13131" false
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "16883/58" "16883/58" false
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "857/91291" "23/5" false
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "7/5725" "7/725" false
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "23/711" "23/711" false
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "3803/2" "7/725" false
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "176/9" "16163/5588" false
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "921/799" "85738/13291" false
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "72/25" "7/25" false
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "921/79339" "921/739" false
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "233/522" "7/725" false
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "11/77" "3/13" false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "6176/9" "111/9" false
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "38/1813" "8/1813" false
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "81831/13" "99/100" false
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "8857/2991" "857/2991" false
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "23/5922291" "58577/291" false
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "11/119" "16853/58" false
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "11/77" "03080/241" false
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "46474/736" "4674/736" false
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "131683/584619" "43280/241" false
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "921/739" "163/558" false
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "3/13" "23/52" false
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "16163/51588" "16163/5588" false
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "16/17" "8523/5922291" false
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "233/25" "38/113" false
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "921/7939" "3380/41" false
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "7/5725" "8577/291" false
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "9999/9100" "7/25" false
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "3380/41" "8/113" false
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "857/9291" "3/13" false
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "3916311/9" "8/113" false
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "168553/658" "8523/522291" false
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "163311/9" "163311/9" false
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "188/13" "7/725" false
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "3803/2" "3803/2" false
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "163/58" "2/252" false
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "38/241" "380/244" false
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "1616816/178558" "467/736" false
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "6116/17" "16/117" false
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "23/25" "8577/291" false
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "23/5922291" "2/3" false
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "3804/241" "38404/241" false
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "11/119" "8523/5922291" false
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "16/17" "9291/739" false
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "16855/658" "168553/658" false
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "38404/241" "8/13" false
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "6116/17" "23/25" false
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "8527/929" "23/25" false
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "8577/29911" "8/113" false
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "1/99" "1/9" false
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "857/291" "9493/929" false
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "6176/9" "6176/9" false
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "16311/9" "16311/9" false
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "921/799" "31683/5841" false
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "1616816/178558" "176/9" false
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 "943/9" "467/736" false
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "94233/29" "94233/29" false
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 "99/100" "921/739" false
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 "3803/2" "23/71" false
    printfn "ok 1005 HEP_OK_TOKEN"
    check 1006 "380/44241" "176/9" false
    printfn "ok 1006 HEP_OK_TOKEN"
    check 1007 "7/5725" "380/2401" false
    printfn "ok 1007 HEP_OK_TOKEN"
    check 1008 "9176/9" "7/5" false
    printfn "ok 1008 HEP_OK_TOKEN"
    check 1009 "1168531/58" "857/2991" false
    printfn "ok 1009 HEP_OK_TOKEN"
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
