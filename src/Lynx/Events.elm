module Lynx.Events exposing
    ( onTap, onLongPress
    , onTouchStart, onTouchMove, onTouchEnd
    , onInput, onFocus, onBlur
    , onScroll, onScrollToUpper, onScrollToLower
    , onAppear, onDisappear
    , onLayoutChange
    , onLoad, onError
    , TouchInfo, ScrollInfo, LayoutInfo
    , touchInfoDecoder, scrollInfoDecoder, layoutInfoDecoder
    )

{-| Event handlers for LynxJS elements.


# Tap Events

@docs onTap, onLongPress


# Touch Events

@docs onTouchStart, onTouchMove, onTouchEnd


# Input Events

@docs onInput, onFocus, onBlur


# Scroll Events

@docs onScroll, onScrollToUpper, onScrollToLower


# Visibility Events

@docs onAppear, onDisappear


# Layout Events

@docs onLayoutChange


# Loading Events

@docs onLoad, onError


# Decoder Types

@docs TouchInfo, ScrollInfo, LayoutInfo
@docs touchInfoDecoder, scrollInfoDecoder, layoutInfoDecoder

-}

import Html
import Html.Events
import Json.Decode as Decode


{-| Touch event data.
-}
type alias TouchInfo =
    { x : Float
    , y : Float
    }


{-| Scroll event data.
-}
type alias ScrollInfo =
    { scrollTop : Float
    , scrollLeft : Float
    }


{-| Layout change event data.
-}
type alias LayoutInfo =
    { width : Float
    , height : Float
    , x : Float
    , y : Float
    }


{-| Decode touch info from event detail.
-}
touchInfoDecoder : Decode.Decoder TouchInfo
touchInfoDecoder =
    Decode.map2 TouchInfo
        (Decode.at [ "detail", "x" ] Decode.float)
        (Decode.at [ "detail", "y" ] Decode.float)


{-| Decode scroll info from event detail.
-}
scrollInfoDecoder : Decode.Decoder ScrollInfo
scrollInfoDecoder =
    Decode.map2 ScrollInfo
        (Decode.at [ "detail", "scrollTop" ] Decode.float)
        (Decode.at [ "detail", "scrollLeft" ] Decode.float)


{-| Decode layout info from event detail.
-}
layoutInfoDecoder : Decode.Decoder LayoutInfo
layoutInfoDecoder =
    Decode.map4 LayoutInfo
        (Decode.at [ "detail", "width" ] Decode.float)
        (Decode.at [ "detail", "height" ] Decode.float)
        (Decode.at [ "detail", "x" ] Decode.float)
        (Decode.at [ "detail", "y" ] Decode.float)



-- TAP EVENTS


{-| Handle tap (click) events.
-}
onTap : msg -> Html.Attribute msg
onTap msg =
    Html.Events.on "tap" (Decode.succeed msg)


{-| Handle long press events.
-}
onLongPress : msg -> Html.Attribute msg
onLongPress msg =
    Html.Events.on "longpress" (Decode.succeed msg)



-- TOUCH EVENTS


{-| Handle touch start events.
-}
onTouchStart : (TouchInfo -> msg) -> Html.Attribute msg
onTouchStart toMsg =
    Html.Events.on "touchstart" (Decode.map toMsg touchInfoDecoder)


{-| Handle touch move events.
-}
onTouchMove : (TouchInfo -> msg) -> Html.Attribute msg
onTouchMove toMsg =
    Html.Events.on "touchmove" (Decode.map toMsg touchInfoDecoder)


{-| Handle touch end events.
-}
onTouchEnd : (TouchInfo -> msg) -> Html.Attribute msg
onTouchEnd toMsg =
    Html.Events.on "touchend" (Decode.map toMsg touchInfoDecoder)



-- INPUT EVENTS


{-| Handle text input events.
-}
onInput : (String -> msg) -> Html.Attribute msg
onInput toMsg =
    Html.Events.on "input"
        (Decode.map toMsg
            (Decode.at [ "detail", "value" ] Decode.string)
        )


{-| Handle focus events.
-}
onFocus : msg -> Html.Attribute msg
onFocus msg =
    Html.Events.on "focus" (Decode.succeed msg)


{-| Handle blur events.
-}
onBlur : msg -> Html.Attribute msg
onBlur msg =
    Html.Events.on "blur" (Decode.succeed msg)



-- SCROLL EVENTS


{-| Handle scroll events.
-}
onScroll : (ScrollInfo -> msg) -> Html.Attribute msg
onScroll toMsg =
    Html.Events.on "scroll" (Decode.map toMsg scrollInfoDecoder)


{-| Handle scroll-to-upper-boundary events.
-}
onScrollToUpper : msg -> Html.Attribute msg
onScrollToUpper msg =
    Html.Events.on "scrolltoupper" (Decode.succeed msg)


{-| Handle scroll-to-lower-boundary events.
-}
onScrollToLower : msg -> Html.Attribute msg
onScrollToLower msg =
    Html.Events.on "scrolltolower" (Decode.succeed msg)



-- VISIBILITY EVENTS


{-| Handle element appearing in viewport.
-}
onAppear : msg -> Html.Attribute msg
onAppear msg =
    Html.Events.on "appear" (Decode.succeed msg)


{-| Handle element disappearing from viewport.
-}
onDisappear : msg -> Html.Attribute msg
onDisappear msg =
    Html.Events.on "disappear" (Decode.succeed msg)



-- LAYOUT EVENTS


{-| Handle layout change events.
-}
onLayoutChange : (LayoutInfo -> msg) -> Html.Attribute msg
onLayoutChange toMsg =
    Html.Events.on "layoutchange" (Decode.map toMsg layoutInfoDecoder)



-- LOADING EVENTS


{-| Handle successful load events (e.g., image loaded).
-}
onLoad : msg -> Html.Attribute msg
onLoad msg =
    Html.Events.on "load" (Decode.succeed msg)


{-| Handle error events (e.g., image failed to load).
-}
onError : msg -> Html.Attribute msg
onError msg =
    Html.Events.on "error" (Decode.succeed msg)
