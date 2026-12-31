module Solution (stringToMd5) where

import Data.Bits (complement, rotateL, shiftL, shiftR, xor, (.&.), (.|.))
import qualified Data.ByteString as B
import Data.Char (intToDigit)
import qualified Data.List as List
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import Data.Word (Word32, Word64, Word8)

-- | Return the MD5 hash of the given string (encoded as UTF-8), written as
-- 32 lowercase hexadecimal digits.
-- If the string is empty, return 'Nothing'.
--
-- >>> stringToMd5 "Hello world"
-- Just "3e25960a79dbc69b674cd4ec67a72c62"
stringToMd5 :: String -> Maybe String
stringToMd5 "" = Nothing
stringToMd5 text =
  Just (concatMap hexByte (md5 (B.unpack (TE.encodeUtf8 (T.pack text)))))

-- | The four 32-bit words of the MD5 state.
data State = State !Word32 !Word32 !Word32 !Word32

hexByte :: Word8 -> String
hexByte w = [digit (w `shiftR` 4), digit (w .&. 15)]
  where
    digit = intToDigit . fromIntegral

md5 :: [Word8] -> [Word8]
md5 message = concatMap wordBytes [a, b, c, d]
  where
    State a b c d = List.foldl' processBlock initial blocks
    initial = State 0x67452301 0xefcdab89 0x98badcfe 0x10325476
    blocks = chunksOf 16 (map bytesWord (chunksOf 4 (pad message)))

-- | Pad the message to a multiple of 64 bytes, ending with its bit length.
pad :: [Word8] -> [Word8]
pad message = message ++ [0x80] ++ replicate zeros 0 ++ lengthBytes
  where
    len = length message
    zeros = (55 - len) `mod` 64
    bitLength = fromIntegral len * 8 :: Word64
    lengthBytes = [fromIntegral (bitLength `shiftR` s) | s <- [0, 8 .. 56]]

chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n xs = chunk : chunksOf n rest
  where
    (chunk, rest) = splitAt n xs

-- | Read a little-endian word.
bytesWord :: [Word8] -> Word32
bytesWord = foldr (\byte acc -> (acc `shiftL` 8) .|. fromIntegral byte) 0

-- | Write a little-endian word.
wordBytes :: Word32 -> [Word8]
wordBytes w = [fromIntegral (w `shiftR` s) | s <- [0, 8, 16, 24]]

processBlock :: State -> [Word32] -> State
processBlock start@(State a0 b0 c0 d0) block =
  State (a0 + a1) (b0 + b1) (c0 + c1) (d0 + d1)
  where
    State a1 b1 c1 d1 = List.foldl' step start (zip3 [0 ..] sineTable shifts)
    step (State a b c d) (i, k, s) =
      State d (b + rotateL (a + f + k + block !! g) s) b c
      where
        (f, g) = mix i b c d

-- | The round function and the index of the message word for a step.
mix :: Int -> Word32 -> Word32 -> Word32 -> (Word32, Int)
mix i b c d
  | i < 16 = ((b .&. c) .|. (complement b .&. d), i)
  | i < 32 = ((d .&. b) .|. (complement d .&. c), (5 * i + 1) `mod` 16)
  | i < 48 = (b `xor` c `xor` d, (3 * i + 5) `mod` 16)
  | otherwise = (c `xor` (b .|. complement d), (7 * i) `mod` 16)

sineTable :: [Word32]
sineTable =
  [ fromInteger (floor (abs (sin (fromIntegral i :: Double)) * 4294967296))
  | i <- [1 .. 64 :: Int]
  ]

shifts :: [Int]
shifts =
  concatMap
    (concat . replicate 4)
    [[7, 12, 17, 22], [5, 9, 14, 20], [4, 11, 16, 23], [6, 10, 15, 21]]
