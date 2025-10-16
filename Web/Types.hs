module Web.Types where

import IHP.Prelude
import IHP.ModelSupport
import Generated.Types

data WebApplication = WebApplication deriving (Eq, Show)


data StaticController = WelcomeAction deriving (Eq, Show, Data)

data FooController
    = FoosAction
    | NewFooAction
    | ShowFooAction { fooId :: !(Id Foo) }
    | CreateFooAction
    | EditFooAction { fooId :: !(Id Foo) }
    | UpdateFooAction { fooId :: !(Id Foo) }
    | DeleteFooAction { fooId :: !(Id Foo) }
    deriving (Eq, Show, Data)
