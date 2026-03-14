module Lynx.Element exposing
    ( view, text, image
    , scrollView, list, listItem
    , input, textarea
    , page
    , str, node
    )

{-| Element constructors for LynxJS built-in components.

Each function wraps `Html.node` with the corresponding LynxJS tag name.

@docs view, text, image
@docs scrollView, list, listItem
@docs input, textarea
@docs page
@docs str, node

-}

import Html exposing (Html)


{-| A generic container element. Maps to `<view>`.
-}
view : List (Html.Attribute msg) -> List (Html msg) -> Html msg
view =
    Html.node "view"


{-| A text container element. Maps to `<text>`.
-}
text : List (Html.Attribute msg) -> List (Html msg) -> Html msg
text =
    Html.node "text"


{-| An image element. Maps to `<image>`.
-}
image : List (Html.Attribute msg) -> List (Html msg) -> Html msg
image =
    Html.node "image"


{-| A scrollable container. Maps to `<scroll-view>`.
-}
scrollView : List (Html.Attribute msg) -> List (Html msg) -> Html msg
scrollView =
    Html.node "scroll-view"


{-| A recycler list container. Maps to `<list>`.
-}
list : List (Html.Attribute msg) -> List (Html msg) -> Html msg
list =
    Html.node "list"


{-| A list item within a `list`. Maps to `<list-item>`.
-}
listItem : List (Html.Attribute msg) -> List (Html msg) -> Html msg
listItem =
    Html.node "list-item"


{-| A text input field. Maps to `<input>`.
-}
input : List (Html.Attribute msg) -> List (Html msg) -> Html msg
input =
    Html.node "input"


{-| A multi-line text input. Maps to `<textarea>`.
-}
textarea : List (Html.Attribute msg) -> List (Html msg) -> Html msg
textarea =
    Html.node "textarea"


{-| The root page element. Maps to `<page>`.
-}
page : List (Html.Attribute msg) -> List (Html msg) -> Html msg
page =
    Html.node "page"


{-| A plain text string. Alias for `Html.text`.
-}
str : String -> Html msg
str =
    Html.text


{-| Escape hatch: create an element with any tag name.
-}
node : String -> List (Html.Attribute msg) -> List (Html msg) -> Html msg
node =
    Html.node
