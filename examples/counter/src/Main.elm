module Main exposing (main)

import Html exposing (Html)
import Lynx
import Lynx.Attributes as Attr
import Lynx.Element exposing (str, text, view)
import Lynx.Events exposing (onTap)
import Lynx.Style as Style exposing (px)


type alias Model =
    { count : Int
    }


type Msg
    = Increment
    | Decrement


main : Program () Model Msg
main =
    Lynx.sandbox
        { init = { count = 0 }
        , update = update
        , view = viewApp
        }


update : Msg -> Model -> Model
update msg model =
    case msg of
        Increment ->
            { model | count = model.count + 1 }

        Decrement ->
            { model | count = model.count - 1 }


viewApp : Model -> Html Msg
viewApp model =
    view
        [ Attr.style
            [ Style.flexDirection Style.column
            , Style.alignItems Style.center
            , Style.justifyContent Style.center
            , Style.padding (px 20)
            ]
        ]
        [ text
            [ Attr.style
                [ Style.fontSize (px 32)
                , Style.fontWeight Style.bold
                , Style.marginBottom (px 20)
                ]
            ]
            [ str (String.fromInt model.count) ]
        , view
            [ Attr.style
                [ Style.flexDirection Style.row
                ]
            ]
            [ button Decrement "-"
            , button Increment "+"
            ]
        ]


button : Msg -> String -> Html Msg
button msg label =
    view
        [ onTap msg
        , Attr.style
            [ Style.width (px 60)
            , Style.height (px 60)
            , Style.backgroundColor "#4A90D9"
            , Style.borderRadius (px 8)
            , Style.alignItems Style.center
            , Style.justifyContent Style.center
            , Style.margin (px 10)
            ]
        ]
        [ text
            [ Attr.style
                [ Style.fontSize (px 28)
                , Style.color "#FFFFFF"
                , Style.fontWeight Style.bold
                ]
            ]
            [ str label ]
        ]
