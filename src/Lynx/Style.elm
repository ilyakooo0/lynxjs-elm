module Lynx.Style exposing
    ( Style
    , toString
    , toAttribute
    , px, pct, rpx, vh, vw
    , width, height, minWidth, minHeight, maxWidth, maxHeight
    , padding, paddingTop, paddingRight, paddingBottom, paddingLeft
    , margin, marginTop, marginRight, marginBottom, marginLeft
    , borderWidth, borderTopWidth, borderRightWidth, borderBottomWidth, borderLeftWidth
    , borderRadius, borderTopLeftRadius, borderTopRightRadius, borderBottomLeftRadius, borderBottomRightRadius
    , borderColor, borderStyle
    , top, right, bottom, left
    , flex, flexGrow, flexShrink, flexBasis
    , flexDirection, flexWrap, justifyContent, alignItems, alignSelf, alignContent
    , position, display, overflow
    , opacity, zIndex
    , backgroundColor, color
    , fontSize, fontWeight, fontFamily, fontStyle
    , lineHeight, letterSpacing, textAlign, textDecoration, textOverflow
    , whiteSpace, wordBreak
    , row, column, rowReverse, columnReverse
    , wrap, nowrap
    , flexStart, flexEnd, center, spaceBetween, spaceAround, spaceEvenly
    , stretch, baseline
    , relative, absolute, fixed
    , visible, hidden, scroll
    , bold, normal, italic
    , underline, lineThrough
    , ellipsis, clip
    , solid, dashed, dotted
    , property
    )

{-| Typed CSS style helpers for LynxJS elements.


# Style Type

@docs Style, toString, toAttribute


# Units

@docs px, pct, rpx, vh, vw


# Sizing

@docs width, height, minWidth, minHeight, maxWidth, maxHeight


# Spacing

@docs padding, paddingTop, paddingRight, paddingBottom, paddingLeft
@docs margin, marginTop, marginRight, marginBottom, marginLeft


# Borders

@docs borderWidth, borderTopWidth, borderRightWidth, borderBottomWidth, borderLeftWidth
@docs borderRadius, borderTopLeftRadius, borderTopRightRadius, borderBottomLeftRadius, borderBottomRightRadius
@docs borderColor, borderStyle


# Position Offsets

@docs top, right, bottom, left


# Flexbox

@docs flex, flexGrow, flexShrink, flexBasis
@docs flexDirection, flexWrap, justifyContent, alignItems, alignSelf, alignContent


# Layout

@docs position, display, overflow


# Visual

@docs opacity, zIndex, backgroundColor, color


# Typography

@docs fontSize, fontWeight, fontFamily, fontStyle
@docs lineHeight, letterSpacing, textAlign, textDecoration, textOverflow
@docs whiteSpace, wordBreak


# Value Constants

@docs row, column, rowReverse, columnReverse
@docs wrap, nowrap
@docs flexStart, flexEnd, center, spaceBetween, spaceAround, spaceEvenly
@docs stretch, baseline
@docs relative, absolute, fixed
@docs visible, hidden, scroll
@docs bold, normal, italic
@docs underline, lineThrough
@docs ellipsis, clip
@docs solid, dashed, dotted


# Escape Hatch

@docs property

-}

import Html
import Html.Attributes


{-| A single CSS property-value pair.
-}
type Style
    = Style String String


{-| Render a list of styles to a CSS string.
-}
toString : List Style -> String
toString styles =
    styles
        |> List.map (\(Style k v) -> k ++ ": " ++ v)
        |> String.join "; "


{-| Convert styles to an `Html.Attribute`.
-}
toAttribute : List Style -> Html.Attribute msg
toAttribute styles =
    Html.Attributes.attribute "style" (toString styles)



-- UNITS


{-| Pixels.
-}
px : Float -> String
px n =
    String.fromFloat n ++ "px"


{-| Percentage.
-}
pct : Float -> String
pct n =
    String.fromFloat n ++ "%"


{-| Responsive pixels (LynxJS unit).
-}
rpx : Float -> String
rpx n =
    String.fromFloat n ++ "rpx"


{-| Viewport height.
-}
vh : Float -> String
vh n =
    String.fromFloat n ++ "vh"


{-| Viewport width.
-}
vw : Float -> String
vw n =
    String.fromFloat n ++ "vw"



-- SIZING


width : String -> Style
width =
    Style "width"


height : String -> Style
height =
    Style "height"


minWidth : String -> Style
minWidth =
    Style "min-width"


minHeight : String -> Style
minHeight =
    Style "min-height"


maxWidth : String -> Style
maxWidth =
    Style "max-width"


maxHeight : String -> Style
maxHeight =
    Style "max-height"



-- SPACING


padding : String -> Style
padding =
    Style "padding"


paddingTop : String -> Style
paddingTop =
    Style "padding-top"


paddingRight : String -> Style
paddingRight =
    Style "padding-right"


paddingBottom : String -> Style
paddingBottom =
    Style "padding-bottom"


paddingLeft : String -> Style
paddingLeft =
    Style "padding-left"


margin : String -> Style
margin =
    Style "margin"


marginTop : String -> Style
marginTop =
    Style "margin-top"


marginRight : String -> Style
marginRight =
    Style "margin-right"


marginBottom : String -> Style
marginBottom =
    Style "margin-bottom"


marginLeft : String -> Style
marginLeft =
    Style "margin-left"



-- BORDERS


borderWidth : String -> Style
borderWidth =
    Style "border-width"


borderTopWidth : String -> Style
borderTopWidth =
    Style "border-top-width"


borderRightWidth : String -> Style
borderRightWidth =
    Style "border-right-width"


borderBottomWidth : String -> Style
borderBottomWidth =
    Style "border-bottom-width"


borderLeftWidth : String -> Style
borderLeftWidth =
    Style "border-left-width"


borderRadius : String -> Style
borderRadius =
    Style "border-radius"


borderTopLeftRadius : String -> Style
borderTopLeftRadius =
    Style "border-top-left-radius"


borderTopRightRadius : String -> Style
borderTopRightRadius =
    Style "border-top-right-radius"


borderBottomLeftRadius : String -> Style
borderBottomLeftRadius =
    Style "border-bottom-left-radius"


borderBottomRightRadius : String -> Style
borderBottomRightRadius =
    Style "border-bottom-right-radius"


borderColor : String -> Style
borderColor =
    Style "border-color"


borderStyle : String -> Style
borderStyle =
    Style "border-style"



-- POSITION OFFSETS


top : String -> Style
top =
    Style "top"


right : String -> Style
right =
    Style "right"


bottom : String -> Style
bottom =
    Style "bottom"


left : String -> Style
left =
    Style "left"



-- FLEXBOX


flex : String -> Style
flex =
    Style "flex"


flexGrow : String -> Style
flexGrow =
    Style "flex-grow"


flexShrink : String -> Style
flexShrink =
    Style "flex-shrink"


flexBasis : String -> Style
flexBasis =
    Style "flex-basis"


flexDirection : String -> Style
flexDirection =
    Style "flex-direction"


flexWrap : String -> Style
flexWrap =
    Style "flex-wrap"


justifyContent : String -> Style
justifyContent =
    Style "justify-content"


alignItems : String -> Style
alignItems =
    Style "align-items"


alignSelf : String -> Style
alignSelf =
    Style "align-self"


alignContent : String -> Style
alignContent =
    Style "align-content"



-- LAYOUT


position : String -> Style
position =
    Style "position"


display : String -> Style
display =
    Style "display"


overflow : String -> Style
overflow =
    Style "overflow"



-- VISUAL


opacity : String -> Style
opacity =
    Style "opacity"


zIndex : String -> Style
zIndex =
    Style "z-index"


backgroundColor : String -> Style
backgroundColor =
    Style "background-color"


color : String -> Style
color =
    Style "color"



-- TYPOGRAPHY


fontSize : String -> Style
fontSize =
    Style "font-size"


fontWeight : String -> Style
fontWeight =
    Style "font-weight"


fontFamily : String -> Style
fontFamily =
    Style "font-family"


fontStyle : String -> Style
fontStyle =
    Style "font-style"


lineHeight : String -> Style
lineHeight =
    Style "line-height"


letterSpacing : String -> Style
letterSpacing =
    Style "letter-spacing"


textAlign : String -> Style
textAlign =
    Style "text-align"


textDecoration : String -> Style
textDecoration =
    Style "text-decoration"


textOverflow : String -> Style
textOverflow =
    Style "text-overflow"


whiteSpace : String -> Style
whiteSpace =
    Style "white-space"


wordBreak : String -> Style
wordBreak =
    Style "word-break"



-- VALUE CONSTANTS


row : String
row =
    "row"


column : String
column =
    "column"


rowReverse : String
rowReverse =
    "row-reverse"


columnReverse : String
columnReverse =
    "column-reverse"


wrap : String
wrap =
    "wrap"


nowrap : String
nowrap =
    "nowrap"


flexStart : String
flexStart =
    "flex-start"


flexEnd : String
flexEnd =
    "flex-end"


center : String
center =
    "center"


spaceBetween : String
spaceBetween =
    "space-between"


spaceAround : String
spaceAround =
    "space-around"


spaceEvenly : String
spaceEvenly =
    "space-evenly"


stretch : String
stretch =
    "stretch"


baseline : String
baseline =
    "baseline"


relative : String
relative =
    "relative"


absolute : String
absolute =
    "absolute"


fixed : String
fixed =
    "fixed"


visible : String
visible =
    "visible"


hidden : String
hidden =
    "hidden"


scroll : String
scroll =
    "scroll"


bold : String
bold =
    "bold"


normal : String
normal =
    "normal"


italic : String
italic =
    "italic"


underline : String
underline =
    "underline"


lineThrough : String
lineThrough =
    "line-through"


ellipsis : String
ellipsis =
    "ellipsis"


clip : String
clip =
    "clip"


solid : String
solid =
    "solid"


dashed : String
dashed =
    "dashed"


dotted : String
dotted =
    "dotted"


{-| Escape hatch for arbitrary CSS properties.
-}
property : String -> String -> Style
property =
    Style
