check :: Int -> String -> String -> String -> IO ()
check c a b expected = do
  let result = stringXor a b
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
