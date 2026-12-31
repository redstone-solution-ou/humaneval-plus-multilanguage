check :: Int -> String -> String -> (String, Bool) -> IO ()
check c s chars expected = do
  let result = reverseDelete s chars
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
