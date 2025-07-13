defmodule SchoolPortalWeb.Router do
  use SchoolPortalWeb, :router

  import SchoolPortalWeb.UserAuth
  import SchoolPortalWeb.Plugs.RequireRole

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {SchoolPortalWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_user
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", SchoolPortalWeb do
    pipe_through :browser

    get "/", PageController, :home
  end

  pipeline :require_admin do
    plug SchoolPortalWeb.Plugs.RequireRole, [:admin]
  end

  pipeline :require_teacher do
    plug SchoolPortalWeb.Plugs.RequireRole, [:teacher, :admin]
  end

  pipeline :require_hod do
    plug SchoolPortalWeb.Plugs.RequireRole, [:hod, :admin]
  end

  pipeline :require_student do
    plug SchoolPortalWeb.Plugs.RequireRole, [:student, :admin]
  end

  # Other scopes may use custom stacks.
  # scope "/api", SchoolPortalWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:school_portal, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: SchoolPortalWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  ## Authentication routes

  scope "/", SchoolPortalWeb do
    pipe_through [:browser, :redirect_if_user_is_authenticated]

    live_session :redirect_if_user_is_authenticated,
      on_mount: [{SchoolPortalWeb.UserAuth, :redirect_if_user_is_authenticated}] do
      live "/users/register", UserRegistrationLive, :new
      live "/users/log_in", UserLoginLive, :new
      live "/users/reset_password", UserForgotPasswordLive, :new
      live "/users/reset_password/:token", UserResetPasswordLive, :edit
    end

    post "/users/log_in", UserSessionController, :create
  end

  scope "/", SchoolPortalWeb do
    pipe_through [:browser, :require_authenticated_user]

    get "/dashboard", DashboardController, :index

    live_session :require_authenticated_user,
      on_mount: [{SchoolPortalWeb.UserAuth, :ensure_authenticated}] do
      live "/users/settings", UserSettingsLive, :edit
      live "/users/settings/confirm_email/:token", UserSettingsLive, :confirm_email
    end
  end

  scope "/", SchoolPortalWeb do
    pipe_through [:browser]

    delete "/users/log_out", UserSessionController, :delete

    live_session :current_user,
      on_mount: [{SchoolPortalWeb.UserAuth, :mount_current_user}] do
      live "/users/confirm/:token", UserConfirmationLive, :edit
      live "/users/confirm", UserConfirmationInstructionsLive, :new

      # Admin-only section
      scope "/admin", as: :admin do
        pipe_through [:require_authenticated_user, :require_admin]

        live "/dashboard", AdminDashboardLive, :index

        live "/courses", CourseLive.Index, :index
        live "/courses/new", CourseLive.Index, :new
        live "/courses/:id/edit", CourseLive.Index, :edit

        live "/courses/:id", CourseLive.Show, :show
        live "/courses/:id/show/edit", CourseLive.Show, :edit

        live "/categories", CategoryLive.Index, :index
        live "/categories/new", CategoryLive.Index, :new
        live "/categories/:id/edit", CategoryLive.Index, :edit

        live "/categories/:id", CategoryLive.Show, :show
        live "/categories/:id/show/edit", CategoryLive.Show, :edit

        live "/enrollments", EnrollmentLive.Index, :index
        live "/enrollments/new", EnrollmentLive.Index, :new
        live "/enrollments/:id/edit", EnrollmentLive.Index, :edit

        live "/enrollments/:id", EnrollmentLive.Show, :show
        live "/enrollments/:id/show/edit", EnrollmentLive.Show, :edit

        live "/contents", ContentLive.Index, :index
        live "/contents/new", ContentLive.Index, :new
        live "/contents/:id/edit", ContentLive.Index, :edit

        live "/contents/:id", ContentLive.Show, :show
        live "/contents/:id/show/edit", ContentLive.Show, :edit

        live "/assignment_submissions", AssignmentSubmissionLive.Index, :index
        live "/assignment_submissions/new", AssignmentSubmissionLive.Index, :new
        live "/assignment_submissions/:id/edit", AssignmentSubmissionLive.Index, :edit

        live "/assignment_submissions/:id", AssignmentSubmissionLive.Show, :show
        live "/assignment_submissions/:id/show/edit", AssignmentSubmissionLive.Show, :edit

        live "/attendances", AttendanceLive.Index, :index
        live "/attendances/new", AttendanceLive.Index, :new
        live "/attendances/:id/edit", AttendanceLive.Index, :edit

        live "/attendances/:id", AttendanceLive.Show, :show
        live "/attendances/:id/show/edit", AttendanceLive.Show, :edit

        live "/marks", MarkLive.Index, :index
        live "/marks/new", MarkLive.Index, :new
        live "/marks/:id/edit", MarkLive.Index, :edit

        live "/marks/:id", MarkLive.Show, :show
        live "/marks/:id/show/edit", MarkLive.Show, :edit
      end

      # Teacher-only section
      scope "/teacher", as: :teacher do
        pipe_through [:require_authenticated_user, :require_teacher]

        live "/dashboard", TeacherDashboardLive, :index

        live "/courses", CourseLive.Index, :index

        live "/attendances", AttendanceLive.Index, :index
        live "/attendances/new", AttendanceLive.Index, :new
        live "/attendances/:id/edit", AttendanceLive.Index, :edit

        live "/attendances/:id", AttendanceLive.Show, :show
        live "/attendances/:id/show/edit", AttendanceLive.Show, :edit

        live "/marks", MarkLive.Index, :index
        live "/marks/new", MarkLive.Index, :new
        live "/marks/:id/edit", MarkLive.Index, :edit

        live "/marks/:id", MarkLive.Show, :show
        live "/marks/:id/show/edit", MarkLive.Show, :edit
      end

      # HOD access
      scope "/hod", as: :hod do
        pipe_through [:require_authenticated_user, :require_hod]

        live "/dashboard", HodDashboardLive, :index

        live "/categories", CategoryLive.Index, :index
        live "/courses", CourseLive.Index, :index
      end

      # Student area
      scope "/student", as: :student do
        pipe_through [:require_authenticated_user, :require_student]

        live "/dashboard", StudentDashboardLive, :index

        live "/courses", CourseLive.Index, :index
        live "/marks", MarkLive.Index, :index
        live "/assignments", AssignmentSubmissionLive.Index, :index

        live "/assignment_submissions", AssignmentSubmissionLive.Index, :index
        live "/assignment_submissions/new", AssignmentSubmissionLive.Index, :new
        live "/assignment_submissions/:id/edit", AssignmentSubmissionLive.Index, :edit

        live "/assignment_submissions/:id", AssignmentSubmissionLive.Show, :show
        live "/assignment_submissions/:id/show/edit", AssignmentSubmissionLive.Show, :edit
      end
    end
  end
end
