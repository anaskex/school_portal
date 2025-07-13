defmodule SchoolPortalWeb.StudentDashboardLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Dashboards

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage student_dashboard records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="student_dashboard-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >

        <:actions>
          <.button phx-disable-with="Saving...">Save Student dashboard</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{student_dashboard: student_dashboard} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Dashboards.change_student_dashboard(student_dashboard))
     end)}
  end

  @impl true
  def handle_event("validate", %{"student_dashboard" => student_dashboard_params}, socket) do
    changeset = Dashboards.change_student_dashboard(socket.assigns.student_dashboard, student_dashboard_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"student_dashboard" => student_dashboard_params}, socket) do
    save_student_dashboard(socket, socket.assigns.action, student_dashboard_params)
  end

  defp save_student_dashboard(socket, :edit, student_dashboard_params) do
    case Dashboards.update_student_dashboard(socket.assigns.student_dashboard, student_dashboard_params) do
      {:ok, student_dashboard} ->
        notify_parent({:saved, student_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Student dashboard updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_student_dashboard(socket, :new, student_dashboard_params) do
    case Dashboards.create_student_dashboard(student_dashboard_params) do
      {:ok, student_dashboard} ->
        notify_parent({:saved, student_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Student dashboard created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
