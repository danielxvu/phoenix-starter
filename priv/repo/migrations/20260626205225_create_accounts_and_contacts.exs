defmodule ElixirServiceTemplate.Repo.Migrations.CreateAccountsAndContacts do
  use Ecto.Migration

  def change do
    create table(:accounts) do
      add :name, :string, null: false
      add :slug, :string, null: false
    end

    create unique_index(:accounts, [:slug])

    create table(:contacts) do
      add :account_id, references(:accounts), null: false
      add :name, :string, null: false
      add :slug, :string, null: false
      add :notes, :text, default: ""
    end

    create unique_index(:contacts, [:account_id, :slug])
  end
end
