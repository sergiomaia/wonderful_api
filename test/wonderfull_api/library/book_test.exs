defmodule WonderfulApi.Library.BookTest do
  use WonderfulApi.DataCase

  alias WonderfulApi.Library.Book

  test "valid with title" do
    assert Book.changeset(%Book{}, %{title: "Dune"}).valid?
  end

  test "requires title" do
    assert %{title: ["can't be blank"]} = errors_on(Book.changeset(%Book{}, %{}))
  end

  test "rejects unknown status" do
    changeset = Book.changeset(%Book{}, %{title: "Dune", author: "Frank Herbert", status: "lost"})

    assert %{status: ["is invalid"]} = errors_on(changeset)
  end
end
