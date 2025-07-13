defmodule SchoolPortal.Courses.Course do
  use Ecto.Schema
  import Ecto.Changeset

  schema "courses" do
    field :description, :string
    field :title, :string
    field :category_id, :id
    field :teacher_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(course, attrs) do
    course
    |> cast(attrs, [:title, :description])
    |> validate_required([:title, :description])
  end
end
