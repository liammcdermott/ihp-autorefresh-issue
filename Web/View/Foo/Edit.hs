module Web.View.Foo.Edit where
import Web.View.Prelude

data EditView = EditView { foo :: Foo }

instance View EditView where
    html EditView { .. } = [hsx|
        {breadcrumb}
        <h1>Edit Foo</h1>
        {renderForm foo}
    |]
        where
            breadcrumb = renderBreadcrumb
                [ breadcrumbLink "Foos" FoosAction
                , breadcrumbText "Edit Foo"
                ]

renderForm :: Foo -> Html
renderForm foo = formFor foo [hsx|
    
    {submitButton}

|]