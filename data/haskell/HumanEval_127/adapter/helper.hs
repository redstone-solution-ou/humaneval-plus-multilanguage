check :: Int -> (Int, Int) -> (Int, Int) -> String -> IO ()
check c interval1 interval2 expected = do
  let result = intersection interval1 interval2
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
