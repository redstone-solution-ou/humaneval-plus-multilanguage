check :: Int -> Int -> Int -> String -> IO ()
check c x base expected = do
  let result = changeBase x base
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
