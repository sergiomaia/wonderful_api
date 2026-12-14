defmodule WonderfulApi.Library do
  import Ecto.Query

  alias WonderfulApi.Repo
  alias WonderfulApi.Library.Book

  def list_books do
    Book
    |> order_by(asc: :id)
    |> Repo.all()
  end

  def get_book!(id), do: Repo.get!(Book, id)

  def create_book(attrs) do
    %Book{}
    |> Book.changeset(attrs)
    |> Repo.insert()
  end
end
