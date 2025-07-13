defmodule SchoolPortalWeb.AdminDashboardLive.Show do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Dashboards

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(%{"id" => id}, _, socket) do
    {:noreply,
     socket
     |> assign(:page_title, page_title(socket.assigns.live_action))
     |> assign(:admin_dashboard, Dashboards.get_admin_dashboard!(id))}
  end

  defp page_title(:show), do: "Show Admin dashboard"
  defp page_title(:edit), do: "Edit Admin dashboard"
end
