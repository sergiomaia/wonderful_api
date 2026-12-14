defmodule WonderfulApiWeb.BookControllerTest do
  use WonderfulApiWeb.ConnCase

  alias WonderfulApi.Library

  setup do
    {:ok, book} = Library.create_book(%{title: "Dune", author: "Frank Herbert"})
    %{book: book}
  end

  test "GET /api/books lists books", %{conn: conn, book: book} do
    conn = get(conn, ~p"/api/books")

    assert [%{"id" => id, "title" => "Dune"}] = json_response(conn, 200)["data"]
    assert id == book.id
  end

  test "GET /api/books filters by status", %{conn: conn} do
    {:ok, _} = Library.create_book(%{title: "Emma", author: "Jane Austen", status: "reading"})

    conn = get(conn, ~p"/api/books?status=reading")

    assert [%{"title" => "Emma"}] = json_response(conn, 200)["data"]
  end

  test "GET /api/books returns 400 for unknown status", %{conn: conn} do
    assert_error_sent 400, fn -> get(conn, ~p"/api/books?status=lost") end
  end

  test "GET /api/books/:id shows a book", %{conn: conn, book: book} do
    conn = get(conn, ~p"/api/books/#{book.id}")

    assert %{"title" => "Dune", "status" => "to_read"} = json_response(conn, 200)["data"]
  end

  test "GET /api/books/:id returns 404 when missing", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, ~p"/api/books/0") end
  end

  test "POST /api/books creates a book", %{conn: conn} do
    conn = post(conn, ~p"/api/books", book: %{title: "Emma", author: "Jane Austen"})

    assert %{"title" => "Emma", "status" => "to_read"} = json_response(conn, 201)["data"]
  end

  test "POST /api/books returns errors with invalid data", %{conn: conn} do
    conn = post(conn, ~p"/api/books", book: %{title: ""})

    assert %{"title" => _, "author" => _} = json_response(conn, 422)["errors"]
  end

  test "PATCH /api/books/:id updates a book", %{conn: conn, book: book} do
    conn = patch(conn, ~p"/api/books/#{book.id}", book: %{status: "reading"})

    assert %{"status" => "reading"} = json_response(conn, 200)["data"]
  end

  test "PATCH /api/books/:id rejects invalid status", %{conn: conn, book: book} do
    conn = patch(conn, ~p"/api/books/#{book.id}", book: %{status: "lost"})

    assert %{"status" => _} = json_response(conn, 422)["errors"]
  end

  test "DELETE /api/books/:id removes a book", %{conn: conn, book: book} do
    conn = delete(conn, ~p"/api/books/#{book.id}")

    assert response(conn, 204)
    assert Library.list_books() == []
  end
end
