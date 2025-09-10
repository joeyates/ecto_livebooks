defmodule ExampleWeb.Router do
  use Phoenix.Router, helpers: false

  import Plug.Conn
  import Phoenix.Controller
  import Phoenix.LiveView.Router

  pipeline :browser do
    plug(:accepts, ["html"])
  end

  scope "/", ExampleWeb do
    pipe_through(:browser)

    live("/form", FormLive, :index)
    live("/validate", ValidateLive, :index)
  end
end
