check :: Int -> [String] -> [String] -> [String] -> IO ()
check c xs ys expected = do
  let result = totalMatch xs ys
  when (result /= expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
