defmodule SchoolPortalWeb.EnrollmentLive.Index do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses
  alias SchoolPortal.Courses.Enrollment

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :enrollments, Courses.list_enrollments())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Enrollment")
    |> assign(:enrollment, Courses.get_enrollment!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Enrollment")
    |> assign(:enrollment, %Enrollment{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Enrollments")
    |> assign(:enrollment, nil)
  end

  @impl true
  def handle_info({SchoolPortalWeb.EnrollmentLive.FormComponent, {:saved, enrollment}}, socket) do
    {:noreply, stream_insert(socket, :enrollments, enrollment)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    enrollment = Courses.get_enrollment!(id)
    {:ok, _} = Courses.delete_enrollment(enrollment)

    {:noreply, stream_delete(socket, :enrollments, enrollment)}
  end
end
