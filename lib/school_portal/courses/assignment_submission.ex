defmodule SchoolPortal.Courses.AssignmentSubmission do
  use Ecto.Schema
  import Ecto.Changeset

  schema "assignment_submissions" do
    field :file_path, :string
    field :content_id, :id
    field :student_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(assignment_submission, attrs) do
    assignment_submission
    |> cast(attrs, [:file_path])
    |> validate_required([:file_path])
  end
end
