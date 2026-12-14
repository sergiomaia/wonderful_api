defmodule WonderfulApiWeb.ChangesetJSON do
  def error(%{changeset: changeset}) do
    %{errors: Ecto.Changeset.traverse_errors(changeset, fn {message, _opts} -> message end)}
  end
end
