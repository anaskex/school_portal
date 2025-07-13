defmodule SchoolPortalWeb.AttendanceLive.Index do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses
  alias SchoolPortal.Courses.Attendance

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :attendances, Courses.list_attendances())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Attendance")
    |> assign(:attendance, Courses.get_attendance!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Attendance")
    |> assign(:attendance, %Attendance{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Attendances")
    |> assign(:attendance, nil)
  end

  @impl true
  def handle_info({SchoolPortalWeb.AttendanceLive.FormComponent, {:saved, attendance}}, socket) do
    {:noreply, stream_insert(socket, :attendances, attendance)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    attendance = Courses.get_attendance!(id)
    {:ok, _} = Courses.delete_attendance(attendance)

    {:noreply, stream_delete(socket, :attendances, attendance)}
  end
end
