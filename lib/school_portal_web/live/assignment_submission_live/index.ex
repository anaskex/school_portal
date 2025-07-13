defmodule SchoolPortalWeb.AssignmentSubmissionLive.Index do
  use SchoolPortalWeb, :live_view

  alias SchoolPortal.Courses
  alias SchoolPortal.Courses.AssignmentSubmission

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :assignment_submissions, Courses.list_assignment_submissions())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Assignment submission")
    |> assign(:assignment_submission, Courses.get_assignment_submission!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Assignment submission")
    |> assign(:assignment_submission, %AssignmentSubmission{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Assignment submissions")
    |> assign(:assignment_submission, nil)
  end

  @impl true
  def handle_info({SchoolPortalWeb.AssignmentSubmissionLive.FormComponent, {:saved, assignment_submission}}, socket) do
    {:noreply, stream_insert(socket, :assignment_submissions, assignment_submission)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    assignment_submission = Courses.get_assignment_submission!(id)
    {:ok, _} = Courses.delete_assignment_submission(assignment_submission)

    {:noreply, stream_delete(socket, :assignment_submissions, assignment_submission)}
  end
end
