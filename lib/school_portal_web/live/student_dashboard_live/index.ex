defmodule SchoolPortalWeb.StudentDashboardLive.Index do
  use SchoolPortalWeb, :live_view

  

  def mount(_params, _session, socket) do
    user = socket.assigns.current_user
    courses = Courses.list_enrollments_for_student(user.id)
    marks = Courses.list_marks_for_student(user.id)

    {:ok, assign(socket, courses: courses, marks: marks)}
  end

  def render(assigns) do
    ~H"""
    <h1 class="text-xl font-bold">Student Dashboard</h1>

    <h2 class="mt-6 text-lg">Enrolled Courses</h2>
    <ul>
      <%= for course <- @courses do %>
        <li>{course.title} - <.link navigate={~p"/courses/#{course.id}"}>View</.link></li>
      <% end %>
    </ul>

    <h2 class="mt-6 text-lg">Marks</h2>
    <ul>
      <%= for mark <- @marks do %>
        <li>{mark.course.title}: {mark.score} ({mark.assessment_type})</li>
      <% end %>
    </ul>
    """
  end
end
