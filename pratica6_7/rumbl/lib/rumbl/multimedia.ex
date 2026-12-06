# lib/rumbl/multimedia.ex
defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{id: "1", title: "Elixir Conf Keynote", url: "https://www.youtube.com/watch?v=lxYFOM3UJzo"},
      %Video{id: "2", title: "Phoenix Crash Course", url: "https://www.youtube.com/watch?v=hsYrr1OgQ28&list=PLbV6TI03ZWYXKCJePfD8G34hyWdW_WLFk"}
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end