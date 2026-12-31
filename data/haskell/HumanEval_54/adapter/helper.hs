check :: Int -> String -> String -> Bool -> IO ()
check c s0 s1 expected = do
  let result = sameChars s0 s1
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
