defmodule Day do
  def load() do
    case File.read("input2.txt") do
      {:ok, body} ->
        body |> String.graphemes()

      # "obbvb" |> String.graphemes()

      {:error, _} ->
        IO.puts("Couldn't open the file.")
    end
  end
end
