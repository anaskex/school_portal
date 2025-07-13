defmodule SchoolPortalWeb.ContentLive.Index do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses
  alias SchoolPortal.Courses.Content

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :contents, Courses.list_contents())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Content")
    |> assign(:content, Courses.get_content!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Content")
    |> assign(:content, %Content{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Contents")
    |> assign(:content, nil)
  end

  @impl true
  def handle_info({SchoolPortalWeb.ContentLive.FormComponent, {:saved, content}}, socket) do
    {:noreply, stream_insert(socket, :contents, content)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    content = Courses.get_content!(id)
    {:ok, _} = Courses.delete_content(content)

    {:noreply, stream_delete(socket, :contents, content)}
  end
end
