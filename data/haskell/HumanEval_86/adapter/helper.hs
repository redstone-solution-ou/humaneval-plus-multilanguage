check :: Int -> String -> String -> IO ()
check c s expected = do
  let result = antiShuffle s
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
