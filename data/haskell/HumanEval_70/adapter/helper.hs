check :: Int -> [Int] -> [Int] -> IO ()
check c xs expected = do
  let result = strangeSortList xs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": strangeSortList " ++ show xs
        ++ " returned " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
