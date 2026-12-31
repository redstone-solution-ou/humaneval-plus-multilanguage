check :: Int -> String -> [Int] -> IO ()
check c parens expected = do
  let result = parseNestedParens parens
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
