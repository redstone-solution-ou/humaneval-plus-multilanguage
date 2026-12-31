check :: Int -> [Int] -> (Maybe Int, Maybe Int) -> IO ()
check c xs expected = do
  let result = largestSmallestIntegers xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
