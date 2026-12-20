' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As UInteger A, B
Input A, B
Const Nine As String = "Nine"
Const Nein As String = "Nein"
Const iNine As UInteger = 9U
Const zero As UInteger = 0U
If A + B = iNine OrElse _
    (A >= B AndAlso A - B = iNine) OrElse _
    A * B = iNine OrElse _
    (A Mod B = zero AndAlso A \ B = iNine) Then
    Print Nine
Else
    Print Nein
End If
End 0