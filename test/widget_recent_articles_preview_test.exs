defmodule Bonfire.Articles.WidgetRecentArticlesPreviewTest do
  @moduledoc "The recent articles widget loads only what its cards show; what the preview needs besides is loaded when it opens."
  use Bonfire.Articles.ConnCase, async: false
  use Bonfire.Common.E
  import Bonfire.Articles.Fake

  alias Bonfire.Articles

  @title "Article to preview from the widget"

  setup do
    Process.put([:bonfire, Bonfire.Web.Views.DashboardLive, :widgets], main: [:recent_articles])

    account = fake_account!()
    me = fake_user!(account)
    author = fake_user!(fake_account!())

    fake_article!(author, "public", %{
      post_content: %{name: @title, html_body: "The excerpt of the article"}
    })

    # the widget's default limit, so the cached list is the one the dashboard reads
    Articles.list_recent(me, 5, cache: :reset)
    on_exit(fn -> Articles.list_recent(nil, 5, cache: :reset) end)

    {:ok, conn: conn(user: me, account: account), me: me, author: author}
  end

  test "the list loads no subject, which the cards don't show", %{me: me} do
    assert [%{activity: activity} | _] = Articles.list_recent(me, 5, cache: :refresh)
    assert e(activity, :object, :post_content, :name, nil) == @title
    assert %Ecto.Association.NotLoaded{} = activity.subject
  end

  test "a card renders, and opens a preview with the author's avatar", %{
    conn: conn,
    author: author
  } do
    conn
    |> visit("/dashboard")
    |> wait_async()
    |> assert_has("[data-id=recent_articles] [data-role=name]", text: @title)
    |> assert_has("[data-id=recent_articles] [data-role=summary]",
      text: "The excerpt of the article"
    )
    |> unwrap(fn view ->
      # the event the client hook pushes on a click
      view
      |> with_target("[data-id=recent_articles] [id*='open_preview']")
      |> render_hook("open", %{})

      render(view)
    end)
    |> assert_has("#preview_content", text: @title)
    |> assert_has("#preview_content [data-id=subject_avatar][data-subject-id='#{author.id}']")
  end
end
