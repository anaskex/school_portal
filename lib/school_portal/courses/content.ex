defmodule SchoolPortal.Courses.Content do
  use Ecto.Schema
  import Ecto.Changeset

  schema "contents" do
    field :type, :string
    field :title, :string
    field :file_path, :string
    field :course_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(content, attrs) do
    content
    |> cast(attrs, [:title, :type, :file_path])
    |> validate_required([:title, :type, :file_path])
  end
end
