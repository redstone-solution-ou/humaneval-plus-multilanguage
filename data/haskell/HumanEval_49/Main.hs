module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> Int -> IO ()
check c n p expected = do
  let result = modp n p
  when (result /= expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 3 5 3
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 1101 101 2
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 0 101 1
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 3 11 8
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 100 101 1
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 30 5 4
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 31 5 3
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 5 17 15
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 10 23 12
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 20 37 33
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 50 79 73
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 100 89 2
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 200 113 16
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 7 3 2
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 12 7 1
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 50 23 18
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 101 103 52
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 20 20 16
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 37 37 2
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 200 112 32
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 19 19 2
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 3 3 2
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 200 200 176
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 79 79 2
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 17 20 12
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 100 20 16
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 100 3 1
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 6 6 4
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 23 200 8
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 78 79 1
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 6 78 64
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 5 5 2
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 6 19 7
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 5 6 2
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 7 78 50
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 113 112 32
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 3 20 8
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 6 20 4
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 7 101 27
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 101 101 2
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 7 6 2
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 5 200 32
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 17 21 11
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 21 5 2
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 10 10 4
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 20 21 4
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 20 17 16
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 17 100 72
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 19 2 0
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 99 20 8
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 17 17 2
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 7 7 2
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 79 3 2
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 6 10 4
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 99 98 36
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 78 100 44
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 79 112 16
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 112 101 56
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 112 20 16
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 19 6 2
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 8 78 22
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 79 200 88
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 112 113 1
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 10 88 56
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 112 112 16
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 12 101 56
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 8 200 56
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 80 50 26
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 113 113 2
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 20 19 4
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 50 20 4
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 12 4 0
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 202 200 104
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 19 200 88
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 98 4 0
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 19 50 38
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 113 100 92
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 8 100 56
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 200 8 0
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 17 78 32
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 37 80 32
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 88 21 16
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 202 202 4
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 10 17 4
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 19 5 3
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 19 4 0
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 36 200 136
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 101 200 152
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 112 114 16
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 88 97 36
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 17 5 2
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 200 37 33
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 100 18 16
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 88 20 16
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 20 103 36
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 6 21 1
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 7 20 8
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 19 18 2
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 21 103 72
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 80 37 34
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 21 102 32
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 36 7 1
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 100 100 76
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 20 99 67
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 36 101 78
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 80 5 1
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 36 78 40
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 234 101 70
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 50 17 4
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 4321 1009 861
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 100000 7 2
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 9876 54321 31228
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 1000000 999983 262144
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 999999 100019 54811
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 172870 530123 32374
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 1048576 523 308
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 523 1048576 0
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 233 101 35
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 172870 9876 2008
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 9875 54321 15614
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 172871 523 283
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 1009 17 2
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 172871 172871 2
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 999983 999983 2
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 233 233 2
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 101 54321 29066
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 999984 999984 903088
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 1000002 1000000 437504
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 50 9875 7499
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 172870 101 6
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 232 101 68
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 523 523 2
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 172871 172870 123188
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 7 999999 128
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 4321 4321 3499
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 54321 17 2
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 172872 172871 4
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 54321 54321 33053
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 233 530123 447752
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 4321 999999 2
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 235 234 128
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 1000002 1000001 421982
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 233 234 32
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 172870 172871 1
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 17 1009 911
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 1000003 1000003 2
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 1000003 17 8
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 999999 172871 94084
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 172870 172870 61594
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 999984 172871 110263
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 523 100000 28608
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 100019 172872 145184
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 9877 54321 8135
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 16 16 0
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 7 233 128
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 18 235 119
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 1000002 1000002 64
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 101 530123 163011
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 999984 101 31
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 172871 235 8
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 101 50 2
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 1000002 18 10
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 999984 999983 4
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 172869 172869 21761
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 524 523 4
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 233 172871 12294
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 1000000 172871 15297
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 999984 235 61
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 999999 999999 399680
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 101 1000000 410752
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 232 232 24
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 172871 172869 87044
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 9877 9877 4622
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 1000000 524 84
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 1000001 7 4
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 1048576 524 172
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 51 50 48
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 530123 530123 146627
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 9877 9875 7897
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 522 524 4
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 7 9877 128
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 9876 9876 4096
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 999984 999999 822277
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 530123 9877 6332
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 999984 999985 469736
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 1000003 523 432
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 172869 172871 86436
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 999984 999998 635826
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 4321 233 1
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 9877 9876 8192
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 999999 18 8
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 1000000 1000000 109376
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 172871 530123 64748
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 9874 9875 7159
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 523 99999 95825
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 1000003 54321 25463
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 9 1000001 512
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 172872 1009 1
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 54323 523 260
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 235 1009 278
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 522 999983 842301
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 233 9877 2314
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 1000000 999999 799360
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 9875 530123 444663
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 9877 54322 51398
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 231 231 134
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 18 9875 5394
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 172869 18 8
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 1000000 172870 143246
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 522 100000 14304
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 524 1009 225
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 530124 530123 293254
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 234 16 0
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 102 1000000 821504
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 51 1009 205
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 18 172869 89275
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 51 51 8
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 9875 172871 67654
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 1000003 1000002 128
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 523 524 8
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 17 172872 131072
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 523 1048577 8
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 522 17 4
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 99999 99999 86777
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 530122 231 37
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 234 999984 686224
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 8 9877 256
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 999983 999984 951536
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 9 101 7
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 7 999984 128
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 232 530122 170680
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 523 172869 119651
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 999999 19 18
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 9875 99999 31784
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 54320 54321 43687
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 233 999985 286997
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 522 9876 2680
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 4322 172869 148402
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 16 9875 6286
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 17 9877 2671
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 522 9877 1534
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 232 999984 421552
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 172870 9875 9674
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 9875 9875 4443
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 54322 7 2
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 172870 172869 43522
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 4320 1009 935
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 1000001 524 168
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 530122 19 16
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 54322 4321 2150
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 19 17 8
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 54323 530124 470600
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 233 9878 5002
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 54323 232 8
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 172869 4322 1960
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 4320 999984 337744
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 9878 9875 5919
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 52 51 16
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 1000001 1000000 218752
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 1048577 1000001 600001
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 54322 1000000 106304
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 530122 530123 338375
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 8 530122 256
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 7 1000001 128
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 100019 172871 144745
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 9876 523 444
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 1048576 1009 993
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 4322 530123 229673
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 6 100000 64
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 172871 18 14
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 232 522 430
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 1000000 18 16
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 9877 9878 9302
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 524 51 16
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 1009 233 142
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 172872 1010 226
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 6 530123 64
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 1009 234 2
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 523 172870 828
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 18 524 144
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 530123 1009 692
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 100019 100019 2
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 9875 524 348
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 1048576 4322 44
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 9874 999983 711984
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 530124 9875 3091
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 54320 101 95
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 172870 1048577 1047553
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 1048577 54322 52340
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 1000001 999984 444272
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 19 9 2
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 233 100 92
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 1000001 1000001 210991
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 9878 9877 9244
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 234 235 204
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 1048576 100019 32370
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 19 1000001 524288
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 9874 9874 4
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 19 10 8
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 54320 1010 196
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 1000000 9877 443
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 234 1000001 295394
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 1000000 999984 722128
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 232 172872 105352
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 1000000 4320 3616
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 19 524 288
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 172871 1009 505
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 1000002 1000003 1
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 235 100000 94368
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 4320 4320 1216
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 8 232 24
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 523 999985 857523
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 100019 530122 323788
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 19 235 3
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 1009 1009 2
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 101 1009 328
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 54321 100 52
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 236 236 16
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 1000001 530123 350858
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 172871 6 2
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 4322 1010 784
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 172872 172872 151264
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 9876 18 10
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 235 236 8
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 50 523 10
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 9876 999983 847970
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 172873 172872 129656
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 234 233 4
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 19 100 88
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 18 18 10
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 172870 172868 52564
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 172873 1009 2
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 1048577 4322 88
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 19 9875 913
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 522 522 100
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 999983 530123 72289
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 530123 524 504
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 999998 999999 199840
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 523 17 8
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 18 1000001 262144
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 172868 235 1
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 1000002 530122 284714
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 172869 232 40
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 4320 233 117
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 7 999983 128
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 172869 9875 4837
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 18 523 121
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 101 999999 598721
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 8 54321 256
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 9875 1048577 1015809
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 172869 172870 117232
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 9877 233 126
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 10 999983 1024
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 525 9877 2395
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 9878 9874 64
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 99999 9877 995
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 4321 999985 870032
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 52 172872 57472
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 17 172873 131072
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 999984 530122 60602
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 1009 4320 2432
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 999985 999983 8
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 530122 100019 63375
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 999998 18 4
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 172872 530122 399484
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 522 9875 7804
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 1000000 54322 45474
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 172871 172872 75632
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 1009 235 147
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 99999 523 3
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 99999 1048576 0
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 19 4322 1326
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 1000000 525 226
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 4319 4320 608
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 525 17 15
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 530124 999997 579114
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 522 54322 19786
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 54323 9877 3714
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 522 530124 295660
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 9875 530124 484964
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 523 18 2
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 172868 172868 142792
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 54323 231 74
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 100000 100000 9376
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 999984 7 1
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 172873 19 2
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 9876 9877 2311
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 172871 999983 589981
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 18 19 1
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 233 236 120
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 4320 50 26
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 234 9878 126
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 999985 172871 47655
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 1048576 1048576 0
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 102 54322 23040
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 999997 100019 88717
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 4318 4320 2464
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 238 236 64
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 101 52 32
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 4322 1009 713
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 999997 18 2
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 999985 8 0
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 1048577 49 32
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 19 102 8
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 4323 999985 480173
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 1011 1010 28
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 999984 18 10
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 1048576 1048575 65536
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 231 530122 85340
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 172868 172869 97315
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 4323 4320 1088
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 8 999999 256
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 999998 999998 394018
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 9877 4320 3872
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 54322 54322 17956
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 525 525 407
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 525 524 32
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 100019 232 8
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 102 9876 7708
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 233 102 2
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 9877 999998 598552
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 4321 1000001 193504
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 9877 999983 695957
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 522 100001 39934
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 525 54323 14199
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 16 20 16
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 10 236 80
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 4318 19 5
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 7 232 128
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 999984 232 168
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 9875 9877 6094
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 100000 236 20
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 100018 100019 1
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 1000002 54322 18930
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 172869 172868 112716
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 100018 172873 151950
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 999985 52 28
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 99 54321 34427
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 9878 17 13
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 20 18 4
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 233 172872 37832
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 1048577 1048577 131072
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 236 102 16
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 16 6 4
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 1000002 999984 888544
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 1000002 100000 37504
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 999983 172870 136558
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 9878 9878 8726
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 232 17 1
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 1011 1009 8
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 234 530124 6028
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 238 99 25
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 530122 530122 193438
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 100000 172871 3224
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 999997 16 0
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 999985 172872 137720
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 100018 100018 6970
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 530124 530124 440812
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 9 4322 512
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 999997 17 15
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 231 523 370
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 16 999997 65536
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 9875 52 20
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 1011 9878 2686
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 172870 100000 15424
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 102 4321 709
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 100019 530123 206135
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 999983 9875 783
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 530123 521 476
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 18 20 4
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 1008 1009 1
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 1000002 525 379
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 530123 530124 485468
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 172870 9878 4170
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 100000 6 4
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 524 524 16
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 52 1000001 775373
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 172873 236 220
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 10 234 88
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 236 172874 17000
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 10 1000001 1024
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 9875 9876 2048
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 1009 18 2
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 19 1048577 524288
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 999984 1009 404
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 9875 9874 8
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 18 231 190
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 172873 1048576 0
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 999983 172871 141567
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 4322 1048576 0
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 99999 9878 5176
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 233 232 48
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 4322 172870 164844
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 19 1000002 524288
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 54319 54320 51088
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 7 8 0
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 999985 999986 554894
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 100000 9 7
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 50 50 24
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 530121 530122 361780
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 1010 100018 93142
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 238 238 30
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 999984 100001 94583
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 172871 1010 618
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 100000 524 324
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 1008 18 10
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 524 18 4
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 9 530122 512
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 16 82 18
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 1009 16 0
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 52 522 484
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 100001 172871 6448
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 54323 530123 217500
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 172873 172873 131072
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 100018 233 204
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 530122 7 2
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 4321 4319 1129
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 52 17 16
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 1000001 999998 152150
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 100001 100001 2048
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 231 1000003 244291
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 100 1011 832
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 100000 999985 942811
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 524 999999 321304
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 54321 172871 70372
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 18 999984 262144
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 9 9 8
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 54322 172873 125549
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 172869 100001 37802
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 235 9878 252
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 237 236 32
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 999986 9875 6264
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 77 1010 162
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 172871 999999 227273
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 232 4322 2808
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 17 4320 1472
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 18 1009 813
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 172873 172874 51014
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 172871 524 224
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 100001 1048576 0
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 100 16 0
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 19 999986 524288
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 525 523 8
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 54318 172873 126697
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 1000003 530122 39306
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 1009 9 2
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 77 172871 120876
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 1008 234 118
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 9 521 512
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 9874 530124 507544
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 52 1000002 189256
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 9875 54319 19299
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 234 54320 7904
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 54323 522 356
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 100 999984 493216
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 9877 530124 349484
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 100 999997 646266
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 231 8 0
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 524 17 16
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 54320 54322 31650
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 4320 523 81
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 1000000 999986 21154
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 51 1011 512
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 4322 100019 30896
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 18 9874 5420
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 522 521 4
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 1000002 4323 598
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 54323 54322 35912
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 52 52 16
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 172870 1000004 8576
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 16 1009 960
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 82 82 4
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 999998 524 152
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 9874 54321 7807
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 231 54322 35580
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 4318 54321 38119
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 100018 999986 82976
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 4322 232 96
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 1000002 172872 114472
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 4322 4322 4
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 999986 1048576 0
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 54318 231 190
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 234 524 220
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 54318 4319 491
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 8 8 0
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 530122 9877 3166
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 521 233 117
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 172869 54321 11051
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 1000004 1000001 687927
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 999983 530122 295362
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 54322 54319 16
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 8 172869 256
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 530121 530121 287684
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 51 54319 8727
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 1011 1048576 0
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 4319 9875 8163
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 172870 4323 1684
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 17 530124 131072
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 1048576 1048577 65536
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 1048578 1048577 262144
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 172872 18 10
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 172873 999997 847027
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 100001 4322 1676
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 100018 1008 16
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 0 1 0
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 1 1 0
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 0 2 1
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 1 2 0
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 2 2 0
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 99 2 0
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 100 2 0
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 2 1 0
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 0 100 1
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 50 1000000 842624
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 99999 100000 54688
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 234 523 345
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 999999 1048576 0
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 530123 234 176
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 99997 100000 88672
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 99997 9877 2718
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 99997 9878 1294
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 99997 99997 82968
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 999999 999983 131072
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 1048577 172870 70352
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 99999 100019 17558
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 234 100 84
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 101 523 200
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 99998 99997 65939
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 7 100 28
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 17 234 32
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 54321 172870 147012
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 999983 99997 73621
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 17 999984 131072
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 9876 54322 52860
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 530124 234 118
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 50 100019 97608
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 99997 523 393
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 17 99997 31075
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 99999 100020 84728
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 999982 999982 11412
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 100 7 2
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 100000 9876 1696
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 54322 100 4
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 16 999984 65536
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 1000000 1000001 605496
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 99 7 1
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 999998 100019 77415
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 530124 235 6
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 234 234 64
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 9878 1048576 0
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 530124 9878 7276
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 7 234 128
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 98 99 58
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 530123 54321 22604
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 100 99 34
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 1000000 234 16
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 16 523 161
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 4321 99997 60213
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 1048576 530123 3903
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 999985 999984 806192
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 172870 999998 425228
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 101 530122 166814
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 999982 524 208
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 999983 524 416
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 99 101 51
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 999998 9878 2896
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 530123 235 3
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 1048576 999982 374496
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 530123 99997 61421
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 8 7 4
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 54322 530125 496429
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 999982 4321 2768
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 76 100000 19136
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 7 523 128
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 99999 16 0
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 54322 234 88
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 999982 999983 1
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 101 100 52
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 530122 524 252
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 1048575 46 24
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 99999 15 8
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 999998 76 28
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 99 100 88
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 9876 1010 586
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 99998 100000 77344
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 101 99998 56946
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 999981 4321 1384
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 1000000 233 71
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 9877 1048576 0
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 100020 9878 3576
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 17 1000000 131072
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 523 522 200
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 100 9876 4396
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 54322 99997 68367
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 999981 1048577 1048575
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 54322 54321 11785
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 100000 233 23
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 4321 999983 879703
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 1048575 99 98
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 98 101 76
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 530123 99996 2048
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 98 98 18
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 999981 4320 512
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 523 99997 44823
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 1048579 1048577 524288
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 99996 99997 41484
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 522 523 1
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 15 54321 32768
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 98 1048577 262144
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 17 999999 131072
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 522 1000000 114304
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 54321 1000000 553152
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 999999 100020 80408
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 99 999981 27431
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 233 54322 33676
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 530124 99997 22845
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 9876 522 226
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 999998 530122 514784
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 100019 4321 2473
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 99996 9877 1359
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 999985 999985 939472
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 100020 54322 42900
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 16 9878 6268
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 1048576 234 16
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 235 999998 34814
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 530123 100 8
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 234 999999 898507
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 9876 1048577 983041
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 235 46 16
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 15 9878 3134
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 15 523 342
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 999999 100018 56028
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 523 99 74
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 100020 99 1
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 97 172870 156742
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 235 999999 797015
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 101 234 32
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 8 99 58
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 1048575 1048575 32768
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 530122 99996 1024
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 999999 4321 3173
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 100 999981 54862
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 76 76 16
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 99997 98 72
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 1048576 9876 3376
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 521 1000000 57152
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 999999 234 8
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 530124 530125 334716
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 54321 4320 3392
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 1048574 172870 8794
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 1048578 1048576 0
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 530124 1048575 16
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 1048576 7 2
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 1048576 9877 1990
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 9879 9878 7574
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 99998 530122 371226
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 9876 524 172
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 524 172870 1656
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 4320 99997 80105
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 233 1000000 598592
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 16 1048576 65536
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 54322 1048576 0
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 98 97 4
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 9878 530123 376566
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 523 54321 53753
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 7 172870 128
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 99998 1048576 0
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 4320 99999 1
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 1011 99997 46121
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 46 235 189
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 999983 99999 90167
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 999998 172870 165464
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 1000000 999982 641166
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 100020 50 26
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 100020 1048576 0
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 101 99997 42062
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 530125 999982 571348
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 1048575 100001 88395
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 4321 1011 158
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 9878 521 391
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 1011 1011 8
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 54322 99998 73806
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 1010 1010 14
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 1048576 522 16
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 530122 99995 88874
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 1000000 100020 60796
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 97 98 58
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 172871 9878 8340
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 101 9878 7086
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 9876 1048575 65536
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 9876 530125 357261
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 54321 100001 19637
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 999999 530122 499446
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 234 999998 517406
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 99997 530125 63172
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 235 99997 71157
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 234 530125 308309
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 15 101 44
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 530122 522 196
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 1000001 172872 143672
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 54322 999984 85936
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 530125 54321 36095
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 530122 100 4
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 88 88 80
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 99999 999983 302459
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 1048577 9878 8730
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 530124 99999 81073
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 16 1048577 65536
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 172870 100019 28531
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 1048576 99995 65536
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 1000001 234 32
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 17 999985 131072
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 99999 4321 2454
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 233 99996 20000
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 1048577 9877 3980
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 100021 100021 6470
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 97 9878 7234
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 100021 54322 31478
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 100021 99996 30968
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 7 54321 128
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 530122 9878 6758
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 521 17 2
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 100019 1048578 8
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 1048574 1048574 4
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 235 1000000 394368
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 521 521 2
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 1010 8 0
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 530122 172871 41529
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 1000000 15 1
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 1048581 1048580 512
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 235 8 0
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 97 76 52
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 99998 172872 66784
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 4319 99999 50000
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 9878 54321 16270
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 46 1048575 64
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 98 999981 513706
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 98 100018 43990
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 99996 100000 94336
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 235 521 10
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 100020 100020 64276
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 17 1048578 131072
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 99998 99998 4
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 530124 100000 13216
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 523 1048575 8
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 522 999985 928754
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 14 15 4
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 999986 999983 16
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 99997 97 44
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 233 523 434
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 999985 1048574 32768
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 99995 99998 25000
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 100000 100001 1024
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 1048578 1048578 64
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 99999 1048578 1048574
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 1048574 100020 42064
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 99997 1048576 0
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 1048576 100001 76789
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 4321 99999 2
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 99996 99996 40
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 17 99998 31074
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 234 530123 365381
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 530122 1048576 0
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 1048577 1048576 0
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 97 99996 8972
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 522 54321 54037
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 9879 1048580 32768
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 4320 100000 76576
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 999983 100000 81408
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 9876 77 64
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 101 99 68
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 98 4321 3015
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 98 9876 3568
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 1048574 999998 32008
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 235 99999 23420
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 16 9879 6262
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 99998 234 4
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 100018 100000 62144
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 17 99999 31073
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 15 50 18
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 99999 99998 8
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 530122 530121 45247
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 172872 4321 2640
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 100019 100020 82148
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 235 235 173
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 49 50 12
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 100000 14 2
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 99996 16 0
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 999984 100019 19558
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 233 524 372
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 76 523 144
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 100021 530122 234908
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 99 99997 60514
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 100020 100021 3235
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 1048580 99995 48626
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 523 999983 684619
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 54321 233 16
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 1010 101 14
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 234 232 96
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 100018 232 120
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 100 98 72
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 100 99998 78472
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 100020 9879 9868
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 100020 1048577 1048576
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 76 9878 438
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 77 9876 380
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 76 99999 93580
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 50 49 11
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 99996 999999 49960
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 100020 1048578 16
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 1048576 999983 496454
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 99999 102 26
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 4321 530123 379898
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 1048577 1048578 32
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 46 530122 17144
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 1048574 100019 58102
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 530125 99 65
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 999999 1000000 554688
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 1010 999986 572628
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 235 530123 200639
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 999981 54322 26008
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 9879 9880 3128
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 88 89 1
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 1000000 54321 9973
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 999981 999981 512
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 4319 999982 3976
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 76 530125 397136
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 1048575 1048576 0
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 47 47 2
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 101 102 32
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 1048579 100 88
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 530122 101 77
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 100002 100001 4096
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 9876 4319 1527
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 1011 521 196
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 54321 54322 8978
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 7 100017 128
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 4320 9876 1252
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 99999 9876 848
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 97 97 2
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 99999 1048579 481790
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 9880 100000 14176
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 999985 522 452
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 54320 54320 47856
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 234 97 47
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 76 234 16
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 89 89 2
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 7 97 31
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 99996 172870 31876
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 9879 999999 760040
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 1048575 999985 926108
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 999984 99999 80335
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 15 1000001 32768
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 530122 100021 90415
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 17 523 322
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 9876 999981 444943
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 530122 523 376
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 999985 98 30
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 98 530124 384556
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 999986 999982 182592
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 46 46 4
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 1048580 1048580 256
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 16 524 36
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 101 7 4
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 530125 47 12
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 999999 999984 861056
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 100 100018 75942
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 1048574 88 16
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 54320 1048578 262144
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 1012 1011 16
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 9878 7 4
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 14 54321 16384
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 172871 100019 57062
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 96 172870 164806
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 4318 1048576 0
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 89 100000 62112
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 530122 999983 528756
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 1048575 99997 61739
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 235 530125 86493
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 8 236 20
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 999981 172870 163792
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 89 54322 18676
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 530125 530124 351500
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 47 89 8
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 100002 999998 346584
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 1048581 46 18
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 76 530123 203476
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 1048576 521 228
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 7 9880 128
  putStrLn "ok 988 HEP_OK_TOKEN"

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
