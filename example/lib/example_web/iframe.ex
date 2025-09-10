defmodule ExampleWeb.Iframe do
  use Kino.JS

  def new(source) do
    Kino.JS.new(__MODULE__, source)
  end

  asset "main.js" do
    height = Application.compile_env(:example, :iframe_height, "200px")

    """
    export function init(ctx, source) {
      var iframe = document.createElement("iframe")
      iframe.setAttribute("src", source)
      iframe.style.width = "100%"
      iframe.style.height = "#{height}"
      iframe.style.border = "0"
      ctx.root.appendChild(iframe)
    }
    """
  end
end
