defmodule Bonfire.Articles.ConnCase do
  @moduledoc "Test setup for tests that go through pages, as a visitor or signed in."

  use ExUnit.CaseTemplate

  using do
    quote do
      import Plug.Conn
      import Phoenix.ConnTest

      import Bonfire.UI.Common.Testing.Helpers

      import Phoenix.LiveViewTest, except: [open_browser: 1, open_browser: 2]

      import PhoenixTest

      use Bonfire.Common.Utils

      # The default endpoint for testing
      @endpoint Application.compile_env!(:bonfire, :endpoint_module)

      @moduletag :ui
    end
  end

  setup tags do
    Bonfire.Common.Test.Interactive.setup_test_repo(tags)

    :ok
  end
end
