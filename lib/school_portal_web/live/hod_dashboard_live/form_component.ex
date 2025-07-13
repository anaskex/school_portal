defmodule SchoolPortalWeb.HodDashboardLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Dashboards

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage hod_dashboard records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="hod_dashboard-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >

        <:actions>
          <.button phx-disable-with="Saving...">Save Hod dashboard</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{hod_dashboard: hod_dashboard} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Dashboards.change_hod_dashboard(hod_dashboard))
     end)}
  end

  @impl true
  def handle_event("validate", %{"hod_dashboard" => hod_dashboard_params}, socket) do
    changeset = Dashboards.change_hod_dashboard(socket.assigns.hod_dashboard, hod_dashboard_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"hod_dashboard" => hod_dashboard_params}, socket) do
    save_hod_dashboard(socket, socket.assigns.action, hod_dashboard_params)
  end

  defp save_hod_dashboard(socket, :edit, hod_dashboard_params) do
    case Dashboards.update_hod_dashboard(socket.assigns.hod_dashboard, hod_dashboard_params) do
      {:ok, hod_dashboard} ->
        notify_parent({:saved, hod_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Hod dashboard updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_hod_dashboard(socket, :new, hod_dashboard_params) do
    case Dashboards.create_hod_dashboard(hod_dashboard_params) do
      {:ok, hod_dashboard} ->
        notify_parent({:saved, hod_dashboard})

        {:noreply,
         socket
         |> put_flash(:info, "Hod dashboard created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
