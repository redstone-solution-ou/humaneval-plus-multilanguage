check :: Ord a => Int -> [a] -> Int -> IO ()
check c arr expected = do
  let result = canArrange arr
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
