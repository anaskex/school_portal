defmodule SchoolPortalWeb.MarkLive.Index do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses
  alias SchoolPortal.Courses.Mark

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :marks, Courses.list_marks())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Mark")
    |> assign(:mark, Courses.get_mark!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Mark")
    |> assign(:mark, %Mark{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Marks")
    |> assign(:mark, nil)
  end

  @impl true
  def handle_info({SchoolPortalWeb.MarkLive.FormComponent, {:saved, mark}}, socket) do
    {:noreply, stream_insert(socket, :marks, mark)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    mark = Courses.get_mark!(id)
    {:ok, _} = Courses.delete_mark(mark)

    {:noreply, stream_delete(socket, :marks, mark)}
  end
end
