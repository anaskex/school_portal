defmodule SchoolPortalWeb.AdminDashboardLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Dashboards

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage admin_dashboard records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="admin_dashboard-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >

        <:actions>
          <.button phx-disable-with="Saving...">Save Admin dashboard</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{admin_dashboard: admin_dashboard} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Dashboards.change_admin_dashboard(admin_dashboard))
     end)}
  end

  @impl true
  def handle_event("validate", %{"admin_dashboard" => admin_dashboard_params}, socket) do
    changeset = Dashboards.change_admin_dashboard(socket.assigns.admin_dashboard, admin_dashboard_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"admin_dashboard" => admin_dashboard_params}, socket) do
    save_admin_dashboard(socket, socket.assigns.action, admin_dashboard_params)
  end

  defp save_admin_dashboard(socket, :edit, admin_dashboard_params) do
    case Dashboards.update_admin_dashboard(socket.assigns.admin_dashboard, admin_dashboard_params) do
      {:ok, admin_dashboard} ->
        notify_parent({:saved, admin_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Admin dashboard updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_admin_dashboard(socket, :new, admin_dashboard_params) do
    case Dashboards.create_admin_dashboard(admin_dashboard_params) do
      {:ok, admin_dashboard} ->
        notify_parent({:saved, admin_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Admin dashboard created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
