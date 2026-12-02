defmodule Day do
  def load() do
    [ranges, fruits] =
      File.read!("input5.txt")
      |> String.split("\n\n", trim: true)
      |> Enum.map(&String.split(&1, "\n", trim: true))

    ranges =
      Enum.map(ranges, &String.split(&1, "-", trim: true))
      |> Enum.map(fn [range_start, range_end] ->
        {String.to_integer(range_start), String.to_integer(range_end)}
      end)

    fruits = Enum.map(fruits, &String.to_integer(&1))

    {ranges, fruits}
  end

  # Part 1
  def fresh_fruits_count() do
    {ranges, fruits} = load()

    Enum.filter(fruits, fn fruit_id ->
      Enum.map(ranges, fn {range_start, range_end} ->
        fruit_id in range_start..range_end
      end)
      |> Enum.any?()
    end)
    |> length()
  end

  # Part 2
  # 362793443143109 too high
  # 363570111746745 too high
  def fresh_fruits_ranges() do
    {ranges, _fruits} = load()

    ranges = Enum.sort_by(ranges, fn {start_range, end_range} -> {start_range, end_range} end)

    IO.inspect(length(ranges), label: "length(ranges)")

    unique_ranges =
      Enum.filter(ranges, fn range ->
        rest_ranges = List.delete(ranges, range)

        {range_start_id, range_end_id} = range

        Enum.map(rest_ranges, fn {range_start, range_end} ->
          range_start_id not in range_start..range_end &&
            range_end_id not in range_start..range_end
        end)
        |> Enum.all?()
      end)

    IO.inspect(length(unique_ranges), label: "length(unique_ranges)")

    all_unique =
      unique_ranges
      |> Enum.map(fn {range_start, range_end} -> range_end - range_start + 1 end)
      |> Enum.sum()

    non_unique_ranges = Enum.filter(ranges, &(&1 not in unique_ranges))

    unified_ranges =
      unify_ranges(non_unique_ranges, nil, [])
      |> Enum.map(fn {range_start, range_end} -> range_end - range_start + 1 end)
      |> Enum.sum()

    # IO.inspect(non_unique_ranges, label: "non_unique_ranges")
    IO.inspect(unify_ranges(non_unique_ranges, nil, []), label: "lengit")

    # Too slow

    #   Enum.map(non_unique_ranges, fn {range_start, range_end} ->
    #     range_start..range_end
    #   end)
    #   |> Enum.concat()
    #   |> Enum.uniq()
    #   |> length()

    all_unique + unified_ranges
  end

  def unify_ranges([], nil, new_range), do: new_range
  def unify_ranges([], current, new_range), do: [current | new_range]

  def unify_ranges(ranges, nil, new_range) do
    unify_ranges(tl(ranges), hd(ranges), new_range)
  end

  def unify_ranges([next | rest], current, new_range) do
    # IO.inspect(current, label: "current in check")
    {first, last} = current
    {next_first, next_last} = next

    if last >= next_first do
      # IO.inspect(current, label: "go back ")
      unify_ranges(rest, {first, max(last, next_last)}, new_range)
    else
      # IO.inspect(current, label: "current on update")
      unify_ranges([next | rest], nil, [current | new_range])
    end

    # If in range, but it back as a new first one

    # Else put value to the new one
  end
end
