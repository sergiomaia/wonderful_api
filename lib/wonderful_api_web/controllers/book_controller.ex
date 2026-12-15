defmodule WonderfulApiWeb.BookController do
  use WonderfulApiWeb, :controller

  alias WonderfulApi.Library
  action_fallback WonderfulApiWeb.FallbackController

  def index(conn, params) do
    books = Library.list_books(params)
    render(conn, :index, books: books, meta: Library.pagination(params))
  end

  def show(conn, %{"id" => id}) do
    book = Library.get_book!(id)
    render(conn, :show, book: book)
  end

  def create(conn, %{"book" => book_params}) do
    with {:ok, book} <- Library.create_book(book_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/books/#{book}")
      |> render(:show, book: book)
    end
  end

  def update(conn, %{"id" => id, "book" => book_params}) do
    book = Library.get_book!(id)

    with {:ok, book} <- Library.update_book(book, book_params) do
      render(conn, :show, book: book)
    end
  end

  def delete(conn, %{"id" => id}) do
    book = Library.get_book!(id)

    with {:ok, _book} <- Library.delete_book(book) do
      send_resp(conn, :no_content, "")
    end
  end
end
