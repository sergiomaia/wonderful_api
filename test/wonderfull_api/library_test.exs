defmodule WonderfulApi.LibraryTest do
  use WonderfulApi.DataCase

  alias WonderfulApi.Library

  @attrs %{title: "Dune", author: "Frank Herbert"}

  test "create_book/1 saves a book with default status" do
    assert {:ok, book} = Library.create_book(@attrs)
    assert book.title == "Dune"
    assert book.status == :to_read
  end

  test "create_book/1 returns an error with invalid data" do
    assert {:error, %Ecto.Changeset{}} = Library.create_book(%{})
  end

  test "list_books/0 and get_book!/1 return saved books" do
    {:ok, book} = Library.create_book(@attrs)

    assert Library.list_books() == [book]
    assert Library.get_book!(book.id) == book
  end
end
