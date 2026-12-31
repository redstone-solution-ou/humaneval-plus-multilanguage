check :: Int -> Number -> Number -> Number -> Bool -> IO ()
check c x y z expected = do
  let result = anyInt x y z
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
