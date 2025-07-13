defmodule SchoolPortalWeb.HodDashboardLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.DashboardsFixtures

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  defp create_hod_dashboard(_) do
    hod_dashboard = hod_dashboard_fixture()
    %{hod_dashboard: hod_dashboard}
  end

  describe "Index" do
    setup [:create_hod_dashboard]

    test "lists all hod_dashboards", %{conn: conn} do
      {:ok, _index_live, html} = live(conn, ~p"/hod_dashboards")

      assert html =~ "Listing Hod dashboards"
    end

    test "saves new hod_dashboard", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/hod_dashboards")

      assert index_live |> element("a", "New Hod dashboard") |> render_click() =~
               "New Hod dashboard"

      assert_patch(index_live, ~p"/hod_dashboards/new")

      assert index_live
             |> form("#hod_dashboard-form", hod_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#hod_dashboard-form", hod_dashboard: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/hod_dashboards")

      html = render(index_live)
      assert html =~ "Hod dashboard created successfully"
    end

    test "updates hod_dashboard in listing", %{conn: conn, hod_dashboard: hod_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/hod_dashboards")

      assert index_live |> element("#hod_dashboards-#{hod_dashboard.id} a", "Edit") |> render_click() =~
               "Edit Hod dashboard"

      assert_patch(index_live, ~p"/hod_dashboards/#{hod_dashboard}/edit")

      assert index_live
             |> form("#hod_dashboard-form", hod_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#hod_dashboard-form", hod_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/hod_dashboards")

      html = render(index_live)
      assert html =~ "Hod dashboard updated successfully"
    end

    test "deletes hod_dashboard in listing", %{conn: conn, hod_dashboard: hod_dashboard} do
      {:ok, index_live, _html} = live(conn, ~p"/hod_dashboards")

      assert index_live |> element("#hod_dashboards-#{hod_dashboard.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#hod_dashboards-#{hod_dashboard.id}")
    end
  end

  describe "Show" do
    setup [:create_hod_dashboard]

    test "displays hod_dashboard", %{conn: conn, hod_dashboard: hod_dashboard} do
      {:ok, _show_live, html} = live(conn, ~p"/hod_dashboards/#{hod_dashboard}")

      assert html =~ "Show Hod dashboard"
    end

    test "updates hod_dashboard within modal", %{conn: conn, hod_dashboard: hod_dashboard} do
      {:ok, show_live, _html} = live(conn, ~p"/hod_dashboards/#{hod_dashboard}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Hod dashboard"

      assert_patch(show_live, ~p"/hod_dashboards/#{hod_dashboard}/show/edit")

      assert show_live
             |> form("#hod_dashboard-form", hod_dashboard: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#hod_dashboard-form", hod_dashboard: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/hod_dashboards/#{hod_dashboard}")

      html = render(show_live)
      assert html =~ "Hod dashboard updated successfully"
    end
  end
end
