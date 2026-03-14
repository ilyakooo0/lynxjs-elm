module Lynx exposing (sandbox, element, document)

{-| Entry points for LynxJS apps using The Elm Architecture.

@docs sandbox, element, document

-}

import Browser
import Html exposing (Html)


{-| Create a simple LynxJS app with no commands or subscriptions.
-}
sandbox :
    { init : model
    , view : model -> Html msg
    , update : msg -> model -> model
    }
    -> Program () model msg
sandbox =
    Browser.sandbox


{-| Create a LynxJS app with commands and subscriptions.
-}
element :
    { init : flags -> ( model, Cmd msg )
    , view : model -> Html msg
    , update : msg -> model -> ( model, Cmd msg )
    , subscriptions : model -> Sub msg
    }
    -> Program flags model msg
element =
    Browser.element


{-| Create a full LynxJS document app.
-}
document :
    { init : flags -> ( model, Cmd msg )
    , view : model -> Browser.Document msg
    , update : msg -> model -> ( model, Cmd msg )
    , subscriptions : model -> Sub msg
    }
    -> Program flags model msg
document =
    Browser.document
