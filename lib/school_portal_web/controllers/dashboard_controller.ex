defmodule SchoolPortalWeb.DashboardController do
  use SchoolPortalWeb, :controller

  def index(conn, _params) do
    user = conn.assigns.current_user

    case user.role do
      :admin -> redirect(conn, to: ~p"/admin/dashboard")
      :hod -> redirect(conn, to: ~p"/hod/dashboard")
      :teacher -> redirect(conn, to: ~p"/teacher/dashboard")
      :student -> redirect(conn, to: ~p"/student/dashboard")
    end
  end
end
