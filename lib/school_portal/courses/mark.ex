defmodule SchoolPortal.Courses.Mark do
  use Ecto.Schema
  import Ecto.Changeset

  schema "marks" do
    field :assessment_type, :string
    field :score, :integer
    field :course_id, :id
    field :student_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(mark, attrs) do
    mark
    |> cast(attrs, [:assessment_type, :score])
    |> validate_required([:assessment_type, :score])
  end
end
