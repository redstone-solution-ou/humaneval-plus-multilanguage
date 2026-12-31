check :: Int -> Int -> String -> IO ()
check c number expected = do
  let result = intToMiniRoman number
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
