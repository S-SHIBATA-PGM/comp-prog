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
Dim As UInteger A(zero To N - one)
Dim As UInteger idx
For idx = LBound(A) To UBound(A)
    Input A(idx)
Next idx
Dim As UInteger startIdx = N \ two
Dim As UInteger sum = zero
For idx As UInteger = startIdx To UBound(A)
    sum += A(idx)
Next idx
Print sum
End 0