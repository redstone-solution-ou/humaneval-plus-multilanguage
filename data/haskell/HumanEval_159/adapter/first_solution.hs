module Solution (eat) where

-- | You're a hungry rabbit, and you have already eaten a certain number of
-- carrots, but now you need to eat more carrots to complete the day's meals.
--
-- @eat number need remaining@ returns a pair of
--
--   * the total number of carrots eaten after your meals, and
--   * the number of carrots left after your meals.
--
-- If there are not enough remaining carrots, you will eat all the remaining
-- carrots, but will still be hungry.
--
-- Arguments:
--
--   * @number@: the number of carrots that you have already eaten.
--   * @need@: the number of carrots that you need to eat.
--   * @remaining@: the number of remaining carrots that exist in stock.
--
-- Constraints:
--
--   * 0 <= number <= 1000
--   * 0 <= need <= 1000
--   * 0 <= remaining <= 1000
--
-- Examples:
--
-- >>> eat 5 6 10
-- (11,4)
-- >>> eat 4 8 9
-- (12,1)
-- >>> eat 1 10 10
-- (11,0)
-- >>> eat 2 11 5
-- (7,0)
--
-- Have fun :)
eat :: Int -> Int -> Int -> (Int, Int)
eat number need remaining = (number + eaten, remaining - eaten)
  where
    eaten = min need remaining
