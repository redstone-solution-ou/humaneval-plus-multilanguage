check :: Int -> [String] -> String -> IO ()
check c strings expected = do
  let result = concatenate strings
  when (result /= expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
