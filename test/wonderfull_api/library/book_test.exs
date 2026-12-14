defmodule WonderfulApi.Library.BookTest do
  use WonderfulApi.DataCase

  alias WonderfulApi.Library.Book

  test "valid with title and author" do
    changeset = Book.changeset(%Book{}, %{title: "Dune", author: "Frank Herbert"})

    assert changeset.valid?
  end

  test "requires title and author" do
    changeset = Book.changeset(%Book{}, %{})

    assert %{title: ["can't be blank"], author: ["can't be blank"]} = errors_on(changeset)
  end

  test "rejects unknown status" do
    changeset = Book.changeset(%Book{}, %{title: "Dune", author: "Frank Herbert", status: "lost"})

    assert %{status: ["is invalid"]} = errors_on(changeset)
  end
end
