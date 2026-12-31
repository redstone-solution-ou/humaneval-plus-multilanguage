check :: Int -> String -> Bool -> IO ()
check c brackets expected = do
  let result = correctBracketing brackets
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
