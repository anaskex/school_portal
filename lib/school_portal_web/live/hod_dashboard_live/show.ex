defmodule SchoolPortalWeb.HodDashboardLive.Show do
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
     |> assign(:hod_dashboard, Dashboards.get_hod_dashboard!(id))}
  end

  defp page_title(:show), do: "Show Hod dashboard"
  defp page_title(:edit), do: "Edit Hod dashboard"
end
