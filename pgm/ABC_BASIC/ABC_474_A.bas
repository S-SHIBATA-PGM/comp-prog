' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As UInteger X
Input X
Const one As UInteger = 1U
Const two As UInteger = 2U
Const three As UInteger = 3U
Const zero As UInteger = 0U
Dim As UInteger candidate(zero To two) = {one, two, three}
For idx As UInteger = LBound(candidate) To UBound(candidate)
    If candidate(idx) <> X Then
        Print Str(candidate(idx))
        Exit For
    End If
Next idx
End 0