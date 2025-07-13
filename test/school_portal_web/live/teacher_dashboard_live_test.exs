defmodule SchoolPortalWeb.TeacherDashboardLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.DashboardsFixtures

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  defp create_teacher_dashboard(_) do
    teacher_dashboard = teacher_dashboard_fixture()
    %{teacher_dashboard: teacher_dashboard}
  end

  describe "Index" do
    setup [:create_teacher_dashboard]

    test "lists all teacher_dashboards", %{conn: conn} do
      {:ok, _index_live, html} = live(conn, ~p"/teacher_dashboards")

      assert html =~ "Listing Teacher dashboards"
    end

    test "saves new teacher_dashboard", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/teacher_dashboards")

      assert index_live |> element("a", "New Teacher dashboard") |> render_click() =~
               "New Teacher dashboard"

      assert_patch(index_live, ~p"/teacher_dashboards/new")

      assert index_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/teacher_dashboards")

      html = render(index_live)
      assert html =~ "Teacher dashboard created successfully"
    end

    test "updates teacher_dashboard in listing", %{conn: conn, teacher_dashboard: teacher_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/teacher_dashboards")

      assert index_live |> element("#teacher_dashboards-#{teacher_dashboard.id} a", "Edit") |> render_click() =~
               "Edit Teacher dashboard"

      assert_patch(index_live, ~p"/teacher_dashboards/#{teacher_dashboard}/edit")

      assert index_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/teacher_dashboards")

      html = render(index_live)
      assert html =~ "Teacher dashboard updated successfully"
    end

    test "deletes teacher_dashboard in listing", %{conn: conn, teacher_dashboard: teacher_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/teacher_dashboards")

      assert index_live |> element("#teacher_dashboards-#{teacher_dashboard.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#teacher_dashboards-#{teacher_dashboard.id}")
    end
  end

  describe "Show" do
    setup [:create_teacher_dashboard]

    test "displays teacher_dashboard", %{conn: conn, teacher_dashboard: teacher_dashboard} do
      {:ok, _show_live, html} = live(conn, ~p"/teacher_dashboards/#{teacher_dashboard}")

      assert html =~ "Show Teacher dashboard"
    end

    test "updates teacher_dashboard within modal", %{conn: conn, teacher_dashboard: teacher_dashboard} do
      {:ok, show_live, _html} = live(conn, ~p"/teacher_dashboards/#{teacher_dashboard}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Teacher dashboard"

      assert_patch(show_live, ~p"/teacher_dashboards/#{teacher_dashboard}/show/edit")

      assert show_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#teacher_dashboard-form", teacher_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/teacher_dashboards/#{teacher_dashboard}")

      html = render(show_live)
      assert html =~ "Teacher dashboard updated successfully"
    end
  end
end
