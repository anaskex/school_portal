defmodule SchoolPortalWeb.AssignmentSubmissionLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.CoursesFixtures

  @create_attrs %{file_path: "some file_path"}
  @update_attrs %{file_path: "some updated file_path"}
  @invalid_attrs %{file_path: nil}

  defp create_assignment_submission(_) do
    assignment_submission = assignment_submission_fixture()
    %{assignment_submission: assignment_submission}
  end

  describe "Index" do
    setup [:create_assignment_submission]

    test "lists all assignment_submissions", %{conn: conn, assignment_submission: assignment_submission} do
      {:ok, _index_live, html} = live(conn, ~p"/assignment_submissions")

      assert html =~ "Listing Assignment submissions"
      assert html =~ assignment_submission.file_path
    end

    test "saves new assignment_submission", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/assignment_submissions")

      assert index_live |> element("a", "New Assignment submission") |> render_click() =~
               "New Assignment submission"

      assert_patch(index_live, ~p"/assignment_submissions/new")

      assert index_live
             |> form("#assignment_submission-form", assignment_submission: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#assignment_submission-form", assignment_submission: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/assignment_submissions")

      html = render(index_live)
      assert html =~ "Assignment submission created successfully"
      assert html =~ "some file_path"
    end

    test "updates assignment_submission in listing", %{conn: conn, assignment_submission: assignment_submission} do
      {:ok, index_live, _html} = live(conn, ~p"/assignment_submissions")

      assert index_live |> element("#assignment_submissions-#{assignment_submission.id} a", "Edit") |> render_click() =~
               "Edit Assignment submission"

      assert_patch(index_live, ~p"/assignment_submissions/#{assignment_submission}/edit")

      assert index_live
             |> form("#assignment_submission-form", assignment_submission: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#assignment_submission-form", assignment_submission: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/assignment_submissions")

      html = render(index_live)
      assert html =~ "Assignment submission updated successfully"
      assert html =~ "some updated file_path"
    end

    test "deletes assignment_submission in listing", %{conn: conn, assignment_submission: assignment_submission} do
      {:ok, index_live, _html} = live(conn, ~p"/assignment_submissions")

      assert index_live |> element("#assignment_submissions-#{assignment_submission.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#assignment_submissions-#{assignment_submission.id}")
    end
  end

  describe "Show" do
    setup [:create_assignment_submission]

    test "displays assignment_submission", %{conn: conn, assignment_submission: assignment_submission} do
      {:ok, _show_live, html} = live(conn, ~p"/assignment_submissions/#{assignment_submission}")

      assert html =~ "Show Assignment submission"
      assert html =~ assignment_submission.file_path
    end

    test "updates assignment_submission within modal", %{conn: conn, assignment_submission: assignment_submission} do
      {:ok, show_live, _html} = live(conn, ~p"/assignment_submissions/#{assignment_submission}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Assignment submission"

      assert_patch(show_live, ~p"/assignment_submissions/#{assignment_submission}/show/edit")

      assert show_live
             |> form("#assignment_submission-form", assignment_submission: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#assignment_submission-form", assignment_submission: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/assignment_submissions/#{assignment_submission}")

      html = render(show_live)
      assert html =~ "Assignment submission updated successfully"
      assert html =~ "some updated file_path"
    end
  end
end
