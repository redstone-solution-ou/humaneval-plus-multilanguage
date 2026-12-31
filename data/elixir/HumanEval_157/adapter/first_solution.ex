defmodule Solution do
  @doc """
  Given the lengths of the three sides of a triangle, returns `true` if the
  three sides form a right-angled triangle, `false` otherwise.

  A right-angled triangle is a triangle in which one angle is a right angle,
  that is, 90 degrees.

  ## Examples

      iex> Solution.right_angle_triangle?(3, 4, 5)
      true

      iex> Solution.right_angle_triangle?(1, 2, 3)
      false

  """
  @spec right_angle_triangle?(number(), number(), number()) :: boolean()
  def right_angle_triangle?(a, b, c) do
    a2 = a * a
    b2 = b * b
    c2 = c * c

    a2 == b2 + c2 or b2 == a2 + c2 or c2 == a2 + b2
  end
end
