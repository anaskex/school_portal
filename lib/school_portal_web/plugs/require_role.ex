defmodule SchoolPortalWeb.Plugs.RequireRole do
  import Plug.Conn
  import Phoenix.Controller

  @behaviour Plug

  def init(roles), do: roles

  def call(conn, required_roles) do
    user = conn.assigns[:current_user]

    cond do
      user && user.role in required_roles ->
        conn

      user ->
        conn
        |> put_flash(:error, "You are not authorized to access this page.")
        |> redirect(to: "/")
        |> halt()

      true ->
        conn
        |> put_flash(:error, "Please log in to continue.")
        |> redirect(to: "/users/log_in")
        |> halt()
    end
  end
end
