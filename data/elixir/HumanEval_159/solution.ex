defmodule Solution do
  @doc """
  You're a hungry rabbit, and you already have eaten a certain number of carrots,
  but now you need to eat more carrots to complete the day's meals.

  Returns a tuple `{total, left}`, where `total` is the total number of carrots
  eaten after your meals and `left` is the number of carrots left after your meals.

  If there are not enough remaining carrots, you will eat all remaining carrots,
  but will still be hungry.

  ## Parameters

    * `number` - the number of carrots that you have eaten.
    * `need` - the number of carrots that you need to eat.
    * `remaining` - the number of remaining carrots that exist in stock.

  ## Constraints

    * `0 <= number <= 1000`
    * `0 <= need <= 1000`
    * `0 <= remaining <= 1000`

  ## Examples

      iex> Solution.eat(5, 6, 10)
      {11, 4}

      iex> Solution.eat(4, 8, 9)
      {12, 1}

      iex> Solution.eat(1, 10, 10)
      {11, 0}

      iex> Solution.eat(2, 11, 5)
      {7, 0}

  Have fun :)
  """
  @spec eat(non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          {non_neg_integer(), non_neg_integer()}
  def eat(number, need, remaining) do
    eaten = min(need, remaining)
    {number + eaten, remaining - eaten}
  end
end
