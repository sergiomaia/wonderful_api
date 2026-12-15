defmodule WonderfulApi.Library do
  import Ecto.Query

  alias WonderfulApi.Repo
  alias WonderfulApi.Library.Author
  alias WonderfulApi.Library.Book

  def list_books(params \\ %{}) do
    %{page: page, per_page: per_page} = pagination(params)

    Book
    |> filter_by_status(params)
    |> order_by(asc: :id)
    |> limit(^per_page)
    |> offset(^((page - 1) * per_page))
    |> preload(:author)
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

  def get_book!(id), do: Book |> Repo.get!(id) |> Repo.preload(:author)

  def create_book(attrs), do: save_book(%Book{}, attrs)

  def update_book(%Book{} = book, attrs), do: save_book(book, attrs)

  defp save_book(book, attrs) do
    book
    |> Book.changeset(attrs)
    |> put_author(attrs)
    |> Repo.insert_or_update()
  end

  defp put_author(changeset, attrs) do
    case Map.get(attrs, "author", Map.get(attrs, :author)) do
      name when is_binary(name) and name != "" ->
        author = Repo.get_by(Author, name: name) || Author.changeset(%Author{}, %{name: name})
        Ecto.Changeset.put_assoc(changeset, :author, author)

      nil when not is_nil(changeset.data.author_id) ->
        changeset

      _ ->
        Ecto.Changeset.add_error(changeset, :author, "can't be blank")
    end
  end

  def delete_book(%Book{} = book), do: Repo.delete(book)

  alias WonderfulApi.Library.Author

  def create_author(attrs) do
    %Author{}
    |> Author.changeset(attrs)
    |> Repo.insert()
  end
end
