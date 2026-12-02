defmodule Day do
  def load() do
    case File.read("input1.txt") do
      {:ok, body} ->
        body
        |> String.split("\n", trim: true)

      {:error, _} ->
        IO.puts("Couldn't open the file.")
    end
  end

  # Part 1
  def multiply_most_frequent_three do
    ids = load()

    # Enum.frequencies can solve it too. Trying manual approach though.

    frequencies(ids, %{})
    |> Enum.sort(fn {_key, first_value}, {_s_key, second_value} -> first_value > second_value end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {id, _frequency}, acc -> String.to_integer(id) * acc end)
  end

  # Part 2
  def multiply_least_frequent_three do
    ids = load()

    frequencies(ids, %{})
    |> Enum.sort(fn {_key, first_value}, {_s_key, second_value} -> first_value > second_value end)
    |> Enum.take(-3)
    |> Enum.reduce(1, fn {id, _frequency}, acc -> String.to_integer(id) * acc end)
  end

  def frequencies([], common_ids), do: common_ids

  def frequencies([id | rest_ids], common_ids) do
    updated_common_ids =
      case Map.fetch(common_ids, id) do
        {:ok, _amount} ->
          {_prev_amount, updated_common_ids} =
            Map.get_and_update(common_ids, id, fn current_value ->
              {current_value, current_value + 1}
            end)

          updated_common_ids

        :error ->
          Map.put_new(common_ids, id, 1)
      end

    frequencies(rest_ids, updated_common_ids)
  end
end
