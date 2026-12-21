' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As UInteger N
Input N
Const Fizz As String = "Fizz"
Const one As UInteger = 1U
Const three As UInteger = 3U
Const zero As UInteger = 0U
Dim As UInteger i
For i As UInteger = one To N
    If (i Mod three) <> zero Then
        Print i
    Else
        Print Fizz
    End If
Next i
End 0