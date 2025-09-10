defmodule ExampleWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :example

  socket("/live", Phoenix.LiveView.Socket)

  plug(ExampleWeb.Router)
end
