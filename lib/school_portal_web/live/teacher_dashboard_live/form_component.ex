defmodule SchoolPortalWeb.TeacherDashboardLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Dashboards

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage teacher_dashboard records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="teacher_dashboard-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >

        <:actions>
          <.button phx-disable-with="Saving...">Save Teacher dashboard</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{teacher_dashboard: teacher_dashboard} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Dashboards.change_teacher_dashboard(teacher_dashboard))
     end)}
  end

  @impl true
  def handle_event("validate", %{"teacher_dashboard" => teacher_dashboard_params}, socket) do
    changeset = Dashboards.change_teacher_dashboard(socket.assigns.teacher_dashboard, teacher_dashboard_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"teacher_dashboard" => teacher_dashboard_params}, socket) do
    save_teacher_dashboard(socket, socket.assigns.action, teacher_dashboard_params)
  end

  defp save_teacher_dashboard(socket, :edit, teacher_dashboard_params) do
    case Dashboards.update_teacher_dashboard(socket.assigns.teacher_dashboard, teacher_dashboard_params) do
      {:ok, teacher_dashboard} ->
        notify_parent({:saved, teacher_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Teacher dashboard updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_teacher_dashboard(socket, :new, teacher_dashboard_params) do
    case Dashboards.create_teacher_dashboard(teacher_dashboard_params) do
      {:ok, teacher_dashboard} ->
        notify_parent({:saved, teacher_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Teacher dashboard created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
