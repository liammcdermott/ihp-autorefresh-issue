module Web.FrontController where

import IHP.RouterPrelude
import Web.Controller.Prelude
import Web.View.Layout (defaultLayout)

-- Controller Imports
import Web.Controller.Foo
import Web.Controller.Static

instance FrontController WebApplication where
    controllers = 
        [ startPage FoosAction
        -- Generator Marker
        , parseRoute @FooController
        , parseRoute @StaticController
        ]

instance InitControllerContext WebApplication where
    initContext = do
        setLayout defaultLayout
        initAutoRefresh
