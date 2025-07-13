defmodule SchoolPortal.Courses.Attendance do
  use Ecto.Schema
  import Ecto.Changeset

  schema "attendances" do
    field :date, :date
    field :present, :boolean, default: false
    field :course_id, :id
    field :student_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(attendance, attrs) do
    attendance
    |> cast(attrs, [:present, :date])
    |> validate_required([:present, :date])
  end
end
