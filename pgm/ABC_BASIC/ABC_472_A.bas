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
Const A As String = "A"
Const period As String = "."
Const cA As Integer = Asc(A)
Const one As UInteger = 1U
Dim As UInteger length = Len(S)
For pos1 As UInteger = one To length
    If Asc(S, pos1) <> cA Then
        Mid(S, pos1, one) = period
    End If
Next pos1
Print S
End 0