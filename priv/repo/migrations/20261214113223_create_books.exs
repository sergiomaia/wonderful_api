defmodule WonderfulApi.Repo.Migrations.CreateBooks do
  use Ecto.Migration

  def change do
    create table(:books) do
      add :title, :string, null: false
      add :author, :string, null: false
      add :status, :string, null: false, default: "to_read"

      timestamps(type: :utc_datetime)
    end
  end
end
