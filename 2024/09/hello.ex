defmodule Hello do
  def double({greeting, x}) do
    {greeting, 2 * x}
  end

  IO.inspect(Hello.double({"Hi", 4}))
end

