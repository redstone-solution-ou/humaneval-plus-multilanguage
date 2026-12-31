check :: Int -> [String] -> String -> [String] -> IO ()
check c strings prefix expected = do
  let result = filterByPrefix strings prefix
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
