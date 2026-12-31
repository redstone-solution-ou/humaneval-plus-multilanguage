check :: Int -> [String] -> [Integer] -> Integer -> IO ()
check c operators operands expected = do
  let result = doAlgebra operators operands
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
