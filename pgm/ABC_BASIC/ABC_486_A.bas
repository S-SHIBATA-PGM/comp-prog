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
Dim As String S
Input S
Const Alpha As String = "Alpha"
Const Bravo As String = "Bravo"
Const Charlie As String = "Charlie"
Const cA As UByte = Asc("A")
Const cB As UByte = Asc("B")
Const cC As UByte = Asc("C")
Const one As UInteger = 1U
Const zero As UInteger = 0U
Dim As UInteger idx
Dim As UInteger lastIdx = N - one
For idx = zero To lastIdx
    If idx > zero Then
        Print Space(one);
    End If
    Select Case S[idx]
        Case cA
            Print Alpha;
        Case cB
            Print Bravo;
        Case cC
            Print Charlie;
    End Select
Next idx
Print
End 0