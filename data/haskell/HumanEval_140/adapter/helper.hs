check :: Int -> String -> String -> IO ()
check c text expected = do
  let result = fixSpaces text
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
