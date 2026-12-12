' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As UInteger N, M
Input N, M
Const one As UInteger = 1U
Dim As UInteger qt = M \ N
Dim As UInteger remVal = M Mod N
For i As UInteger = one To N
    If i <= remVal Then
        Print Str(qt + one)
    Else
        Print Str(qt)
    End If
Next i
End 0