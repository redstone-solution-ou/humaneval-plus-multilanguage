check :: Int -> [String] -> String -> IO ()
check c ws expected = do
  let result = findMax ws
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
