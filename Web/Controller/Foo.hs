module Web.Controller.Foo where

import Web.Controller.Prelude
import Web.View.Foo.Index
import Web.View.Foo.New
import Web.View.Foo.Edit
import Web.View.Foo.Show
import IHP.AutoRefresh (autoRefresh)
import Application.Script.Prelude (redirectTo)

instance Controller FooController where
    action FoosAction = do
        foo <- query @Foo |> fetch
        render IndexView { .. }

    action NewFooAction = do
        let foo = newRecord
        render NewView { .. }

    action ShowFooAction { fooId } = autoRefresh do
        foo <- fetch fooId
        if not foo.bar
        then render ShowView { .. }
        else redirectTo WelcomeAction

    action EditFooAction { fooId } = do
        foo <- fetch fooId
        render EditView { .. }

    action UpdateFooAction { fooId } = do
        foo <- fetch fooId
        foo
            |> buildFoo
            |> ifValid \case
                Left foo -> render EditView { .. }
                Right foo -> do
                    foo <- foo |> updateRecord
                    setSuccessMessage "Foo updated"
                    redirectTo EditFooAction { .. }

    action CreateFooAction = do
        let foo = newRecord @Foo
        foo
            |> buildFoo
            |> ifValid \case
                Left foo -> render NewView { .. } 
                Right foo -> do
                    foo <- foo |> createRecord
                    setSuccessMessage "Foo created"
                    redirectTo FoosAction

    action DeleteFooAction { fooId } = do
        foo <- fetch fooId
        deleteRecord foo
        setSuccessMessage "Foo deleted"
        redirectTo FoosAction

buildFoo foo = foo
    |> fill @'[]
