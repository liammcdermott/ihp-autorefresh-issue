module Web.View.Foo.New where
import Web.View.Prelude

data NewView = NewView { foo :: Foo }

instance View NewView where
    html NewView { .. } = [hsx|
        {breadcrumb}
        <h1>New Foo</h1>
        {renderForm foo}
    |]
        where
            breadcrumb = renderBreadcrumb
                [ breadcrumbLink "Foos" FoosAction
                , breadcrumbText "New Foo"
                ]

renderForm :: Foo -> Html
renderForm foo = formFor foo [hsx|
    
    {submitButton}

|]