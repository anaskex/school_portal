defmodule SchoolPortalWeb.TeacherDashboardLive.Index do
  use SchoolPortalWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <h1 class="text-xl font-bold">Teacher Dashboard</h1>
    """
  end
end
