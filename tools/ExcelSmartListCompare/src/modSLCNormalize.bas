Attribute VB_Name = "modSLCNormalize"
Option Explicit

Public Function SLC_Normalize(ByVal v As Variant, Optional ByVal fullEmail As Boolean = False, _
                              Optional ByVal ignoreCase As Boolean = False) As String
    Dim s As String
    Dim ok As Boolean
    Dim numCanonical As String

    If IsError(v) Or IsEmpty(v) Or IsNull(v) Then Exit Function

    ' Numeric Excel values: normalize independently from cell formatting.
    If IsNumeric(v) And VarType(v) <> vbString And VarType(v) <> vbBoolean Then
        s = NumericValueToInvariantText(v)
        numCanonical = CanonicalizeNumericText(s, ok)
        If ok Then
            SLC_Normalize = "#n:" & numCanonical
            Exit Function
        End If
    End If

    s = CStr(v)
    s = NormalizeWhitespace(s)
    s = SafeNarrow(s)
    s = NormalizeWhitespace(s)

    If Len(s) = 0 Then Exit Function

    If InStr(1, s, "@", vbBinaryCompare) > 0 Then s = EmailComparisonText(s, fullEmail)

    ' Numeric text is normalized unless it contains an explicit significant leading zero.
    If Not HasSignificantLeadingZero(s) Then
        numCanonical = CanonicalizeNumericText(s, ok)
        If ok Then
            SLC_Normalize = "#n:" & numCanonical
            Exit Function
        End If
    End If

    If ignoreCase Then s = LCase$(s)
    SLC_Normalize = "#t:" & s
End Function

Private Function EmailComparisonText(ByVal text As String, ByVal fullEmail As Boolean) As String
    Const LOCAL_SYMBOLS As String = "!#$%&'*+/=?^_`{|}~"
    Dim address As String, localPart As String, domain As String, atPos As Long
    Dim i As Long, ch As String, code As Long

    ' Only strip mailto: or the domain after the whole cell matches a single address.
    EmailComparisonText = text
    address = text
    If LCase$(Left$(address, 7)) = "mailto:" Then address = Trim$(Mid$(address, 8))
    atPos = InStr(1, address, "@", vbBinaryCompare)
    If atPos <= 1 Or atPos >= Len(address) Then Exit Function
    If InStr(atPos + 1, address, "@", vbBinaryCompare) > 0 Then Exit Function
    localPart = Left$(address, atPos - 1)
    domain = Mid$(address, atPos + 1)
    If Left$(localPart, 1) = "." Or Right$(localPart, 1) = "." Then Exit Function
    If Left$(domain, 1) Like "[.-]" Or Right$(domain, 1) Like "[.-]" Then Exit Function
    If InStr(address, "..") > 0 Or InStr(domain, ".-") > 0 Or InStr(domain, "-.") > 0 Then Exit Function

    For i = 1 To Len(address)
        ch = Mid$(address, i, 1)
        code = AscW(ch) And &HFFFF&
        Select Case code
            Case 45, 46, 48 To 57, 64, 65 To 90, 97 To 122
                ' Hyphen, dot, ASCII digits/letters or the single @ already checked.
            Case 0 To 127
                If i > atPos Or InStr(1, LOCAL_SYMBOLS, ch, vbBinaryCompare) = 0 Then Exit Function
            Case 128 To 160, &H1680, &H2000 To &H200A, &H2028, &H2029, &H202F, &H205F, &H3000
                Exit Function
            ' Non-ASCII text is allowed in both parts of an international address.
        End Select
    Next i
    If fullEmail Then EmailComparisonText = address Else EmailComparisonText = localPart
End Function

Private Function NormalizeWhitespace(ByVal s As String) As String
    ' String replacements do not need an optional-object error handler.
    ' In particular, never swallow Excel user interruption error 18 here.
    s = Replace(s, ChrW(&HA0), " ")      ' NBSP
    s = Replace(s, ChrW(&H3000), " ")    ' Ideographic space
    s = Replace(s, ChrW(&H200B), "")     ' Zero-width space
    s = Replace(s, ChrW(&HFEFF), "")     ' BOM / zero-width NBSP
    s = Replace(s, vbTab, " ")
    s = Replace(s, vbCr, " ")
    s = Replace(s, vbLf, " ")

    Do While InStr(1, s, "  ", vbBinaryCompare) > 0
        s = Replace(s, "  ", " ")
    Loop

    NormalizeWhitespace = Trim$(s)
End Function

Private Function SafeNarrow(ByVal s As String) As String
    Dim i As Long, code As Long
    For i = 1 To Len(s)
        code = AscW(Mid$(s, i, 1))
        If code < 0 Then code = code + 65536
        If code >= &HFF01& And code <= &HFF5E& Then
            Mid$(s, i, 1) = ChrW(code - &HFEE0&)
        End If
    Next i
    SafeNarrow = s
End Function

Private Function NumericValueToInvariantText(ByVal v As Variant) As String
    ' Str uses a period decimal separator. Range.Value2 numeric values are Double.
    NumericValueToInvariantText = Trim$(Str$(CDbl(v)))
End Function

Private Function HasSignificantLeadingZero(ByVal s As String) As Boolean
    Dim t As String
    Dim ePos As Long, dotPos As Long
    Dim intPart As String

    t = Trim$(s)
    If Len(t) = 0 Then Exit Function

    If Left$(t, 1) = "+" Or Left$(t, 1) = "-" Then t = Mid$(t, 2)
    If Len(t) = 0 Then Exit Function

    ePos = InStr(1, t, "e", vbTextCompare)
    If ePos > 0 Then t = Left$(t, ePos - 1)

    dotPos = InStr(1, t, ".", vbBinaryCompare)
    If dotPos > 0 Then
        intPart = Left$(t, dotPos - 1)
    Else
        intPart = t
    End If

    If Len(intPart) > 1 And Left$(intPart, 1) = "0" Then
        HasSignificantLeadingZero = True
    End If
End Function

Private Function CanonicalizeNumericText(ByVal inputText As String, ByRef ok As Boolean) As String
    Dim s As String, mantissa As String, expText As String
    Dim signText As String, expSign As Long, exponent As Long
    Dim ePos1 As Long, ePos2 As Long, ePos As Long
    Dim dotPos As Long
    Dim intPart As String, fracPart As String, digits As String
    Dim decimalPos As Long
    Dim result As String, resultInt As String, resultFrac As String
    Dim i As Long, ch As String

    ok = False
    s = Trim$(inputText)
    If Len(s) = 0 Then Exit Function

    If Left$(s, 1) = "+" Or Left$(s, 1) = "-" Then
        If Left$(s, 1) = "-" Then signText = "-"
        s = Mid$(s, 2)
        If Len(s) = 0 Then Exit Function
    End If

    ePos1 = InStr(1, s, "e", vbBinaryCompare)
    ePos2 = InStr(1, s, "E", vbBinaryCompare)
    If ePos1 > 0 And ePos2 > 0 Then
        ePos = IIf(ePos1 < ePos2, ePos1, ePos2)
    ElseIf ePos1 > 0 Then
        ePos = ePos1
    Else
        ePos = ePos2
    End If

    If ePos > 0 Then
        If InStr(ePos + 1, s, "e", vbTextCompare) > 0 Then Exit Function
        mantissa = Left$(s, ePos - 1)
        expText = Mid$(s, ePos + 1)
        If Len(expText) = 0 Then Exit Function

        expSign = 1
        If Left$(expText, 1) = "+" Or Left$(expText, 1) = "-" Then
            If Left$(expText, 1) = "-" Then expSign = -1
            expText = Mid$(expText, 2)
        End If
        If Len(expText) = 0 Then Exit Function
        If Len(expText) > 4 Then Exit Function

        For i = 1 To Len(expText)
            ch = Mid$(expText, i, 1)
            If ch < "0" Or ch > "9" Then Exit Function
        Next i

        exponent = CLng(expText) * expSign
        If Abs(exponent) > 1000 Then Exit Function
    Else
        mantissa = s
        exponent = 0
    End If

    dotPos = InStr(1, mantissa, ".", vbBinaryCompare)
    If dotPos > 0 Then
        If InStr(dotPos + 1, mantissa, ".", vbBinaryCompare) > 0 Then Exit Function
        intPart = Left$(mantissa, dotPos - 1)
        fracPart = Mid$(mantissa, dotPos + 1)
    Else
        intPart = mantissa
        fracPart = vbNullString
    End If

    If Len(intPart) = 0 And Len(fracPart) = 0 Then Exit Function

    For i = 1 To Len(intPart)
        ch = Mid$(intPart, i, 1)
        If ch < "0" Or ch > "9" Then Exit Function
    Next i
    For i = 1 To Len(fracPart)
        ch = Mid$(fracPart, i, 1)
        If ch < "0" Or ch > "9" Then Exit Function
    Next i

    digits = intPart & fracPart
    If Len(digits) = 0 Then Exit Function

    decimalPos = Len(intPart) + exponent

    If decimalPos <= 0 Then
        result = "0." & String$(-decimalPos, "0") & digits
    ElseIf decimalPos >= Len(digits) Then
        result = digits & String$(decimalPos - Len(digits), "0")
    Else
        result = Left$(digits, decimalPos) & "." & Mid$(digits, decimalPos + 1)
    End If

    dotPos = InStr(1, result, ".", vbBinaryCompare)
    If dotPos > 0 Then
        resultInt = Left$(result, dotPos - 1)
        resultFrac = Mid$(result, dotPos + 1)
    Else
        resultInt = result
        resultFrac = vbNullString
    End If

    Do While Len(resultInt) > 1 And Left$(resultInt, 1) = "0"
        resultInt = Mid$(resultInt, 2)
    Loop
    If Len(resultInt) = 0 Then resultInt = "0"

    Do While Len(resultFrac) > 0 And Right$(resultFrac, 1) = "0"
        resultFrac = Left$(resultFrac, Len(resultFrac) - 1)
    Loop

    If Len(resultFrac) > 0 Then
        result = resultInt & "." & resultFrac
    Else
        result = resultInt
    End If

    If result = "0" Then signText = vbNullString

    CanonicalizeNumericText = signText & result
    ok = True
End Function


Public Function SLC_U(ByVal codeUnits As String) As String
    Dim tokens As Variant, token As Variant, code As Long, result As String
    tokens = Split(codeUnits, " ")
    For Each token In tokens
        If Len(CStr(token)) > 0 Then
            code = CLng("&H" & CStr(token))
            If code > 32767 Then code = code - 65536
            result = result & ChrW(code)
        End If
    Next token
    SLC_U = result
End Function

Public Sub SLC_NormalizeTests()
    CheckEqual SLC_Normalize(123), SLC_Normalize("123"), "number/text"
    CheckEqual SLC_Normalize(123), SLC_Normalize("123.0"), "decimal zero"
    CheckDifferent SLC_Normalize(123), SLC_Normalize("00123"), "leading zero"
    CheckEqual SLC_Normalize("USER@A.COM"), SLC_Normalize("USER@b.com"), "email ID"
    CheckDifferent SLC_Normalize("USER@A.COM"), SLC_Normalize("user@b.com"), "case default"
    CheckEqual SLC_Normalize("USER@A.COM", False, True), SLC_Normalize("user@b.com", False, True), "ignore case option"
    CheckDifferent SLC_Normalize("user@a.com", True), SLC_Normalize("user@b.com", True), "whole email option"
    CheckEqual SLC_Normalize("1E3"), SLC_Normalize("1e3"), "numeric exponent case"
    CheckEqual SLC_Normalize("user"), SLC_Normalize("mailto: user@a.com"), "mailto"
    CheckEqual SLC_Normalize("MAILTO: User+tag@intra-net", True), "#t:User+tag@intra-net", "full internal address"
    CheckEqual SLC_Normalize(SLC_U("D64D AE38 B3D9 0040 C0AC B0B4")), SLC_U("0023 0074 003A D64D AE38 B3D9"), "international internal address"
    CheckEqual SLC_Normalize(SLC_U("BC1C C8FC 0020 0040 0020 C11C C6B8")), SLC_U("0023 0074 003A BC1C C8FC 0020 0040 0020 C11C C6B8"), "ordinary text with at sign"
    CheckDifferent SLC_Normalize(SLC_U("BC1C C8FC 0020 0040 0020 C11C C6B8")), SLC_Normalize(SLC_U("BC1C C8FC 0020 0040 0020 BD80 C0B0")), "ordinary text suffix matters"
    CheckEqual SLC_Normalize("a@host;b@next"), "#t:a@host;b@next", "address list"
    CheckEqual SLC_Normalize("a@host@next"), "#t:a@host@next", "multiple at signs"
    CheckEqual SLC_Normalize("Name<a@host>"), "#t:Name<a@host>", "display name"
    CheckEqual SLC_Normalize("mailto:"), "#t:mailto:", "missing mailto address"
    CheckEqual SLC_Normalize("mailto:a@host?subject=A", True), "#t:mailto:a@host?subject=A", "mailto with query"
    CheckEqual SLC_Normalize(SLC_U("0020 D64D AE38 B3D9 0020")), SLC_Normalize(SLC_U("D64D AE38 B3D9")), "trim"
    CheckDifferent SLC_Normalize(SLC_U("D64D 0020 AE38 B3D9")), SLC_Normalize(SLC_U("D64D AE38 B3D9")), "internal space"
    CheckEqual SLC_Normalize(SLC_U("FF21 FF22 FF23 FF11 FF12 FF13")), SLC_Normalize("ABC123"), "fullwidth ASCII"
    CheckEqual SLC_Normalize("1.23e2"), SLC_Normalize(123), "exponent"
    CheckEqual SLC_Normalize("-0.00"), SLC_Normalize(0), "negative zero"
    CheckDifferent SLC_Normalize("1,234"), SLC_Normalize(1234), "comma literal"
    CheckDifferent SLC_Normalize(True), SLC_Normalize(-1), "boolean"
    CheckEqual SLC_Normalize(" " & ChrW(160)), "", "empty normalized"
    CheckEqual SLC_Normalize("9007199254740993"), "#n:9007199254740993", "long text precision"
    CheckEqual SLC_Normalize(SLC_U("D64D AE38 B3D9 FF21 FF01 FF5E")), SLC_U("0023 0074 003A D64D AE38 B3D9 0041 0021 007E"), "mixed Unicode narrowing"
    CheckEqual SLC_Normalize(String$(4096, SLC_U("FF21"))), "#t:" & String$(4096, "A"), "maximum-length narrowing"
    CheckEqual SLC_Normalize(ChrW(&HFF00) & SLC_U("FF21") & ChrW(&HFF5F)), _
        "#t:" & ChrW(&HFF00) & "A" & ChrW(&HFF5F), "narrowing boundaries"
End Sub

Private Sub CheckEqual(ByVal a As String, ByVal b As String, ByVal label As String)
    If StrComp(a, b, vbBinaryCompare) <> 0 Then Err.Raise vbObjectError + 2199, , label
End Sub

Private Sub CheckDifferent(ByVal a As String, ByVal b As String, ByVal label As String)
    If StrComp(a, b, vbBinaryCompare) = 0 Then Err.Raise vbObjectError + 2199, , label
End Sub
