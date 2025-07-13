defmodule SchoolPortal.Repo.Migrations.CreateCategories do
  use Ecto.Migration

  def change do
    create table(:categories) do
      add :name, :string
      add :hod_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:categories, [:hod_id])
  end
end
