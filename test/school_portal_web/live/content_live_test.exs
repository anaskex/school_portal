defmodule SchoolPortalWeb.ContentLiveTest do
  use SchoolPortalWeb.ConnCase

  import Phoenix.LiveViewTest
  import SchoolPortal.CoursesFixtures

  @create_attrs %{type: "some type", title: "some title", file_path: "some file_path"}
  @update_attrs %{type: "some updated type", title: "some updated title", file_path: "some updated file_path"}
  @invalid_attrs %{type: nil, title: nil, file_path: nil}

  defp create_content(_) do
    content = content_fixture()
    %{content: content}
  end

  describe "Index" do
    setup [:create_content]

    test "lists all contents", %{conn: conn, content: content} do
      {:ok, _index_live, html} = live(conn, ~p"/contents")

      assert html =~ "Listing Contents"
      assert html =~ content.type
    end

    test "saves new content", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/contents")

      assert index_live |> element("a", "New Content") |> render_click() =~
               "New Content"

      assert_patch(index_live, ~p"/contents/new")

      assert index_live
             |> form("#content-form", content: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#content-form", content: @create_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/contents")

      html = render(index_live)
      assert html =~ "Content created successfully"
      assert html =~ "some type"
    end

    test "updates content in listing", %{conn: conn, content: content} do
      {:ok, index_live, _html} = live(conn, ~p"/contents")

      assert index_live |> element("#contents-#{content.id} a", "Edit") |> render_click() =~
               "Edit Content"

      assert_patch(index_live, ~p"/contents/#{content}/edit")

      assert index_live
             |> form("#content-form", content: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert index_live
             |> form("#content-form", content: @update_attrs)
             |> render_submit()

      assert_patch(index_live, ~p"/contents")

      html = render(index_live)
      assert html =~ "Content updated successfully"
      assert html =~ "some updated type"
    end

    test "deletes content in listing", %{conn: conn, content: content} do
      {:ok, index_live, _html} = live(conn, ~p"/contents")

      assert index_live |> element("#contents-#{content.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#contents-#{content.id}")
    end
  end

  describe "Show" do
    setup [:create_content]

    test "displays content", %{conn: conn, content: content} do
      {:ok, _show_live, html} = live(conn, ~p"/contents/#{content}")

      assert html =~ "Show Content"
      assert html =~ content.type
    end

    test "updates content within modal", %{conn: conn, content: content} do
      {:ok, show_live, _html} = live(conn, ~p"/contents/#{content}")

      assert show_live |> element("a", "Edit") |> render_click() =~
               "Edit Content"

      assert_patch(show_live, ~p"/contents/#{content}/show/edit")

      assert show_live
             |> form("#content-form", content: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert show_live
             |> form("#content-form", content: @update_attrs)
             |> render_submit()

      assert_patch(show_live, ~p"/contents/#{content}")

      html = render(show_live)
      assert html =~ "Content updated successfully"
      assert html =~ "some updated type"
    end
  end
end
