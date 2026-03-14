module Lynx.Attributes exposing
    ( style
    , src, placeholder, value, defaultValue
    , scrollOrientation, listType, spanCount, mode
    , textMaxline, maxlength, autoFocus, disabled, readOnly
    , accessibilityLabel, accessibilityRole, accessibilityHint
    , attribute
    )

{-| Typed attribute constructors for LynxJS elements.

@docs style
@docs src, placeholder, value, defaultValue
@docs scrollOrientation, listType, spanCount, mode
@docs textMaxline, maxlength, autoFocus, disabled, readOnly
@docs accessibilityLabel, accessibilityRole, accessibilityHint
@docs attribute

-}

import Html
import Html.Attributes
import Lynx.Style as Style


{-| Apply a list of styles as a single CSS string attribute.
-}
style : List Style.Style -> Html.Attribute msg
style =
    Style.toAttribute


{-| Image source URL.
-}
src : String -> Html.Attribute msg
src =
    Html.Attributes.attribute "src"


{-| Placeholder text for input/textarea.
-}
placeholder : String -> Html.Attribute msg
placeholder =
    Html.Attributes.attribute "placeholder"


{-| Current value for input/textarea.
-}
value : String -> Html.Attribute msg
value =
    Html.Attributes.attribute "value"


{-| Default value for input/textarea.
-}
defaultValue : String -> Html.Attribute msg
defaultValue =
    Html.Attributes.attribute "default-value"


{-| Scroll orientation: "vertical" or "horizontal".
-}
scrollOrientation : String -> Html.Attribute msg
scrollOrientation =
    Html.Attributes.attribute "scroll-orientation"


{-| List layout type: "flow", "waterfall", or "grid".
-}
listType : String -> Html.Attribute msg
listType =
    Html.Attributes.attribute "list-type"


{-| Number of columns for grid/waterfall list.
-}
spanCount : Int -> Html.Attribute msg
spanCount n =
    Html.Attributes.attribute "span-count" (String.fromInt n)


{-| Input mode: "text", "password", "number", etc.
-}
mode : String -> Html.Attribute msg
mode =
    Html.Attributes.attribute "mode"


{-| Maximum number of lines for text elements.
-}
textMaxline : Int -> Html.Attribute msg
textMaxline n =
    Html.Attributes.attribute "text-maxline" (String.fromInt n)


{-| Maximum character length for input/textarea.
-}
maxlength : Int -> Html.Attribute msg
maxlength n =
    Html.Attributes.attribute "maxlength" (String.fromInt n)


{-| Auto-focus the input on mount.
-}
autoFocus : Bool -> Html.Attribute msg
autoFocus b =
    Html.Attributes.attribute "auto-focus" (boolToString b)


{-| Disable interaction.
-}
disabled : Bool -> Html.Attribute msg
disabled b =
    Html.Attributes.attribute "disabled" (boolToString b)


{-| Read-only input.
-}
readOnly : Bool -> Html.Attribute msg
readOnly b =
    Html.Attributes.attribute "read-only" (boolToString b)


{-| Accessibility label for screen readers.
-}
accessibilityLabel : String -> Html.Attribute msg
accessibilityLabel =
    Html.Attributes.attribute "accessibility-label"


{-| Accessibility role.
-}
accessibilityRole : String -> Html.Attribute msg
accessibilityRole =
    Html.Attributes.attribute "accessibility-role"


{-| Accessibility hint.
-}
accessibilityHint : String -> Html.Attribute msg
accessibilityHint =
    Html.Attributes.attribute "accessibility-hint"


{-| Escape hatch for arbitrary attributes.
-}
attribute : String -> String -> Html.Attribute msg
attribute =
    Html.Attributes.attribute


boolToString : Bool -> String
boolToString b =
    if b then
        "true"

    else
        "false"
