defmodule SchoolPortalWeb.MarkLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.CoursesFixtures

  @create_attrs %{assessment_type: "some assessment_type", score: 42}
  @update_attrs %{assessment_type: "some updated assessment_type", score: 43}
  @invalid_attrs %{assessment_type: nil, score: nil}

  defp create_mark(_) do
    mark = mark_fixture()
    %{mark: mark}
  end

  describe "Index" do
    setup [:create_mark]

    test "lists all marks", %{conn: conn, mark: mark} do
      {:ok, _index_live, html} = live(conn, ~p"/marks")

      assert html =~ "Listing Marks"
      assert html =~ mark.assessment_type
    end

    test "saves new mark", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/marks")

      assert index_live |> element("a", "New Mark") |> render_click() =~
               "New Mark"

      assert_patch(index_live, ~p"/marks/new")

      assert index_live
             |> form("#mark-form", mark: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#mark-form", mark: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/marks")

      html = render(index_live)
      assert html =~ "Mark created successfully"
      assert html =~ "some assessment_type"
    end

    test "updates mark in listing", %{conn: conn, mark: mark} do
      {:ok, index_live, _html} = live(conn, ~p"/marks")

      assert index_live |> element("#marks-#{mark.id} a", "Edit") |> render_click() =~
               "Edit Mark"

      assert_patch(index_live, ~p"/marks/#{mark}/edit")

      assert index_live
             |> form("#mark-form", mark: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#mark-form", mark: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/marks")

      html = render(index_live)
      assert html =~ "Mark updated successfully"
      assert html =~ "some updated assessment_type"
    end

    test "deletes mark in listing", %{conn: conn, mark: mark} do
      {:ok, index_live, _html} = live(conn, ~p"/marks")

      assert index_live |> element("#marks-#{mark.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#marks-#{mark.id}")
    end
  end

  describe "Show" do
    setup [:create_mark]

    test "displays mark", %{conn: conn, mark: mark} do
      {:ok, _show_live, html} = live(conn, ~p"/marks/#{mark}")

      assert html =~ "Show Mark"
      assert html =~ mark.assessment_type
    end

    test "updates mark within modal", %{conn: conn, mark: mark} do
      {:ok, show_live, _html} = live(conn, ~p"/marks/#{mark}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Mark"

      assert_patch(show_live, ~p"/marks/#{mark}/show/edit")

      assert show_live
             |> form("#mark-form", mark: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#mark-form", mark: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/marks/#{mark}")

      html = render(show_live)
      assert html =~ "Mark updated successfully"
      assert html =~ "some updated assessment_type"
    end
  end
end
