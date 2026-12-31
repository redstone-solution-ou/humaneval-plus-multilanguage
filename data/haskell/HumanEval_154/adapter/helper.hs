check :: Int -> String -> String -> Bool -> IO ()
check c a b expected = do
  let result = cycpatternCheck a b
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
