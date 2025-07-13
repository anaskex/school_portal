defmodule SchoolPortalWeb.AttendanceLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.CoursesFixtures

  @create_attrs %{date: "2025-07-11", present: true}
  @update_attrs %{date: "2025-07-12", present: false}
  @invalid_attrs %{date: nil, present: false}

  defp create_attendance(_) do
    attendance = attendance_fixture()
    %{attendance: attendance}
  end

  describe "Index" do
    setup [:create_attendance]

    test "lists all attendances", %{conn: conn} do
      {:ok, _index_live, html} = live(conn, ~p"/attendances")

      assert html =~ "Listing Attendances"
    end

    test "saves new attendance", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/attendances")

      assert index_live |> element("a", "New Attendance") |> render_click() =~
               "New Attendance"

      assert_patch(index_live, ~p"/attendances/new")

      assert index_live
             |> form("#attendance-form", attendance: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#attendance-form", attendance: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/attendances")

      html = render(index_live)
      assert html =~ "Attendance created successfully"
    end

    test "updates attendance in listing", %{conn: conn, attendance: attendance} do
      {:ok, index_live, _html} = live(conn, ~p"/attendances")

      assert index_live |> element("#attendances-#{attendance.id} a", "Edit") |> render_click() =~
               "Edit Attendance"

      assert_patch(index_live, ~p"/attendances/#{attendance}/edit")

      assert index_live
             |> form("#attendance-form", attendance: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#attendance-form", attendance: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/attendances")

      html = render(index_live)
      assert html =~ "Attendance updated successfully"
    end

    test "deletes attendance in listing", %{conn: conn, attendance: attendance} do
      {:ok, index_live, _html} = live(conn, ~p"/attendances")

      assert index_live |> element("#attendances-#{attendance.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#attendances-#{attendance.id}")
    end
  end

  describe "Show" do
    setup [:create_attendance]

    test "displays attendance", %{conn: conn, attendance: attendance} do
      {:ok, _show_live, html} = live(conn, ~p"/attendances/#{attendance}")

      assert html =~ "Show Attendance"
    end

    test "updates attendance within modal", %{conn: conn, attendance: attendance} do
      {:ok, show_live, _html} = live(conn, ~p"/attendances/#{attendance}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Attendance"

      assert_patch(show_live, ~p"/attendances/#{attendance}/show/edit")

      assert show_live
             |> form("#attendance-form", attendance: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#attendance-form", attendance: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/attendances/#{attendance}")

      html = render(show_live)
      assert html =~ "Attendance updated successfully"
    end
  end
end
