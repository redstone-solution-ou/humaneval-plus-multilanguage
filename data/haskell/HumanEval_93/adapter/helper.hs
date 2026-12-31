check :: Int -> String -> String -> IO ()
check c message expected = do
  let result = encode message
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
