check :: Int -> [Double] -> [String] -> IO ()
check c grades expected = do
  let result = numericalLetterGrade grades
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
