check :: Int -> String -> Maybe String -> IO ()
check c text expected = do
  let result = stringToMd5 text
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
