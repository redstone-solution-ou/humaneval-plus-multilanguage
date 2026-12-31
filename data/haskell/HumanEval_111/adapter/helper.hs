import qualified Data.Map.Strict as Map

check :: Int -> String -> Map.Map String Int -> IO ()
check c test expected = do
  let result = histogram test
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure
