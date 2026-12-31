import qualified Data.Map.Strict as Map

-- The values of the maps in the cases, which can have mixed types.
data Value
  = StrValue String
  | IntValue Integer
  | DoubleValue Double
  | BoolValue Bool

check :: Int -> Map.Map String Value -> Bool -> IO ()
check c m expected = do
  let result = checkDictCase m
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure
