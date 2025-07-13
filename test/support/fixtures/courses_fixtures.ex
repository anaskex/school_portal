defmodule SchoolPortal.CoursesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `SchoolPortal.Courses` context.
  """

  @doc """
  Generate a category.
  """
  def category_fixture(attrs \\ %{}) do
    {:ok, category} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> SchoolPortal.Courses.create_category()

    category
  end

  @doc """
  Generate a course.
  """
  def course_fixture(attrs \\ %{}) do
    {:ok, course} =
      attrs
      |> Enum.into(%{
        description: "some description",
        title: "some title"
      })
      |> SchoolPortal.Courses.create_course()

    course
  end

  @doc """
  Generate a enrollment.
  """
  def enrollment_fixture(attrs \\ %{}) do
    {:ok, enrollment} =
      attrs
      |> Enum.into(%{

      })
      |> SchoolPortal.Courses.create_enrollment()

    enrollment
  end

  @doc """
  Generate a content.
  """
  def content_fixture(attrs \\ %{}) do
    {:ok, content} =
      attrs
      |> Enum.into(%{
        file_path: "some file_path",
        title: "some title",
        type: "some type"
      })
      |> SchoolPortal.Courses.create_content()

    content
  end

  @doc """
  Generate a assignment_submission.
  """
  def assignment_submission_fixture(attrs \\ %{}) do
    {:ok, assignment_submission} =
      attrs
      |> Enum.into(%{
        file_path: "some file_path"
      })
      |> SchoolPortal.Courses.create_assignment_submission()

    assignment_submission
  end

  @doc """
  Generate a attendance.
  """
  def attendance_fixture(attrs \\ %{}) do
    {:ok, attendance} =
      attrs
      |> Enum.into(%{
        date: ~D[2025-07-11],
        present: true
      })
      |> SchoolPortal.Courses.create_attendance()

    attendance
  end

  @doc """
  Generate a mark.
  """
  def mark_fixture(attrs \\ %{}) do
    {:ok, mark} =
      attrs
      |> Enum.into(%{
        assessment_type: "some assessment_type",
        score: 42
      })
      |> SchoolPortal.Courses.create_mark()

    mark
  end
end
