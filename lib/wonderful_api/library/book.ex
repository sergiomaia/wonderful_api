defmodule WonderfulApi.Library.Book do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :title, :string
    belongs_to :author, WonderfulApi.Library.Author, on_replace: :nilify
    field :status, Ecto.Enum, values: [:to_read, :reading, :read], default: :to_read

    timestamps(type: :utc_datetime)
  end

  def changeset(book, attrs) do
    book
    |> cast(attrs, [:title, :status])
    |> validate_required([:title, :status])
  end
end
