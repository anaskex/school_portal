defmodule SchoolPortal.Repo.Migrations.CreateEnrollments do
  use Ecto.Migration

  def change do
    create table(:enrollments) do
      add :course_id, references(:courses, on_delete: :nothing)
      add :student_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:enrollments, [:course_id])
    create index(:enrollments, [:student_id])
  end
end
