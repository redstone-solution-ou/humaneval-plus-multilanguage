sameResult :: Maybe Value -> Maybe Value -> Bool
sameResult (Just (FloatValue r)) (Just (FloatValue e)) =
  r == e || abs (r - e) <= 1e-06 + 1e-7 * abs e
sameResult r e = r == e

check :: Int -> Value -> Value -> Maybe Value -> IO ()
check c a b expected = do
  let result = compareOne a b
  unless (sameResult result expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
