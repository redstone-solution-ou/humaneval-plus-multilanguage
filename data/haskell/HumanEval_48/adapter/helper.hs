check :: Int -> String -> Bool -> IO ()
check c text expected = do
  let result = isPalindrome text
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
