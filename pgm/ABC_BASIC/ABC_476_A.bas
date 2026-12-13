' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As String S
Input S
Const e As String = "e"
Const r As String = "r"
Const er As String = "er"
Const length As UInteger = CUInt(Len(e))
If Right(S, length) = e Then
    Print S & r
Else
    Print S & er
End If
End 0