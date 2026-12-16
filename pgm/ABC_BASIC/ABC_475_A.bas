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
Const cO As String = "o"
Const one As UInteger = 1U
Const two As UInteger = 2U
Const zero As UInteger = 0U
Dim As UInteger length = CUInt(Len(S))
Dim As String strO = ""
Dim As Integer ps
If length > zero Then
    strO = Mid(S, one, one)
    For ps = two To length
        strO &= cO & Mid(S, ps, one)
    Next ps
End If
Print strO
End 0