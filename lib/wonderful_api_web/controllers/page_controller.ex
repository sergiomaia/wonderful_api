defmodule WonderfulApiWeb.PageController do
  use WonderfulApiWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
