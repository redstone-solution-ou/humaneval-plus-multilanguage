check :: Int -> String -> [Int] -> IO ()
check c musicString expected = do
  let result = parseMusic musicString
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
