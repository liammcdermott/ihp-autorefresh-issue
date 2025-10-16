module Web.View.Foo.Index where
import Web.View.Prelude

data IndexView = IndexView { foo :: [Foo] }

instance View IndexView where
    html IndexView { .. } = [hsx|
        {breadcrumb}

        <h1>Index<a href={pathTo NewFooAction} class="btn btn-primary ms-4">+ New</a></h1>
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th>Foo</th>
                        <th></th>
                        <th></th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>{forEach foo renderFoo}</tbody>
            </table>
            
        </div>
    |]
        where
            breadcrumb = renderBreadcrumb
                [ breadcrumbLink "Foos" FoosAction
                ]

renderFoo :: Foo -> Html
renderFoo foo = [hsx|
    <tr>
        <td>{foo}</td>
        <td><a href={ShowFooAction foo.id}>Show</a></td>
        <td><a href={EditFooAction foo.id} class="text-muted">Edit</a></td>
        <td><a href={DeleteFooAction foo.id} class="js-delete text-muted">Delete</a></td>
    </tr>
|]