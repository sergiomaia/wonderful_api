defmodule WonderfulApiWeb.HealthController do
  use WonderfulApiWeb, :controller

  def show(conn, _params) do
    json(conn, %{status: "ok"})
  end
end
