defmodule SchoolPortal.Repo.Migrations.CreateAssignmentSubmissions do
  use Ecto.Migration

  def change do
    create table(:assignment_submissions) do
      add :file_path, :string
      add :content_id, references(:contents, on_delete: :nothing)
      add :student_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:assignment_submissions, [:content_id])
    create index(:assignment_submissions, [:student_id])
  end
end
