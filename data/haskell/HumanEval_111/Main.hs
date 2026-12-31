module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)
import qualified Data.Map.Strict as Map

check :: Int -> String -> Map.Map String Int -> IO ()
check c test expected = do
  let result = histogram test
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "a b b a" (Map.fromList [("a", 2), ("b", 2)])
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "a b c a b" (Map.fromList [("a", 2), ("b", 2)])
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "a b c d g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("g", 1)])
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "r t g" (Map.fromList [("r", 1), ("t", 1), ("g", 1)])
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "b b b b a" (Map.fromList [("b", 4)])
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "" (Map.fromList [])
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "a" (Map.fromList [("a", 1)])
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "x y z x y z x" (Map.fromList [("x", 3)])
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "c a r s" (Map.fromList [("c", 1), ("a", 1), ("r", 1), ("s", 1)])
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "h e l l o" (Map.fromList [("l", 2)])
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "a b b b b b" (Map.fromList [("b", 5)])
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "p u z z l e" (Map.fromList [("z", 2)])
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "a a a a a a a b b b b b b b" (Map.fromList [("a", 7), ("b", 7)])
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "c c c c b b b a a a" (Map.fromList [("c", 4)])
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "p p p r r r" (Map.fromList [("p", 3), ("r", 3)])
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "a b c d e f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "h i j j k l m m m n o o o o p" (Map.fromList [("o", 4)])
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "a b b  b b b" (Map.fromList [("b", 5)])
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "h i j j k l m m m p" (Map.fromList [("m", 3)])
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "a a a a a a a b b b b b b" (Map.fromList [("a", 7)])
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "a b h i j j k l m m m n o o o o p" (Map.fromList [("o", 4)])
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "h i j j k l m m m n o o o o  p" (Map.fromList [("o", 4)])
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "a b b  b b  b" (Map.fromList [("b", 5)])
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "h i j j  k l m m m n o o o o  p" (Map.fromList [("o", 4)])
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "a b c  d e f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "p  l  e" (Map.fromList [("p", 1), ("l", 1), ("e", 1)])
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "h i j j   k l  m m m n o o o o  p" (Map.fromList [("o", 4)])
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "p u z l e" (Map.fromList [("p", 1), ("u", 1), ("z", 1), ("l", 1), ("e", 1)])
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 " p p p r r r" (Map.fromList [("p", 3), ("r", 3)])
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 " p p p  r r r" (Map.fromList [("p", 3), ("r", 3)])
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "a a a a a a a b b  b b b b" (Map.fromList [("a", 7)])
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "p l  e" (Map.fromList [("p", 1), ("l", 1), ("e", 1)])
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "h i j j   k l  m  o o  p" (Map.fromList [("j", 2), ("o", 2)])
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 " p r" (Map.fromList [("p", 1), ("r", 1)])
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "a b b b b b  b" (Map.fromList [("b", 6)])
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 " p " (Map.fromList [("p", 1)])
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "a b c  d  e f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "a b b b b" (Map.fromList [("b", 4)])
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "h i j m m m p" (Map.fromList [("m", 3)])
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "h i j j   k l  m  p" (Map.fromList [("j", 2)])
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "h  i j j   k l  m  o o  " (Map.fromList [("j", 2), ("o", 2)])
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "h i j j    k l  m   p" (Map.fromList [("j", 2)])
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "a a a a a a a b b  b" (Map.fromList [("a", 7)])
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "a b b  b b   b" (Map.fromList [("b", 5)])
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 " p  " (Map.fromList [("p", 1)])
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "  p p r r r" (Map.fromList [("r", 3)])
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "h  i j j   k l  m  o  " (Map.fromList [("j", 2)])
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "h i j j k l m m m n  o o o o  p" (Map.fromList [("o", 4)])
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "h  i j j k l  m  o  " (Map.fromList [("j", 2)])
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "h i j j   k l  m  o p" (Map.fromList [("j", 2)])
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "x y z x y  z x" (Map.fromList [("x", 3)])
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 " p h  i j j k l  m  o  " (Map.fromList [("j", 2)])
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "h  i j j   k l  m  o   " (Map.fromList [("j", 2)])
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "a b c  e f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("e", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "c c c c b b b a  a a" (Map.fromList [("c", 4)])
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "p u z z  l e" (Map.fromList [("z", 2)])
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "h i j j k l m m m n o  o o o  p" (Map.fromList [("o", 4)])
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "a b c d e  p  f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("p", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "a b h i j j m m m n o o o o p" (Map.fromList [("o", 4)])
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "x y z x y  z x " (Map.fromList [("x", 3)])
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "h i j j k l m m m n o o p" (Map.fromList [("m", 3)])
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "a b  b b b b" (Map.fromList [("b", 5)])
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "h   i j j   k l  m  o   " (Map.fromList [("j", 2)])
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "p  l h i j j k l m m m p e" (Map.fromList [("m", 3)])
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "a b b  b b b  b" (Map.fromList [("b", 6)])
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "h e" (Map.fromList [("h", 1), ("e", 1)])
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "h i j j k l m m m n o  o o   p" (Map.fromList [("m", 3), ("o", 3)])
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "p  l h i j j k l m  e" (Map.fromList [("l", 2), ("j", 2)])
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 " p p p r r r p " (Map.fromList [("p", 4)])
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "  p p  r r r" (Map.fromList [("r", 3)])
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "a b c h  i j j k l  m  o  d e  p  f g" (Map.fromList [("j", 2)])
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "p u z z  e" (Map.fromList [("z", 2)])
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "p  u z z  e" (Map.fromList [("z", 2)])
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "p u z z  l  e" (Map.fromList [("z", 2)])
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "  p  " (Map.fromList [("p", 1)])
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "  s" (Map.fromList [("s", 1)])
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "h i j j k  h i j j   k l  m  o o  p p p p r r r m m n o o o o  p" (Map.fromList [("o", 6)])
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "h  i j m m m p" (Map.fromList [("m", 3)])
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "p  l h i j j k  l m  e" (Map.fromList [("l", 2), ("j", 2)])
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "  p p r h i j j k l m m m n  o o o o  p r" (Map.fromList [("o", 4)])
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 " p" (Map.fromList [("p", 1)])
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 " a b b  b b   b" (Map.fromList [("b", 5)])
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 " a b b  b b    b" (Map.fromList [("b", 5)])
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 " a  b b  b b   b" (Map.fromList [("b", 5)])
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "h  i j  p p r r r j   k l  m" (Map.fromList [("r", 3)])
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "c c c c b b a a" (Map.fromList [("c", 4)])
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 " p p p r  r r" (Map.fromList [("p", 3), ("r", 3)])
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 " r" (Map.fromList [("r", 1)])
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "a b b  b" (Map.fromList [("b", 3)])
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "h  i  j m m m" (Map.fromList [("m", 3)])
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "h  i j j k l   m  o  " (Map.fromList [("j", 2)])
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "h i j j k  h i j j   k l  m  o o  p p p p r r r m m n  o o o o  p" (Map.fromList [("o", 6)])
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "a a a a a a a b b b  b" (Map.fromList [("a", 7)])
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "  p p p  r r r " (Map.fromList [("p", 3), ("r", 3)])
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "p  l  h i j j k l m  e" (Map.fromList [("l", 2), ("j", 2)])
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "p  p p r h i j j  p p p r r r p k l m m m n  o o o o  p r  u z z  e" (Map.fromList [("p", 8)])
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "a  b c d e f g" (Map.fromList [("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("f", 1), ("g", 1)])
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "  p" (Map.fromList [("p", 1)])
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "   p  " (Map.fromList [("p", 1)])
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "a a p h  i j j k l  m  o   a a a a a b b b b b b" (Map.fromList [("a", 7)])
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "a  a a a a a a b b  b b b b" (Map.fromList [("a", 7)])
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "  p   p " (Map.fromList [("p", 2)])
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "p   l  e" (Map.fromList [("p", 1), ("l", 1), ("e", 1)])
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "h  i p p r h  i j j   k l  m  o o   r r j   k l  m" (Map.fromList [("r", 3), ("j", 3)])
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "c a a a a b b d d d d f f f g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "p p q q q r r r s s s t t t u u u v v w w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "l m m m m m m m m n n n n n n n n n n n n n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "     a a a a b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "x y z x y z x y z x y z x y z x y z x y z x y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("a", 3), ("b", 3), ("c", 3), ("d", 3), ("e", 3), ("f", 3), ("g", 3)])
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "h" (Map.fromList [("h", 1)])
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "l" (Map.fromList [("l", 1)])
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "d" (Map.fromList [("d", 1)])
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "u" (Map.fromList [("u", 1)])
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "b" (Map.fromList [("b", 1)])
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "p" (Map.fromList [("p", 1)])
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "z" (Map.fromList [("z", 1)])
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s      a a a a b b d d d d f f f g h i  s s s s s t t t t t t t t u v w" (Map.fromList [("d", 8), ("t", 8)])
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "g" (Map.fromList [("g", 1)])
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "s" (Map.fromList [("s", 1)])
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v  w" (Map.fromList [("t", 8)])
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "c" (Map.fromList [("c", 1)])
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t  t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "n" (Map.fromList [("n", 1)])
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "v" (Map.fromList [("v", 1)])
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "x y z x y z  x y z x y z x y z x y z x y z x y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "f" (Map.fromList [("f", 1)])
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y     a a a a b b d d d d f f f g h i   y y y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "i" (Map.fromList [("i", 1)])
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v  w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "    x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "t" (Map.fromList [("t", 1)])
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "    a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "o" (Map.fromList [("o", 1)])
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "m" (Map.fromList [("m", 1)])
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6)])
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "x y z x y z  x y z x y z x y z x y z x y z x y z  x" (Map.fromList [("x", 9)])
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "     a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "w" (Map.fromList [("w", 1)])
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "x" (Map.fromList [("x", 1)])
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "r" (Map.fromList [("r", 1)])
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "j" (Map.fromList [("j", 1)])
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 10)])
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v s x x x x y     a a a a b b d d d d f f f g h i   y y y y z z z z z" (Map.fromList [("s", 7)])
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "e" (Map.fromList [("e", 1)])
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k  l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "l     a a a a b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "x y z x y z  x y z x y z x y z z x y z x y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "    x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "x y a a  a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "  l  a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 13)])
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "x y z x y z x y z x y z x y  z x y z x y z x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "     a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z   x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 14)])
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "x y z x y z  x y x y z x" (Map.fromList [("x", 5)])
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 13)])
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "    x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r  s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "l m m m m m m m m n n n n n n n n n n n n n  p p q q r r s" (Map.fromList [("n", 13)])
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "     a b    s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "k" (Map.fromList [("k", 1)])
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "    x      a b c d e f   a g g h h h h i    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 14)])
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "l     a a a a b b d  d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x  z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6)])
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "l     a a a a b b d  d d d f f f g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 14)])
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "y" (Map.fromList [("y", 1)])
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  " (Map.fromList [("s", 13)])
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "x y z x y z  x y z x y z x y z x y z  x" (Map.fromList [("x", 7)])
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  " (Map.fromList [("s", 13)])
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "l a b b d  d d d f f f g h i" (Map.fromList [("d", 4)])
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "x y z x y z  x y z x y z x y z x y z e y z  x" (Map.fromList [("x", 7), ("y", 7), ("z", 7)])
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t" (Map.fromList [("s", 7)])
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "x y z x y z  x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x" (Map.fromList [("x", 10), ("y", 10), ("z", 10)])
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "x x y y z z" (Map.fromList [("x", 2), ("y", 2), ("z", 2)])
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "     a a a a b b d d d d f f f g  h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y s s t t t t t" (Map.fromList [("t", 11)])
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "x y z x  z x y z x y z x" (Map.fromList [("x", 5)])
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "l     a a a a  b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f  x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 28)])
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "x y a a a b b d d  d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s  s s s t t t   t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "p p q q q r r r s s s t t t  u u u v v w w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6)])
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "x y z x y z  x y z x y z x y z z x y z x  y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a g  g h    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 21)])
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y     a a a a b b d d d d f f f g h i  p y y y y z z z z z" (Map.fromList [("p", 7)])
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "x y z x y z  x y z  x y z x y z z x y z x  y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "    x      a b c d e f   a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 16)])
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "x y z x y z  x y z x y z x  y z z x y z x y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "x y a a a b b d d  d d f f f g l m n o p q r r r s s s s  s s s t t t   t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v w" (Map.fromList [("t", 16)])
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "    x      a b c d e f   a g   g h l     a a a a  b b d d d d f f f g h i  h h h i j j j k k k k l l l l m n o p q r r r  s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "x y a a a b b d d d d f f f g h i i i i  i j j j j k k k k l l l l m t t t u v w" (Map.fromList [("i", 5)])
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "c a a a a i" (Map.fromList [("a", 4)])
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("t", 27)])
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "    x      a b c d e f    a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "c a a a  a i" (Map.fromList [("a", 4)])
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "x y z x y z  x y z x y z x  y z x" (Map.fromList [("x", 6)])
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "x y z x y z x y z x y z x y z x  z x y z x y z x z x y z x y z x y z x" (Map.fromList [("x", 13)])
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "l    a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "     a b   k k l l t t t t t t u v w    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  x y z" (Map.fromList [("t", 17)])
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 13)])
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "     a b    k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "x y z x y z x y     a b   k k l l t t t t t t u v w x y z z x y z x y z x y z x y z x y z x" (Map.fromList [("x", 10)])
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 25)])
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "l     a a a  a b b  f f g h i  " (Map.fromList [("a", 4)])
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "x y z x y z  x y z x y z x y z x y z e y z  " (Map.fromList [("y", 7), ("z", 7)])
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "c a a a  a i    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "x y z x y z x y z x y z z x y z x y z x y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "l     f f f g h i  " (Map.fromList [("f", 3)])
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "x y z x y z  x y z x y z x y z z x y z x  y z  x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "o o o o o o p p p p p p q q q q q q r r r r r    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z" (Map.fromList [("s", 31)])
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s s t t t t t t t t u v w" (Map.fromList [("t", 14)])
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "     a b   k k l l t t t t l     a a a a  b   b d d d d f f f g h i  t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "x y z x y z x y     a b   k k l l t  t t t t t u v w x y z z x y z x y z x y z x y z x y z x" (Map.fromList [("x", 10)])
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x" (Map.fromList [("x", 10), ("y", 10), ("z", 10)])
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "    o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a a a a b b d d d d f f f g  h i  " (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6)])
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t    t t t t t u v  w" (Map.fromList [("t", 8)])
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h  j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("s", 16)])
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v  w" (Map.fromList [("s", 14)])
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "l      a a a  a b b  f f g h i  " (Map.fromList [("a", 4)])
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "c a a a a b b d f g h i" (Map.fromList [("a", 4)])
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t     a b   k k l l t t t t l     a a a a  b   b d d d d f f f g h i  t t u v w x y z t  t t t u v w x y z" (Map.fromList [("t", 14)])
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "l     a a a  a b b  f f g  i  " (Map.fromList [("a", 4)])
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 20)])
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a     x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  a a b b d d d d f f f g h i  " (Map.fromList [("s", 26)])
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "l     a a a  a b b d  d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "    x      a b c d e f  o o o o o o p p p p p p  q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("t", 27)])
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "l     a a a  a b b  f f g  i " (Map.fromList [("a", 4)])
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("s", 14)])
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 25)])
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "      a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 6)])
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t u v w" (Map.fromList [("s", 7), ("t", 7)])
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s  s s s t t t t t" (Map.fromList [("t", 27)])
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "    a b   k k l l l l m n o p q r r r  s s s s s s s  t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "l      a a a  a b b d  d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "    x      a b c d e f   a g g h h h h  i    a b        s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("t", 13)])
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x s s s s s s t t t   t t t t t u v  w" (Map.fromList [("a", 11)])
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t" (Map.fromList [("s", 20)])
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "x y a a a b b d d d d f f f g h i i i i i  j j j  j k s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t" (Map.fromList [("s", 19), ("t", 19)])
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "x y a a a b b d d d d f f f g h  i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t" (Map.fromList [("s", 20)])
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s    x      a b c d e f   a g g h h h h i j j j k k k k l l l l     a a a  a b b  f f g  i  l m n o p q r r r s s s s s s s t t t  t s s s t t t t t t u u u u u u v v v l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 20)])
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "x y z x y z x  y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "x y a a a b b d d d d  f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v  w" (Map.fromList [("t", 8)])
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "x y z x y z  x  y z  x y z x y z z x y z x  y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 14)])
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "l a b b d  d d d f f    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s  s s t t t t t   a a     x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  a a b b d d d d f f f g h i   f g h i" (Map.fromList [("s", 26)])
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "x y z x y z  x y z x y z x y z x y z x y z x y z u x" (Map.fromList [("x", 9)])
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "l     a a a  a b b      a b   k k l l t t t t t t u v w x y z f f g h i  " (Map.fromList [("t", 6)])
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "t    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z" (Map.fromList [("t", 9)])
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "x y a a a b b d d d d f f f g      a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x i i i i  i j j j j k k k k l l l l m t t t u v w" (Map.fromList [("a", 11)])
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t z z z z z y z e y z  x" (Map.fromList [("s", 25), ("t", 25)])
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t  t t t u v  z" (Map.fromList [("t", 8)])
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "x y z x y z x y     a b   k k l l t t t t t t u v w x y z z x y z x y z x y z x y z x y z     a b   k k l l t t t t t t u v w x y z" (Map.fromList [("t", 12)])
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "    x t t t t t" (Map.fromList [("t", 5)])
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "x y z x y z  x y z x y z  x  y z x" (Map.fromList [("x", 6)])
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "x y z x y z  x y z x y z x y z z x y  z x  y z x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y  z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("s", 16)])
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "    o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s  t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a a a a b    x t t t t t b d d d d f f f g  h i  " (Map.fromList [("t", 8)])
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "l     f f f g h  i  " (Map.fromList [("f", 3)])
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "x y z x y    x      a b c d e f    a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t z  x y z x y z x y z z x y  z x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s  t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t" (Map.fromList [("s", 19), ("t", 19)])
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "    x      a b c d e f  o o o o o o p p p p p p  q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v  v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("t", 27)])
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w  z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6)])
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "l     a a a  a b b      a b   k k l l t  t t t t t u v w x y z f f g h i  " (Map.fromList [("t", 6)])
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "   h x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s  s s s t t t t t" (Map.fromList [("t", 27)])
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "x y z x" (Map.fromList [("x", 2)])
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "o o u u u v v v v v v w w w w w w x x x  z z" (Map.fromList [("v", 6), ("w", 6)])
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "x y z x y z x y z x y z x y z x  z x y z x y z x z x y z x y z x" (Map.fromList [("x", 12)])
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 10)])
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x" (Map.fromList [("x", 10), ("y", 10), ("z", 10)])
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "x z x" (Map.fromList [("x", 2)])
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "x y z x y z  x y z x y z z e y z  x" (Map.fromList [("z", 6)])
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x" (Map.fromList [("x", 10), ("y", 10), ("z", 10)])
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "s    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z" (Map.fromList [("s", 8), ("t", 8)])
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "x y y z x y z  x y z x y z x  y z z x y z x y z x" (Map.fromList [("x", 8), ("y", 8), ("z", 8)])
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k  k k l l l t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "l      a a a  a   f f g h i  " (Map.fromList [("a", 4)])
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "x y z x y z x y z x y z x y  z x y z     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x x y z x  y z x" (Map.fromList [("x", 18)])
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t v v v v v w w w w w w x x x x x x y y y y y z z z z z y  z e y z  x" (Map.fromList [("x", 10), ("y", 10), ("z", 10)])
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "     a a a a c a a a  a i    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z  h i  " (Map.fromList [("a", 10)])
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "p p q q q r r r s s s  y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3)])
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "x y z x y z  x y z x y z   x  y z x" (Map.fromList [("x", 6)])
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l  n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 25)])
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "c a    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t a a a b b d f g h i" (Map.fromList [("s", 20)])
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "x y z x  x y z x  y z x" (Map.fromList [("x", 5)])
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y z e y z   u v w x y z" (Map.fromList [("y", 8), ("z", 8)])
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 " x y z x y z x  y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x   x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 25)])
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t" (Map.fromList [("t", 19)])
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "     a b   k k l l t t t t l     a a a a  b   x y z x y z   u v w x y z" (Map.fromList [("a", 5)])
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y  y z" (Map.fromList [("y", 7)])
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "x y z x y z x y z x y z x y z x y z x y z x" (Map.fromList [("x", 8)])
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r  s s s s s s s t t t  t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "x y  z x y z  x y z x y z x y z z x y z x  y z  x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t " (Map.fromList [("s", 20)])
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "l     a a a  a b b      a b   k k l l t  t t t t t u v w     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y z e y z   u v w x y z x y z f f g h i  " (Map.fromList [("a", 10), ("t", 10)])
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "x l     a a a a  b b d d d d f f f g h i  y z x y z  x y x y z x" (Map.fromList [("x", 5)])
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "c a    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t    a b   k k l l t t t t t t u v w x y z t u v w x y z t t t a a a b b d f g h i" (Map.fromList [("t", 25)])
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s  u v w" (Map.fromList [("s", 10)])
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "    a b   k    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t k l l t t t t t t u v w x y z" (Map.fromList [("t", 25)])
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s y z  x" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6)])
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "o o u u u v v v v v v w w w w w" (Map.fromList [("v", 6)])
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "p p  s t t t u u u v v w w x x y y z z" (Map.fromList [("t", 3), ("u", 3)])
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r  s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("s", 16)])
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "x y z x y z     a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z y z x y z x y z x y z x y z x y z u x" (Map.fromList [("x", 9), ("y", 9), ("z", 9)])
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "    x      a b c d e f  o t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t" (Map.fromList [("t", 14)])
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "x y z x y z x y     a b   k k l l t  t t t t t u v w x y z z x y z x y z x y z x  y z x y z x" (Map.fromList [("x", 10)])
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "l  f f f g h  i  " (Map.fromList [("f", 3)])
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "    a b   k k l l l l m n o p q r r r  s s s s s    x      a b c d e f   a g g h h h h  i    a b        s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v  z" (Map.fromList [("t", 16)])
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "c a a a a b b d d d d f f  f g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "x y a a a b b d d d d f f f g      a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x i i i i  i j j j j k k k k l l l l m t t t u v w   a a a  a b b      a b   k k l l t  t t t t t u v w x y z f f g h i  " (Map.fromList [("a", 16)])
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "l     a a a  a b b  f f g x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w i  " (Map.fromList [("t", 8)])
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "x y z x y  z  x y z x y z   x  y z x" (Map.fromList [("x", 6)])
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l  m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 13)])
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "    a b   k k l l l l m n o p q r r r  s s s s s s s   v w x y z" (Map.fromList [("s", 7)])
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 29)])
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "    o o o  v w w w w w w x x   h i  " (Map.fromList [("w", 6)])
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "     x t t t t t" (Map.fromList [("t", 5)])
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "    a b   k k l l  l l m n o   t t t t u v w x y z" (Map.fromList [("l", 4), ("t", 4)])
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "o o o o o o p p p  r r r s s s s s s t t t t t t u u u u u u v v v v v z" (Map.fromList [("o", 6), ("s", 6), ("t", 6), ("u", 6)])
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s t t t t t" (Map.fromList [("h", 7)])
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v  w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t" (Map.fromList [("s", 13)])
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p  q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y  z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("s", 16)])
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "l     a a a  a b b  f f g  " (Map.fromList [("a", 4)])
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "x  x" (Map.fromList [("x", 2)])
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "l     a a a  a b b      a b   k k l l t t t t t t u v w x y z f f g h i " (Map.fromList [("t", 6)])
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r u v w" (Map.fromList [("i", 5)])
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o     a b    k k l l t t t t t t u v w x y z p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 14)])
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "    x      a b c d e f    a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 14)])
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "    x    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v  w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t " (Map.fromList [("s", 33)])
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "x y z x y  z  x y z x y z   x  y z " (Map.fromList [("x", 5), ("y", 5), ("z", 5)])
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a  g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w" (Map.fromList [("s", 14)])
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "c a  a a a b b d f g h i" (Map.fromList [("a", 4)])
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "    x t t t t" (Map.fromList [("t", 4)])
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "p p  s t t t u u u v    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w w x x y y z z" (Map.fromList [("s", 14), ("t", 14)])
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "l     a a a  a  " (Map.fromList [("a", 4)])
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "     a b   k k l l t t t z" (Map.fromList [("t", 3)])
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "p p  s t t t u u u v    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u q r r r s s s s s s s t t t t  t v w w x x y y z z" (Map.fromList [("s", 14), ("t", 14)])
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "    a b     a b    s s s s s t t t t t t t t u v w x y z       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 24)])
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "x y z x y z x x y z x y z x y z x y z  x" (Map.fromList [("x", 8)])
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "l    p p q q q r r r s s s t t t u u u v v w w x x y y z z a a a a  b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "t    a b   k k l l  l l m n o p q r r r   s s s s s s s t t t t  t t t t u v w x y z" (Map.fromList [("t", 9)])
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k      a b   k k l l t t t t t t u v w    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  x y z o p q r r r  s s s s s t t t t t" (Map.fromList [("t", 22)])
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "x y z x  z x y z x  y  x" (Map.fromList [("x", 5)])
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g  g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x" (Map.fromList [("x", 9)])
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "x y z x y z  x y z x y z x y  z z x y z x  y z  x" (Map.fromList [("x", 8), ("z", 8)])
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "a a b b c c d d" (Map.fromList [("a", 2), ("b", 2), ("c", 2), ("d", 2)])
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "x x x x x" (Map.fromList [("x", 5)])
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "a b c d a b c d a b c d" (Map.fromList [("a", 3), ("b", 3), ("c", 3), ("d", 3)])
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 " a" (Map.fromList [("a", 1)])
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "\228 \229 \246" (Map.fromList [("\228", 1), ("\229", 1), ("\246", 1)])
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "    x      a b c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "    x      a b  c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "l m m m m m m m m n n n n n n n n n n n n n n o o p p q  q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "    x      a  b  c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "c a a a a b b d d d d f f f  g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "      g h i  " (Map.fromList [("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "o o o o o o p p p p p  p q  q q q q q r r r r r r s s s s s  y y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6)])
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t u v w" (Map.fromList [("t", 8)])
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "c       g h i  " (Map.fromList [("c", 1), ("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "  o t x      a b c d e f   a g g  t t" (Map.fromList [("t", 3)])
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   " (Map.fromList [("t", 8)])
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "    x b     a  b  c d e f   a g g  t t" (Map.fromList [("b", 2), ("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "l m  m m m m m m m n n n n n n n n n n n n n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "o o o o o o p p p p p p q q q q  q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w" (Map.fromList [("t", 16)])
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "    x      a b c  d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "q" (Map.fromList [("q", 1)])
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "  o t x  t    a b c d e f   a g g  t t" (Map.fromList [("t", 4)])
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "     a a a a b b d d d d f f f g h i  e" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "o o o o o o p p p p p  p q  q q q q q r r r r r r s s s    x      a b c d e f   a g g  t t s s  y y y z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6)])
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t" (Map.fromList [("a", 6)])
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "l m m m m m m m m n n n n n n n n n n n n  n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "c a a a a b b d d d d  f f f g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "a b c d e f z b c d e f g" (Map.fromList [("b", 2), ("c", 2), ("d", 2), ("e", 2), ("f", 2)])
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "l m m m m m m m m n n n n n n n n n n n n m n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "    x b     a  b  c d e f   a t t" (Map.fromList [("b", 2), ("a", 2), ("t", 2)])
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "    x      a  b  c d e  f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "    x      a  b  c d e f e  a g g  t t" (Map.fromList [("a", 2), ("e", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y " (Map.fromList [("l", 4)])
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u  u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "    a b        c d e f   a g g h h h i  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "    x      a b  c d e f   a g g  t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6)])
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "  o  t x      a  b c d e f   a g g  t t" (Map.fromList [("t", 3)])
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "    x      a b  c d e f   a g g t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "a b c d e f g    x b     a  b  c d e f   a t t h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("a", 5), ("b", 5)])
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "l m m m m  p p q q r r s" (Map.fromList [("m", 4)])
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "    a b        c d e f   a g g h h s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t z t t t u v w" (Map.fromList [("s", 7)])
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "    x      a b   c d e f   a g g t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z" (Map.fromList [("t", 16)])
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "x y a a a b b d d d d f f f g h i i i i i j j j  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w" (Map.fromList [("t", 11)])
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t  u u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "l m m m m m m m m n n  n n n n n n n n n n n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "l m  m m  m m m m m n n n n n n n n n n n n n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "  g    g h i  " (Map.fromList [("g", 2)])
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "o o o o  b     a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "p p q q q r r r s s s t t t u u u v v  g    g h i   w w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "    x      a b c d e f   a g g    t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y y z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "d      g h i  " (Map.fromList [("d", 1), ("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "o o o o  b     a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "o o o o o o p  x x x x y y y y y z z" (Map.fromList [("o", 6)])
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "p p q q r r r s s s t t t u u u v v w w x x y y z z" (Map.fromList [("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "o o o o o o p p p p p p q q q q q q r r r  z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6)])
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "a    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "p p q q r r r s s  s t t t u u u v v w w x x y y z z" (Map.fromList [("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "l m m m m m m m m n n n n n n n n n n n n n n o o p p q o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "p p q q r r r s s s t t t u x x y y z z" (Map.fromList [("r", 3), ("s", 3), ("t", 3)])
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o     a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w" (Map.fromList [("t", 24)])
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "    x b     a  b  c d e f    a g g  t t" (Map.fromList [("b", 2), ("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "l m m m m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 8)])
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "    a b        c d e f   a g g h h h i j j j   o o o o       a a a a b b d d d d f f  f     a a a a b b d d d d f f f g h i  w x y z" (Map.fromList [("a", 10)])
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "    x      a  b  c d e f  t" (Map.fromList [("x", 1), ("a", 1), ("b", 1), ("c", 1), ("d", 1), ("e", 1), ("f", 1), ("t", 1)])
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "    x      a  b  c d e f   a  g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "    x      a  b c d  e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t  t" (Map.fromList [("t", 10)])
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "    x       a  b  c d e  f   a  t t" (Map.fromList [("a", 2), ("t", 2)])
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "l m m m m m m m m n n n n n n n n n n n n  n n  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "d      g h i d " (Map.fromList [("d", 2)])
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "    x      a b  c d e  f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u  z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "o o o o o o p p  s s s s  y y y z z z z z" (Map.fromList [("o", 6)])
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "    c d e f   a g g t" (Map.fromList [("g", 2)])
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z" (Map.fromList [("t", 16)])
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t" (Map.fromList [("t", 10)])
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z" (Map.fromList [("t", 22)])
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "    x      a g g    t" (Map.fromList [("g", 2)])
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r  r r s s s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "p p q q q r r r s s s t t t u u u v v w  w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "c a  a a a b b d d d d  f f f g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p  p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "    a b        c d e f   a g g h h h s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y y z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "      a  b  c d e  f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "     c a  a a a b b d d d d  f f f g h i g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u u  z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "    x       a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "l m m m m  p  p q q r r s" (Map.fromList [("m", 4)])
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v x x x x y y y y y z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6)])
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "     b c d  e f   a g g  t t" (Map.fromList [("g", 2), ("t", 2)])
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "       a  b c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "    a b        f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t  z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6)])
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "    x    a b        c d e f   a g g h h h i j j j   o o o o       a a a a b b d d d d f f  f     a a a a b b d d d d f f f g h i  w x y z      a b c d e f   a g g  t t" (Map.fromList [("a", 12)])
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "d       g h i d " (Map.fromList [("d", 2)])
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "    x      a g g t" (Map.fromList [("g", 2)])
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "x y a a a b b d d d d f f f g h i i i  i i j j j  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w" (Map.fromList [("t", 11)])
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "     a a a a b b f f g h i  e" (Map.fromList [("a", 4)])
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t  v    a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z" (Map.fromList [("t", 16)])
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "    x  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t      a b c d e f   a g g  t t" (Map.fromList [("t", 10)])
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "   g h i  " (Map.fromList [("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "   f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "a    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s t t t t t" (Map.fromList [("t", 5)])
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "    x        a  b  c d e  f   a  t t" (Map.fromList [("a", 2), ("t", 2)])
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "     a a a a  e" (Map.fromList [("a", 4)])
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w" (Map.fromList [("t", 8)])
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 " p p q q r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z  " (Map.fromList [("t", 22)])
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "o o o o o o p p p p p p q r r  z z" (Map.fromList [("o", 6), ("p", 6)])
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "    x      a b  c d e f g  a g g  t t" (Map.fromList [("g", 3)])
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "     b c d  e f   a g g  g t t" (Map.fromList [("g", 3)])
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "p p q q r r r s s  s t t t u u u v v w     a a a a b b f f g h i  e w x x y y z z" (Map.fromList [("a", 4)])
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "a    x       a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z   w" (Map.fromList [("t", 30)])
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "c a a a a b b    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i" (Map.fromList [("a", 12)])
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z" (Map.fromList [("t", 12)])
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y " (Map.fromList [("t", 9)])
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "    a b        f   a g g h h    x      a g g t h i j j    x      a  b  c d e f   a g g  t t j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y " (Map.fromList [("t", 11)])
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "c a a  a a b b d d d d f f f  g h i" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "       a a a a b b d d   t t" (Map.fromList [("a", 4)])
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 " p p q q r r r s s  s t t t u u u v v w w x x y y z z     a a a a b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "     a a a a b b d  d d d f f f g h i  e" (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "       a     c a  a a a b b d d d d  f f f g h i g h i   f   a g g  t t" (Map.fromList [("a", 6)])
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v d e f g" (Map.fromList [("d", 3), ("e", 3), ("f", 3), ("g", 3)])
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "o o o o o o p  x x     a a a a  e x x y y y y y z z" (Map.fromList [("o", 6)])
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "       a a a a b b d d d d f f a g g  t t" (Map.fromList [("a", 5)])
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s  s s s s t t t t t t u u z z z z z d e f   a t  t" (Map.fromList [("t", 10)])
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "    x     x      a g g t     a b  c d e f   a g g t" (Map.fromList [("g", 4)])
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "d       g h i  " (Map.fromList [("d", 1), ("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "     a  a a a  e" (Map.fromList [("a", 4)])
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "o o o o       a a a a b b d d d d f f f g h    x      a g g    t r r r s s s s s s t t t t t t u u z z z z z" (Map.fromList [("t", 7)])
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w       a  b c d e f   a g g  t t" (Map.fromList [("t", 10)])
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r z z" (Map.fromList [("o", 6), ("a", 6), ("p", 6), ("q", 6)])
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "  g    g h i      x     x      a b  c d e f   a g g  t t  c d e f   a g g  t t" (Map.fromList [("g", 6)])
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f    a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "o o o o o o p p p p    x      a  b  c d e f  t p p q q q q q q r r r r r r s s s s s  s t t t t t p p q q r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i   t u u u  z z z z z" (Map.fromList [("t", 10)])
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "a b c d e f g    x b     a  b  c d e f   a t t h i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("a", 5), ("b", 5)])
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 " p p q   a a a  d d d f f f g h i  " (Map.fromList [("a", 3), ("d", 3), ("f", 3)])
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "c a a a a b b    x b     a       a a a a b b d d d d f f f g h    a b    r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i" (Map.fromList [("a", 11)])
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s  s s s s t t t t t z z z d e  f   a t  t" (Map.fromList [("t", 9)])
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "    x   o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z   a  b  c d e f e  a g g y t t" (Map.fromList [("t", 7)])
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "    a b        c d t t t u v w x y " (Map.fromList [("t", 3)])
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "   a b        c d e f   a g g h h h s t t t t t t t t u v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "  o o o o         a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 8)])
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "    n   a  b c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "     a a a  a b b f f g h i  e" (Map.fromList [("a", 4)])
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u z     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y    z z z z" (Map.fromList [("t", 14)])
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "o o o o o o p p p p p p q q q q q q r    x b     a  b  c d e f   a t t r r r r r s s s s s  s t t t t t t u u u  z z z z z" (Map.fromList [("t", 8)])
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "d      g h  i  " (Map.fromList [("d", 1), ("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "d    x      a b c d e f   a g g  t t      g h  i  " (Map.fromList [("g", 3)])
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "o o o o o o p p p p    x      a  b  c d e f  t p p q q q q q q r r r r r r s s s s s  s t t t t t p p q q  r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i   t u u u  z z z z z" (Map.fromList [("t", 10)])
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "p p q q q  r r r s s s t t t u u u v v  g    g h i   w w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f  a a g g  t t o o p p p p p p q q q q q q r r z z" (Map.fromList [("a", 7)])
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "o o o o o o p  x x     a a a a  e x x y  y y y y z z" (Map.fromList [("o", 6)])
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "  o o o o         a a a a b b d d d d f f  f g h i l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r r s   x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 18)])
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "o o o o       a a a a b b d d d d f f f g h i    x      a b c    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d e f   a g g  t t o o p p p p p p q q q q q q r r z z" (Map.fromList [("a", 14)])
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a b        c d t t t u v w x y  v w x y z" (Map.fromList [("s", 7), ("t", 7)])
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "   o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g g t" (Map.fromList [("t", 7)])
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "    x b     a       a a a a b b d d d d f f  t t t t t t t u v w x y   b  c d e f   a g g  t t" (Map.fromList [("t", 9)])
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "    x      a b c j d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "    x      f   a g g    t" (Map.fromList [("g", 2)])
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "l m m m m  p  p q q r s" (Map.fromList [("m", 4)])
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "p p q q q r r r s s s t t t u u u v v  g    g h i    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y    w w x x y y z z" (Map.fromList [("t", 12)])
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "  o o o o        a a a a b b d d d d f f  f g  h i    x      a b c d e f   z z d e f   a t t" (Map.fromList [("a", 6), ("d", 6)])
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v x x x x y y y y y z z z t t t u v w" (Map.fromList [("t", 9)])
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "    x b     a  b  c d e f    a  g g  t t" (Map.fromList [("b", 2), ("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "    x       x b     a  b  c d e f   a t t   a  b  c d e  f   a g g  t t" (Map.fromList [("a", 4), ("t", 4)])
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "p p q q q r r r s s s t t t u u u v v  g    g h i    w w x x y y z z" (Map.fromList [("q", 3), ("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "l m m m      a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z  m  p  p q q r s" (Map.fromList [("t", 22)])
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "    n   a  b c d e f   a g g l" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "    x      a b c j d e f   a g  g h  h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t" (Map.fromList [("s", 7)])
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "l m m m m  p  p q q r s    x      a b  c d e f   a g g  t" (Map.fromList [("m", 4)])
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "    x     a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v d e f g a b c d e f   a g g  t t" (Map.fromList [("g", 5)])
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "  a b  c d e f   a g g t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y  z z z z z q r r s" (Map.fromList [("t", 19)])
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "d        g h i d " (Map.fromList [("d", 2)])
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "l m n n n o o p p q o o o o o o p p p p q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s" (Map.fromList [("o", 8)])
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "    x b     a  b  c d e f    a  g  t t" (Map.fromList [("b", 2), ("a", 2), ("t", 2)])
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "    a b        c d e f   a g g h h h i  j j j k k  k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "    x b     a       a a a a b b d d d d f f f g h    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t" (Map.fromList [("t", 10)])
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v  w x y   t  t t t u v w x y z" (Map.fromList [("t", 12)])
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "    x      a b   c d e f     o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g g t a g g t" (Map.fromList [("t", 8)])
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f  a a g g  t t o o p p p p p p q q q q q q r r z z s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 10)])
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "p  p q q r r r s s s t t t u u u v v w w x x y y z z" (Map.fromList [("r", 3), ("s", 3), ("t", 3), ("u", 3)])
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v " (Map.fromList [("t", 8)])
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "    x      a b  c d e f g  a g g   t" (Map.fromList [("g", 3)])
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "l m m m m m m m m n n n n n n n n n  n n n  n n o o p p q q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "d      g   " (Map.fromList [("d", 1), ("g", 1)])
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "d       g h i  d " (Map.fromList [("d", 2)])
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "x y a a a b  b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w" (Map.fromList [("t", 8)])
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "      g h i  t" (Map.fromList [("g", 1), ("h", 1), ("i", 1), ("t", 1)])
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "p p q q r r r s s s t t t u x x y y  z z" (Map.fromList [("r", 3), ("s", 3), ("t", 3)])
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "    a b        c d e  f   a g g h h h i j j j k k k l l l l m n  o p q r r r s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "    n   a  b c d e f   a g g   t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s     x b     a       a a a a b b d d d d f f f g h    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t t t t t t u u z z z z z" (Map.fromList [("t", 17)])
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "  x y z x y z x y z x y z x y z x y z x y z x y z x  x      a b  c d e f   a g g t" (Map.fromList [("x", 10)])
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "     a a a a b b    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y  f f g h i  e" (Map.fromList [("t", 8)])
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "    x   o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z   a  b  c d e f e  a g g y t " (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "  o o o o        a a a a b b d d d d f f  f g  h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 8)])
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "a b c d e f z b c d e  f g" (Map.fromList [("b", 2), ("c", 2), ("d", 2), ("e", 2), ("f", 2)])
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y " (Map.fromList [("t", 8)])
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "  o o o o        a a a a b b d d d d f f  d e f    a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "    a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y " (Map.fromList [("l", 4)])
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r z  z" (Map.fromList [("o", 6), ("a", 6), ("p", 6), ("q", 6)])
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u   w x y  z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l s s s s  t t" (Map.fromList [("g", 4), ("h", 4), ("k", 4), ("s", 4)])
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "   o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g  g t" (Map.fromList [("t", 7)])
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "x y a a a b b d d  j j j j k k k k l l l l m q r r r s s s s s s s t t t t t t t t v w       a  b c d e f   a g g  t t" (Map.fromList [("t", 10)])
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "    a b         c d e  f   a g g h h h i j j j k k k l l l l m n  o p q r r r s  t u v w x y z" (Map.fromList [("l", 4)])
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "     b  c d  e f   a g g  g t t" (Map.fromList [("g", 3)])
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "    a b        c d e f   a g g h h h i  j j j k k k l l l l m n o p q r r r  s s s s s s  y z" (Map.fromList [("s", 6)])
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 " p p q q r r r s s  s t t t u u u v v w w x x y y z z     a a a a b b d d d d f f f g h i    a b        f   a g g h h    x      a g g t h i j j    x      a  b  c d e f   a g g  t t j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y   " (Map.fromList [("t", 14)])
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "      a      a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y b  c d e  f   a g g  t t" (Map.fromList [("a", 4), ("g", 4), ("l", 4)])
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z   a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v " (Map.fromList [("t", 14)])
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "    x b     a  b  c d e f    a   g g  t t" (Map.fromList [("b", 2), ("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "      g h i   " (Map.fromList [("g", 1), ("h", 1), ("i", 1)])
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "  a  b c d e f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "a b c d e f g    x b   i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("b", 4)])
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l s s s s  t t a t t" (Map.fromList [("a", 10)])
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "l m m m m m m m m n n n n n n n n n n n n n n o o p p q p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s" (Map.fromList [("n", 14)])
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 " d   x       x b     a  b  c d e f    a t t   a  b  c d e  f   a g g  t t" (Map.fromList [("a", 4), ("t", 4)])
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h  j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w" (Map.fromList [("t", 22)])
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "c a a a a b b    x b      a       a a a a b b d d d d f f f g h    a b    r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i" (Map.fromList [("a", 11)])
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "l m m m m  p m p q q r s" (Map.fromList [("m", 5)])
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "    x       a  b     t t t t t u  v w x y    a g g    t" (Map.fromList [("t", 6)])
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s o o o o o o p p p p p p q q q q q q r r r  z z s t t t t t t u  u z z z z z" (Map.fromList [("o", 12), ("p", 12), ("q", 12)])
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "d      g h i d l" (Map.fromList [("d", 2)])
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z t t t t t u v w x y z" (Map.fromList [("t", 20)])
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "    x      a b   c d e f   a g g  t" (Map.fromList [("a", 2), ("g", 2)])
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y h" (Map.fromList [("t", 8)])
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "   g     a a a a b b d d d d f f f g h i  e h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "      x   a   a  b  c d e f  t" (Map.fromList [("a", 2)])
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "    t" (Map.fromList [("t", 1)])
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "o o o o o o  p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u  u  z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "   o t x      a  b c d e f  t t" (Map.fromList [("t", 3)])
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "a b c d e f g    x b  d       g h i  d  c d e f   a t t h i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("d", 6)])
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r  s" (Map.fromList [("n", 14)])
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t     a a a" (Map.fromList [("a", 10), ("t", 10)])
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "s    a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y " (Map.fromList [("l", 4)])
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "  o o o o        a a a a b b d d d d f f  d e f    a g g  t t  o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "l m m m m  p  p q o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t  z z r s" (Map.fromList [("p", 8)])
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "x y a a a b  b d d  j j j j k k k k l    x b     a  b  c d e f    a g g  t t l l l m n p q r r r s s s s s s s t t t t t t t t v w" (Map.fromList [("t", 10)])
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "l m m m m m m m m n o q q r r s" (Map.fromList [("m", 8)])
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "    x     x  g    a g g t     a b  c d e f   a g g t" (Map.fromList [("g", 5)])
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "  o o o o   d     a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t" (Map.fromList [("t", 10)])
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "     x      a b  c d e  f   a g g  t t" (Map.fromList [("a", 2), ("g", 2), ("t", 2)])
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "  x y z x y z x y z x y z x y z x y z x y z x y z x  x      a b  c d e f   a  g g t" (Map.fromList [("x", 10)])
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "o o o o o o p p p p p p q q q q q q r    x b     a  b  c d e f   a t t u  z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6)])
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "   e c d e f   a g g t    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z" (Map.fromList [("t", 17)])
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "    x      e c d e f   a g g t    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z   a b c d e f   a g g    t" (Map.fromList [("t", 18)])
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "  o t x  t    a  b c d e f   a g g  t t" (Map.fromList [("t", 4)])
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "a b c d e  f g h i j k l m n o p q r s t u v w x y z a b c d e f g    x      a b  c d e f   a g g  t h i j k l m n o p q r s t u v w x y z a b c d e f g" (Map.fromList [("a", 5), ("g", 5)])
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t  t u u u  z z z z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6)])
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "o o o o o o p p p p p p q q q q q  q r s s s s t t t  z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6)])
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s o o o o o o p p p p p p q q q q q q r r r  z z s t t t z z z z" (Map.fromList [("o", 12), ("p", 12), ("q", 12)])
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y  z z" (Map.fromList [("o", 6), ("p", 6), ("q", 6), ("r", 6), ("s", 6), ("t", 6), ("u", 6), ("v", 6), ("w", 6), ("x", 6)])
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q  r r r s s s s s s s t t t t t  t t t u v w x y z" (Map.fromList [("t", 8)])
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "d       g h i  d" (Map.fromList [("d", 2)])
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "      g h" (Map.fromList [("g", 1), ("h", 1)])
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "    x      a b  c d e f     a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y g  a g g   t" (Map.fromList [("t", 9)])
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "x y a a a b  b d d  j j j j k k k k l    x b     a  b  c d e f    a g g o o o o o o p p p p p  p q  q q q q q r r r r r r s s s    x      a b c d e f   a g g  t t s s  y y y z z z z z t t l l l m n p q r r r s s s s s s s t t t t t t t t v w" (Map.fromList [("s", 12), ("t", 12)])
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 " p p q q r  r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i  " (Map.fromList [("a", 4), ("d", 4)])
  putStrLn "ok 659 HEP_OK_TOKEN"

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
  putStrLn "OK"
