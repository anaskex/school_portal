defmodule SchoolPortal.Repo.Migrations.CreateContents do
  use Ecto.Migration

  def change do
    create table(:contents) do
      add :title, :string
      add :type, :string
      add :file_path, :string
      add :course_id, references(:courses, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:contents, [:course_id])
  end
end
