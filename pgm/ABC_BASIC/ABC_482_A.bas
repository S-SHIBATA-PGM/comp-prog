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
Const odd As String = "odd"
Const even As String = "even"
Const cTarget As UByte = Asc("o")
Const one As UInteger = 1U
Const two As UInteger = 2U
Const zero As UInteger = 0U
Dim As UInteger cnt = zero
Dim As Integer idx
Dim As Integer lastIdx = CInt(Len(S)) - CInt(one)
For idx = CInt(zero) To lastIdx
    If S[idx] = cTarget Then
        cnt += one
    End If
Next idx
If (cnt Mod two) <> zero Then
    Print odd
Else
    Print even
End If
End 0