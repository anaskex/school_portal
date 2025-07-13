defmodule SchoolPortal.Repo.Migrations.CreateMarks do
  use Ecto.Migration

  def change do
    create table(:marks) do
      add :assessment_type, :string
      add :score, :integer
      add :course_id, references(:courses, on_delete: :nothing)
      add :student_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:marks, [:course_id])
    create index(:marks, [:student_id])
  end
end
