# LiveForm

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed
by adding `live_form` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:live_form, "~> 0.1.0"}
  ]
end
```

## Usage

Not there yet but this is the end state:

```elixir
live_form :user do
  field first_name!: :string
  field last_name!: :string

  one :address! do
    field address_line_1!: :string
    field address_line_1: :string
    field city! :string
    field state! :string
    field zip_code!: :string, format: ~r/\d{5}/
  end

  many :phone_numbers do
    field type!: {Ecto.Enum, values: [:home, :cell]}
    field number!: :string
  end
end
```

And then in your LiveView module you can call:

```elixir
user_form(%{})
```

To generate the `%Phoenix.HTML.Form` struct for the form.

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/live_form>.
