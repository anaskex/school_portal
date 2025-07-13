defmodule SchoolPortal.Courses.Enrollment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "enrollments" do

    field :course_id, :id
    field :student_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(enrollment, attrs) do
    enrollment
    |> cast(attrs, [])
    |> validate_required([])
  end
end
