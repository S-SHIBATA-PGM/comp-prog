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
Const one As UInteger = 1U
Const two As UInteger = 2U
Const zero As UInteger = 0U
Dim As UInteger sum = zero
If N > zero Then
    Dim As Integer lastIdx = CInt(N) - CInt(one)
    Dim As UInteger A(CInt(zero) To lastIdx)
    Dim As Integer idx
    For idx = CInt(zero) To lastIdx
        Input A(idx)
    Next idx
    For idx = CInt(zero) To lastIdx Step CInt(two)
        sum += A(idx)
    Next idx
End If
Print sum
End 0