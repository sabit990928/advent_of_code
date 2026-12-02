defmodule Day do
  @waypoints ["o", "y", "g", "b", "v", "r"]

  # Input for Part 1
  def load() do
    case File.read("input2.txt") do
      {:ok, body} ->
        body |> String.graphemes()

      # "obbvb" |> String.graphemes()

      {:error, _} ->
        IO.puts("Couldn't open the file.")
    end
  end

  # Input for Part 2
  def load_sorted() do
    case File.read("input2.txt") do
      {:ok, body} ->
        body
        |> String.graphemes()
        |> Enum.sort(fn first, second ->
          Enum.find_index(@waypoints, &(&1 == first)) <
            Enum.find_index(@waypoints, &(&1 == second))
        end)
        |> Enum.reverse()

      {:error, _} ->
        IO.puts("Couldn't open the file.")
    end
  end

  def calculate_path() do
    # Part 1 path
    # program = load()

    # Part 2 path | longer
    program = load_sorted()

    accumulator = 0
    current_position = "r"

    follow_instructions(program, current_position, accumulator)
  end

  def follow_instructions([], _current_position, accumulator), do: accumulator

  def follow_instructions([next_position | rest_path], current_position, accumulator) do
    accumulator = accumulator + position_between_two(current_position, next_position)

    follow_instructions(rest_path, next_position, accumulator)
  end

  def position_between_two(current_position, next_position) do
    # colors simply speaking
    waypoints = ["r", "o", "y", "g", "b", "v"]

    current_value = Enum.find_index(waypoints, fn color -> color == current_position end)
    next_value = Enum.find_index(waypoints, &(&1 == next_position))

    position_difference = next_value - current_value

    if position_difference > 0 do
      position_difference
    else
      position_difference + 6
    end
  end
end
