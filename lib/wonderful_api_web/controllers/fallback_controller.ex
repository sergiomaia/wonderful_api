defmodule WonderfulApiWeb.FallbackController do
  use WonderfulApiWeb, :controller

  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> put_view(json: WonderfulApiWeb.ChangesetJSON)
    |> render(:error, changeset: changeset)
  end
end
