defmodule SchoolPortalWeb.AdminDashboardLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.DashboardsFixtures

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  defp create_admin_dashboard(_) do
    admin_dashboard = admin_dashboard_fixture()
    %{admin_dashboard: admin_dashboard}
  end

  describe "Index" do
    setup [:create_admin_dashboard]

    test "lists all admin_dashboards", %{conn: conn} do
      {:ok, _index_live, html} = live(conn, ~p"/admin_dashboards")

      assert html =~ "Listing Admin dashboards"
    end

    test "saves new admin_dashboard", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/admin_dashboards")

      assert index_live |> element("a", "New Admin dashboard") |> render_click() =~
               "New Admin dashboard"

      assert_patch(index_live, ~p"/admin_dashboards/new")

      assert index_live
             |> form("#admin_dashboard-form", admin_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#admin_dashboard-form", admin_dashboard: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/admin_dashboards")

      html = render(index_live)
      assert html =~ "Admin dashboard created successfully"
    end

    test "updates admin_dashboard in listing", %{conn: conn, admin_dashboard: admin_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/admin_dashboards")

      assert index_live |> element("#admin_dashboards-#{admin_dashboard.id} a", "Edit") |> render_click() =~
               "Edit Admin dashboard"

      assert_patch(index_live, ~p"/admin_dashboards/#{admin_dashboard}/edit")

      assert index_live
             |> form("#admin_dashboard-form", admin_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#admin_dashboard-form", admin_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/admin_dashboards")

      html = render(index_live)
      assert html =~ "Admin dashboard updated successfully"
    end

    test "deletes admin_dashboard in listing", %{conn: conn, admin_dashboard: admin_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/admin_dashboards")

      assert index_live |> element("#admin_dashboards-#{admin_dashboard.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#admin_dashboards-#{admin_dashboard.id}")
    end
  end

  describe "Show" do
    setup [:create_admin_dashboard]

    test "displays admin_dashboard", %{conn: conn, admin_dashboard: admin_dashboard} do
      {:ok, _show_live, html} = live(conn, ~p"/admin_dashboards/#{admin_dashboard}")

      assert html =~ "Show Admin dashboard"
    end

    test "updates admin_dashboard within modal", %{conn: conn, admin_dashboard: admin_dashboard} do
      {:ok, show_live, _html} = live(conn, ~p"/admin_dashboards/#{admin_dashboard}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Admin dashboard"

      assert_patch(show_live, ~p"/admin_dashboards/#{admin_dashboard}/show/edit")

      assert show_live
             |> form("#admin_dashboard-form", admin_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#admin_dashboard-form", admin_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/admin_dashboards/#{admin_dashboard}")

      html = render(show_live)
      assert html =~ "Admin dashboard updated successfully"
    end
  end
end
