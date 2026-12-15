defmodule WonderfulApi.Library do
  import Ecto.Query

  alias WonderfulApi.Repo
  alias WonderfulApi.Library.Book

  def list_books(params \\ %{}) do
    %{page: page, per_page: per_page} = pagination(params)

    Book
    |> filter_by_status(params)
    |> order_by(asc: :id)
    |> limit(^per_page)
    |> offset(^((page - 1) * per_page))
    |> Repo.all()
  end

  def pagination(params) do
    %{
      page: positive_integer(params["page"], 1),
      per_page: min(positive_integer(params["per_page"], 20), 100)
    }
  end

  defp positive_integer(value, default) when is_binary(value) do
    case Integer.parse(value) do
      {number, ""} when number > 0 -> number
      _ -> default
    end
  end

  defp positive_integer(_value, default), do: default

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

  alias WonderfulApi.Library.Author

  def create_author(attrs) do
    %Author{}
    |> Author.changeset(attrs)
    |> Repo.insert()
  end
end
