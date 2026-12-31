check :: Int -> [String] -> String -> IO ()
check c strs expected = do
  let result = matchParens strs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
