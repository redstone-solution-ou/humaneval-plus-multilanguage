check :: Int -> String -> String -> Bool -> IO ()
check c x n expected = do
  let result = simplify x n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
