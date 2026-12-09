' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As String S1, S2
Input S1
Input S2
Const Yes As String = "Yes"
Const No As String = "No"
Const cA As Integer = Asc("A")
Const cB As Integer = Asc("B")
Const cC As Integer = Asc("C")
Const cD As Integer = Asc("D")
Const firstPos As UInteger = 1U
Const secondPos As UInteger = 2U
Dim As Boolean isDiagonal = _
    ((Asc(S1, firstPos) = cA) AndAlso (Asc(S2, secondPos) = cD)) OrElse _
    ((Asc(S1, firstPos) = cD) AndAlso (Asc(S2, secondPos) = cA)) OrElse _
    ((Asc(S1, secondPos) = cA) AndAlso (Asc(S2, firstPos) = cD)) OrElse _
    ((Asc(S1, secondPos) = cD) AndAlso (Asc(S2, firstPos) = cA))
If isDiagonal Then
    Print No
Else
    Print Yes
End If
End 0