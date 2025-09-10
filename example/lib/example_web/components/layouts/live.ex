defmodule ExampleWeb.Layouts.Live do
  use Phoenix.Component

  # import Phoenix.Controller, only: [get_csrf_token: 0, view_module: 1, view_template: 1]
  def render("live.html", assigns) do
    ~H"""
    <!DOCTYPE html>
    <script src="https://cdn.jsdelivr.net/npm/phoenix@1.8.1/priv/static/phoenix.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/phoenix_live_view@1.1.11/priv/static/phoenix_live_view.min.js"></script>
    <%= @inner_content %>
    <script>
      const liveSocket = new window.LiveView.LiveSocket("/live", window.Phoenix.Socket)
      liveSocket.connect()
    </script>
    """
  end
end
