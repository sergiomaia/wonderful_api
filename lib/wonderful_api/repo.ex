defmodule WonderfulApi.Repo do
  use Ecto.Repo,
    otp_app: :wonderful_api,
    adapter: Ecto.Adapters.Postgres
end
