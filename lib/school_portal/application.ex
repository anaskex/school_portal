defmodule SchoolPortal.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SchoolPortalWeb.Telemetry,
      SchoolPortal.Repo,
      {DNSCluster, query: Application.get_env(:school_portal, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SchoolPortal.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: SchoolPortal.Finch},
      # Start a worker by calling: SchoolPortal.Worker.start_link(arg)
      # {SchoolPortal.Worker, arg},
      # Start to serve requests, typically the last entry
      SchoolPortalWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SchoolPortal.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SchoolPortalWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
