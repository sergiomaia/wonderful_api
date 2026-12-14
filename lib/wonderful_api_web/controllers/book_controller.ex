defmodule WonderfulApiWeb.BookController do
  use WonderfulApiWeb, :controller

  alias WonderfulApi.Library

  def index(conn, _params) do
    books = Library.list_books()
    render(conn, :index, books: books)
  end

  def show(conn, %{"id" => id}) do
    book = Library.get_book!(id)
    render(conn, :show, book: book)
  end
end
