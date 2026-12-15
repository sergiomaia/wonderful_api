defmodule WonderfulApiWeb.BookJSON do
  alias WonderfulApi.Library.Book

  def index(%{books: books, meta: meta}) do
    %{data: for(book <- books, do: data(book)), meta: meta}
  end

  def show(%{book: book}) do
    %{data: data(book)}
  end

  defp data(%Book{} = book) do
    %{id: book.id, title: book.title, author: book.author.name, status: book.status}
  end
end
