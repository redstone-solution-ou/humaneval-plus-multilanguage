check :: Int -> [Int] -> Int -> Bool -> IO ()
check c q w expected = do
  let result = willItFly q w
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
