module Web.View.Foo.Show where
import Web.View.Prelude

data ShowView = ShowView { foo :: Foo }

instance View ShowView where
    html ShowView { .. } = [hsx|
        {breadcrumb}
        <h1>Show Foo</h1>
        <p>{foo}</p>

    |]
        where
            breadcrumb = renderBreadcrumb
                            [ breadcrumbLink "Foos" FoosAction
                            , breadcrumbText "Show Foo"
                            ]