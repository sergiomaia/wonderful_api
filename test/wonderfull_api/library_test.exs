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

  test "create_author/1 saves an author" do
    assert {:ok, author} = Library.create_author(%{name: "Jane Austen"})
    assert author.name == "Jane Austen"
  end

  test "create_author/1 does not allow duplicated names" do
    {:ok, _} = Library.create_author(%{name: "Jane Austen"})

    assert {:error, changeset} = Library.create_author(%{name: "Jane Austen"})
    assert %{name: ["has already been taken"]} = errors_on(changeset)
  end

  test "books with the same author share the record" do
    {:ok, first} = Library.create_book(%{title: "Emma", author: "Jane Austen"})
    {:ok, second} = Library.create_book(%{title: "Persuasion", author: "Jane Austen"})

    assert first.author_id == second.author_id
  end
end
