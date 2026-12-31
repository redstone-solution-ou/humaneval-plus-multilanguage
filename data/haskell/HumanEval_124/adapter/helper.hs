check :: Int -> String -> Bool -> IO ()
check c date expected = do
  let result = validDate date
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
