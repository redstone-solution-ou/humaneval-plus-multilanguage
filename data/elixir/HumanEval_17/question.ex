defmodule Solution do
  @moduledoc false

  @doc """
  Parses a string of musical notes in a special ASCII format and returns the
  list of the number of beats that each note lasts.

  Here is a legend:

    * `"o"` - whole note, lasts four beats
    * `"o|"` - half note, lasts two beats
    * `".|"` - quarter note, lasts one beat

  ## Examples

      iex> Solution.parse_music("o o| .| o| o| .| .| .| .| o o")
      [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]

  """
  @spec parse_music(String.t()) :: [integer()]
  def parse_music(music_string) do
    raise "not implemented"
  end
end
