defmodule WonderfulApi.Repo.Migrations.LinkBooksToAuthors do
  use Ecto.Migration

  def up do
    alter table(:books) do
      add :author_id, references(:authors, on_delete: :restrict)
    end

    execute """
    INSERT INTO authors (name, inserted_at, updated_at)
    SELECT DISTINCT author, now() AT TIME ZONE 'utc', now() AT TIME ZONE 'utc' FROM books
    ON CONFLICT (name) DO NOTHING
    """

    execute "UPDATE books SET author_id = authors.id FROM authors WHERE authors.name = books.author"

    alter table(:books) do
      modify :author_id, :bigint, null: false
      remove :author
    end

    create index(:books, [:author_id])
  end

  def down do
    alter table(:books) do
      add :author, :string
    end

    execute "UPDATE books SET author = authors.name FROM authors WHERE authors.id = books.author_id"

    alter table(:books) do
      modify :author, :string, null: false
      remove :author_id
    end
  end
end
