check :: Int -> [String] -> Maybe String -> IO ()
check c strings expected = do
  let result = longest strings
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
