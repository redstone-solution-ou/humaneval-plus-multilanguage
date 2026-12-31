check :: Int -> Int -> Int -> Int -> Int -> IO ()
check c n x y expected = do
  let result = xOrY n x y
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
