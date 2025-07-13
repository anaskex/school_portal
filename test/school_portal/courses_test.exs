defmodule SchoolPortal.CoursesTest do
  use SchoolPortal.DataCase

  alias SchoolPortal.Courses

  describe "categories" do
    alias SchoolPortal.Courses.Category

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{name: nil}

    test "list_categories/0 returns all categories" do
      category = category_fixture()
      assert Courses.list_categories() == [category]
    end

    test "get_category!/1 returns the category with given id" do
      category = category_fixture()
      assert Courses.get_category!(category.id) == category
    end

    test "create_category/1 with valid data creates a category" do
      valid_attrs = %{name: "some name"}

      assert {:ok, %Category{} = category} = Courses.create_category(valid_attrs)
      assert category.name == "some name"
    end

    test "create_category/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_category(@invalid_attrs)
    end

    test "update_category/2 with valid data updates the category" do
      category = category_fixture()
      update_attrs = %{name: "some updated name"}

      assert {:ok, %Category{} = category} = Courses.update_category(category, update_attrs)
      assert category.name == "some updated name"
    end

    test "update_category/2 with invalid data returns error changeset" do
      category = category_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_category(category, @invalid_attrs)
      assert category == Courses.get_category!(category.id)
    end

    test "delete_category/1 deletes the category" do
      category = category_fixture()
      assert {:ok, %Category{}} = Courses.delete_category(category)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_category!(category.id) end
    end

    test "change_category/1 returns a category changeset" do
      category = category_fixture()
      assert %Ecto.Changeset{} = Courses.change_category(category)
    end
  end

  describe "courses" do
    alias SchoolPortal.Courses.Course

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{description: nil, title: nil}

    test "list_courses/0 returns all courses" do
      course = course_fixture()
      assert Courses.list_courses() == [course]
    end

    test "get_course!/1 returns the course with given id" do
      course = course_fixture()
      assert Courses.get_course!(course.id) == course
    end

    test "create_course/1 with valid data creates a course" do
      valid_attrs = %{description: "some description", title: "some title"}

      assert {:ok, %Course{} = course} = Courses.create_course(valid_attrs)
      assert course.description == "some description"
      assert course.title == "some title"
    end

    test "create_course/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_course(@invalid_attrs)
    end

    test "update_course/2 with valid data updates the course" do
      course = course_fixture()
      update_attrs = %{description: "some updated description", title: "some updated title"}

      assert {:ok, %Course{} = course} = Courses.update_course(course, update_attrs)
      assert course.description == "some updated description"
      assert course.title == "some updated title"
    end

    test "update_course/2 with invalid data returns error changeset" do
      course = course_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_course(course, @invalid_attrs)
      assert course == Courses.get_course!(course.id)
    end

    test "delete_course/1 deletes the course" do
      course = course_fixture()
      assert {:ok, %Course{}} = Courses.delete_course(course)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_course!(course.id) end
    end

    test "change_course/1 returns a course changeset" do
      course = course_fixture()
      assert %Ecto.Changeset{} = Courses.change_course(course)
    end
  end

  describe "enrollments" do
    alias SchoolPortal.Courses.Enrollment

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{}

    test "list_enrollments/0 returns all enrollments" do
      enrollment = enrollment_fixture()
      assert Courses.list_enrollments() == [enrollment]
    end

    test "get_enrollment!/1 returns the enrollment with given id" do
      enrollment = enrollment_fixture()
      assert Courses.get_enrollment!(enrollment.id) == enrollment
    end

    test "create_enrollment/1 with valid data creates a enrollment" do
      valid_attrs = %{}

      assert {:ok, %Enrollment{} = enrollment} = Courses.create_enrollment(valid_attrs)
    end

    test "create_enrollment/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_enrollment(@invalid_attrs)
    end

    test "update_enrollment/2 with valid data updates the enrollment" do
      enrollment = enrollment_fixture()
      update_attrs = %{}

      assert {:ok, %Enrollment{} = enrollment} = Courses.update_enrollment(enrollment, update_attrs)
    end

    test "update_enrollment/2 with invalid data returns error changeset" do
      enrollment = enrollment_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_enrollment(enrollment, @invalid_attrs)
      assert enrollment == Courses.get_enrollment!(enrollment.id)
    end

    test "delete_enrollment/1 deletes the enrollment" do
      enrollment = enrollment_fixture()
      assert {:ok, %Enrollment{}} = Courses.delete_enrollment(enrollment)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_enrollment!(enrollment.id) end
    end

    test "change_enrollment/1 returns a enrollment changeset" do
      enrollment = enrollment_fixture()
      assert %Ecto.Changeset{} = Courses.change_enrollment(enrollment)
    end
  end

  describe "contents" do
    alias SchoolPortal.Courses.Content

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{type: nil, title: nil, file_path: nil}

    test "list_contents/0 returns all contents" do
      content = content_fixture()
      assert Courses.list_contents() == [content]
    end

    test "get_content!/1 returns the content with given id" do
      content = content_fixture()
      assert Courses.get_content!(content.id) == content
    end

    test "create_content/1 with valid data creates a content" do
      valid_attrs = %{type: "some type", title: "some title", file_path: "some file_path"}

      assert {:ok, %Content{} = content} = Courses.create_content(valid_attrs)
      assert content.type == "some type"
      assert content.title == "some title"
      assert content.file_path == "some file_path"
    end

    test "create_content/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_content(@invalid_attrs)
    end

    test "update_content/2 with valid data updates the content" do
      content = content_fixture()
      update_attrs = %{type: "some updated type", title: "some updated title", file_path: "some updated file_path"}

      assert {:ok, %Content{} = content} = Courses.update_content(content, update_attrs)
      assert content.type == "some updated type"
      assert content.title == "some updated title"
      assert content.file_path == "some updated file_path"
    end

    test "update_content/2 with invalid data returns error changeset" do
      content = content_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_content(content, @invalid_attrs)
      assert content == Courses.get_content!(content.id)
    end

    test "delete_content/1 deletes the content" do
      content = content_fixture()
      assert {:ok, %Content{}} = Courses.delete_content(content)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_content!(content.id) end
    end

    test "change_content/1 returns a content changeset" do
      content = content_fixture()
      assert %Ecto.Changeset{} = Courses.change_content(content)
    end
  end

  describe "assignment_submissions" do
    alias SchoolPortal.Courses.AssignmentSubmission

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{file_path: nil}

    test "list_assignment_submissions/0 returns all assignment_submissions" do
      assignment_submission = assignment_submission_fixture()
      assert Courses.list_assignment_submissions() == [assignment_submission]
    end

    test "get_assignment_submission!/1 returns the assignment_submission with given id" do
      assignment_submission = assignment_submission_fixture()
      assert Courses.get_assignment_submission!(assignment_submission.id) == assignment_submission
    end

    test "create_assignment_submission/1 with valid data creates a assignment_submission" do
      valid_attrs = %{file_path: "some file_path"}

      assert {:ok, %AssignmentSubmission{} = assignment_submission} = Courses.create_assignment_submission(valid_attrs)
      assert assignment_submission.file_path == "some file_path"
    end

    test "create_assignment_submission/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_assignment_submission(@invalid_attrs)
    end

    test "update_assignment_submission/2 with valid data updates the assignment_submission" do
      assignment_submission = assignment_submission_fixture()
      update_attrs = %{file_path: "some updated file_path"}

      assert {:ok, %AssignmentSubmission{} = assignment_submission} = Courses.update_assignment_submission(assignment_submission, update_attrs)
      assert assignment_submission.file_path == "some updated file_path"
    end

    test "update_assignment_submission/2 with invalid data returns error changeset" do
      assignment_submission = assignment_submission_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_assignment_submission(assignment_submission, @invalid_attrs)
      assert assignment_submission == Courses.get_assignment_submission!(assignment_submission.id)
    end

    test "delete_assignment_submission/1 deletes the assignment_submission" do
      assignment_submission = assignment_submission_fixture()
      assert {:ok, %AssignmentSubmission{}} = Courses.delete_assignment_submission(assignment_submission)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_assignment_submission!(assignment_submission.id) end
    end

    test "change_assignment_submission/1 returns a assignment_submission changeset" do
      assignment_submission = assignment_submission_fixture()
      assert %Ecto.Changeset{} = Courses.change_assignment_submission(assignment_submission)
    end
  end

  describe "attendances" do
    alias SchoolPortal.Courses.Attendance

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{date: nil, present: nil}

    test "list_attendances/0 returns all attendances" do
      attendance = attendance_fixture()
      assert Courses.list_attendances() == [attendance]
    end

    test "get_attendance!/1 returns the attendance with given id" do
      attendance = attendance_fixture()
      assert Courses.get_attendance!(attendance.id) == attendance
    end

    test "create_attendance/1 with valid data creates a attendance" do
      valid_attrs = %{date: ~D[2025-07-11], present: true}

      assert {:ok, %Attendance{} = attendance} = Courses.create_attendance(valid_attrs)
      assert attendance.date == ~D[2025-07-11]
      assert attendance.present == true
    end

    test "create_attendance/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_attendance(@invalid_attrs)
    end

    test "update_attendance/2 with valid data updates the attendance" do
      attendance = attendance_fixture()
      update_attrs = %{date: ~D[2025-07-12], present: false}

      assert {:ok, %Attendance{} = attendance} = Courses.update_attendance(attendance, update_attrs)
      assert attendance.date == ~D[2025-07-12]
      assert attendance.present == false
    end

    test "update_attendance/2 with invalid data returns error changeset" do
      attendance = attendance_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_attendance(attendance, @invalid_attrs)
      assert attendance == Courses.get_attendance!(attendance.id)
    end

    test "delete_attendance/1 deletes the attendance" do
      attendance = attendance_fixture()
      assert {:ok, %Attendance{}} = Courses.delete_attendance(attendance)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_attendance!(attendance.id) end
    end

    test "change_attendance/1 returns a attendance changeset" do
      attendance = attendance_fixture()
      assert %Ecto.Changeset{} = Courses.change_attendance(attendance)
    end
  end

  describe "marks" do
    alias SchoolPortal.Courses.Mark

    import SchoolPortal.CoursesFixtures

    @invalid_attrs %{assessment_type: nil, score: nil}

    test "list_marks/0 returns all marks" do
      mark = mark_fixture()
      assert Courses.list_marks() == [mark]
    end

    test "get_mark!/1 returns the mark with given id" do
      mark = mark_fixture()
      assert Courses.get_mark!(mark.id) == mark
    end

    test "create_mark/1 with valid data creates a mark" do
      valid_attrs = %{assessment_type: "some assessment_type", score: 42}

      assert {:ok, %Mark{} = mark} = Courses.create_mark(valid_attrs)
      assert mark.assessment_type == "some assessment_type"
      assert mark.score == 42
    end

    test "create_mark/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Courses.create_mark(@invalid_attrs)
    end

    test "update_mark/2 with valid data updates the mark" do
      mark = mark_fixture()
      update_attrs = %{assessment_type: "some updated assessment_type", score: 43}

      assert {:ok, %Mark{} = mark} = Courses.update_mark(mark, update_attrs)
      assert mark.assessment_type == "some updated assessment_type"
      assert mark.score == 43
    end

    test "update_mark/2 with invalid data returns error changeset" do
      mark = mark_fixture()
      assert {:error, %Ecto.Changeset{}} = Courses.update_mark(mark, @invalid_attrs)
      assert mark == Courses.get_mark!(mark.id)
    end

    test "delete_mark/1 deletes the mark" do
      mark = mark_fixture()
      assert {:ok, %Mark{}} = Courses.delete_mark(mark)
      assert_raise Ecto.NoResultsError, fn -> Courses.get_mark!(mark.id) end
    end

    test "change_mark/1 returns a mark changeset" do
      mark = mark_fixture()
      assert %Ecto.Changeset{} = Courses.change_mark(mark)
    end
  end
end
