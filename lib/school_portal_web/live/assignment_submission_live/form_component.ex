defmodule SchoolPortalWeb.AssignmentSubmissionLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Courses

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage assignment_submission records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="assignment_submission-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >
        <.input field={@form[:file_path]} type="text" label="File path" />
        <:actions>
          <.button phx-disable-with="Saving...">Save Assignment submission</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{assignment_submission: assignment_submission} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Courses.change_assignment_submission(assignment_submission))
     end)}
  end

  @impl true
  def handle_event("validate", %{"assignment_submission" => assignment_submission_params}, socket) do
    changeset = Courses.change_assignment_submission(socket.assigns.assignment_submission, assignment_submission_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"assignment_submission" => assignment_submission_params}, socket) do
    save_assignment_submission(socket, socket.assigns.action, assignment_submission_params)
  end

  defp save_assignment_submission(socket, :edit, assignment_submission_params) do
    case Courses.update_assignment_submission(socket.assigns.assignment_submission, assignment_submission_params) do
      {:ok, assignment_submission} ->
        notify_parent({:saved, assignment_submission})

        {:noreply,
         socket
         |> put_flash(:info, "Assignment submission updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_assignment_submission(socket, :new, assignment_submission_params) do
    case Courses.create_assignment_submission(assignment_submission_params) do
      {:ok, assignment_submission} ->
        notify_parent({:saved, assignment_submission})

        {:noreply,
         socket
         |> put_flash(:info, "Assignment submission created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
