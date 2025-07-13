defmodule SchoolPortalWeb.MarkLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Courses

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage mark records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="mark-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >
        <.input field={@form[:assessment_type]} type="text" label="Assessment type" />
        <.input field={@form[:score]} type="number" label="Score" />
        <:actions>
          <.button phx-disable-with="Saving...">Save Mark</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{mark: mark} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Courses.change_mark(mark))
     end)}
  end

  @impl true
  def handle_event("validate", %{"mark" => mark_params}, socket) do
    changeset = Courses.change_mark(socket.assigns.mark, mark_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"mark" => mark_params}, socket) do
    save_mark(socket, socket.assigns.action, mark_params)
  end

  defp save_mark(socket, :edit, mark_params) do
    case Courses.update_mark(socket.assigns.mark, mark_params) do
      {:ok, mark} ->
        notify_parent({:saved, mark})

        {:noreply,
         socket
         |> put_flash(:info, "Mark updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_mark(socket, :new, mark_params) do
    case Courses.create_mark(mark_params) do
      {:ok, mark} ->
        notify_parent({:saved, mark})

        {:noreply,
         socket
         |> put_flash(:info, "Mark created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
