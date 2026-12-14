defmodule WonderfulApi.Library do
  import Ecto.Query

  alias WonderfulApi.Repo
  alias WonderfulApi.Library.Book

  def list_books(filters \\ %{}) do
    Book
    |> filter_by_status(filters)
    |> order_by(asc: :id)
    |> Repo.all()
  end

  defp filter_by_status(query, %{"status" => status}) do
    where(query, [b], b.status == ^status)
  end

  defp filter_by_status(query, _filters), do: query

  def get_book!(id), do: Repo.get!(Book, id)

  def create_book(attrs) do
    %Book{}
    |> Book.changeset(attrs)
    |> Repo.insert()
  end

  def update_book(%Book{} = book, attrs) do
    book
    |> Book.changeset(attrs)
    |> Repo.update()
  end

  def delete_book(%Book{} = book), do: Repo.delete(book)
end
