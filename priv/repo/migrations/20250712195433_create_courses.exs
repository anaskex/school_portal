defmodule SchoolPortal.Repo.Migrations.CreateCourses do
  use Ecto.Migration

  def change do
    create table(:courses) do
      add :title, :string
      add :description, :text
      add :category_id, references(:categories, on_delete: :nothing)
      add :teacher_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:courses, [:category_id])
    create index(:courses, [:teacher_id])
  end
end
