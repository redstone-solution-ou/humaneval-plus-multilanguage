check :: Int -> String -> Bool -> IO ()
check c txt expected = do
  let result = checkIfLastCharIsALetter txt
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
