defmodule SchoolPortalWeb.MarkLive.Show do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(%{"id" => id}, _, socket) do
    {:noreply,
     socket
     |> assign(:page_title, page_title(socket.assigns.live_action))
     |> assign(:mark, Courses.get_mark!(id))}
  end

  defp page_title(:show), do: "Show Mark"
  defp page_title(:edit), do: "Edit Mark"
end
