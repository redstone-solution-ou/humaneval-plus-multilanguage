check :: Int -> String -> String -> IO ()
check c sentence expected = do
  let result = wordsInSentence sentence
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
