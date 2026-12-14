defmodule WonderfulApi.Library.Book do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :title, :string
    field :author, :string
    field :status, Ecto.Enum, values: [:to_read, :reading, :read], default: :to_read

    timestamps(type: :utc_datetime)
  end

  def changeset(book, attrs) do
    book
    |> cast(attrs, [:title, :author, :status])
    |> validate_required([:title, :author, :status])
  end
end
