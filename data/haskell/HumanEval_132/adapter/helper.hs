check :: Int -> String -> Bool -> IO ()
check c brackets expected = do
  let result = isNested brackets
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": isNested " ++ show brackets
        ++ " returned " ++ show result
        ++ ", expected " ++ show expected
    exitFailure
