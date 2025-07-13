defmodule SchoolPortal.Repo.Migrations.CreateAttendances do
  use Ecto.Migration

  def change do
    create table(:attendances) do
      add :present, :boolean, default: false, null: false
      add :date, :date
      add :course_id, references(:courses, on_delete: :nothing)
      add :student_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:attendances, [:course_id])
    create index(:attendances, [:student_id])
  end
end
