defmodule RumblWeb.SessionController do
  use RumblWeb, :controller

  import Phoenix.Component, only: [to_form: 2]

  def new(conn, _params) do
    render(conn, :new, form: to_form(%{}, as: :session))
  end

  def create(conn, %{"session" => %{"username" => username, "password" => password}}) do
    case Rumbl.Accounts.authenticate_by_username_and_pass(username, password) do
      {:ok, user} ->
        conn
        |> RumblWeb.Auth.login(user)
        |> put_flash(:info, "Bem-vinda, #{user.name}!")
        |> redirect(to: ~p"/")

      {:error, _reason} ->
        conn
        |> put_flash(:error, "Usuário ou senha inválidos")
        |> render(:new, form: to_form(%{}, as: :session))
    end
  end

  def delete(conn, _params) do
    conn
    |> RumblWeb.Auth.logout()
    |> put_flash(:info, "Você saiu da sua conta")
    |> redirect(to: ~p"/")
  end
end
