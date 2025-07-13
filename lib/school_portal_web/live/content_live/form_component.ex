defmodule SchoolPortalWeb.ContentLive.FormComponent do
  use SchoolPortalWeb, :live_component

  alias SchoolPortal.Courses

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.header>
        {@title}
        <:subtitle>Use this form to manage content records in your database.</:subtitle>
      </.header>

      <.simple_form
        for={@form}
        id="content-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
      >
        <.input field={@form[:title]} type="text" label="Title" />
        <.input field={@form[:type]} type="text" label="Type" />
        <.input field={@form[:file_path]} type="text" label="File path" />
        <:actions>
          <.button phx-disable-with="Saving...">Save Content</.button>
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def update(%{content: content} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Courses.change_content(content))
     end)}
  end

  @impl true
  def handle_event("validate", %{"content" => content_params}, socket) do
    changeset = Courses.change_content(socket.assigns.content, content_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"content" => content_params}, socket) do
    save_content(socket, socket.assigns.action, content_params)
  end

  defp save_content(socket, :edit, content_params) do
    case Courses.update_content(socket.assigns.content, content_params) do
      {:ok, content} ->
        notify_parent({:saved, content})

        {:noreply,
         socket
         |> put_flash(:info, "Content updated successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_content(socket, :new, content_params) do
    case Courses.create_content(content_params) do
      {:ok, content} ->
        notify_parent({:saved, content})

        {:noreply,
         socket
         |> put_flash(:info, "Content created successfully")
         |> push_patch(to: socket.assigns.patch)}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
