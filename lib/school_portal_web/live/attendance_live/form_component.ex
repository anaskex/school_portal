defmodule SchoolPortalWeb.AttendanceLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Courses

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage attendance records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="attendance-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >
        <.input field={@form[:present]} type="checkbox" label="Present" />
        <.input field={@form[:date]} type="date" label="Date" />
        <:actions>
          <.button phx-disable-with="Saving...">Save Attendance</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{attendance: attendance} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Courses.change_attendance(attendance))
     end)}
  end

  @impl true
  def handle_event("validate", %{"attendance" => attendance_params}, socket) do
    changeset = Courses.change_attendance(socket.assigns.attendance, attendance_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"attendance" => attendance_params}, socket) do
    save_attendance(socket, socket.assigns.action, attendance_params)
  end

  defp save_attendance(socket, :edit, attendance_params) do
    case Courses.update_attendance(socket.assigns.attendance, attendance_params) do
      {:ok, attendance} ->
        notify_parent({:saved, attendance})

        {:noreply,
         socket
         |> put_flash(:info, "Attendance updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_attendance(socket, :new, attendance_params) do
    case Courses.create_attendance(attendance_params) do
      {:ok, attendance} ->
        notify_parent({:saved, attendance})

        {:noreply,
         socket
         |> put_flash(:info, "Attendance created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
