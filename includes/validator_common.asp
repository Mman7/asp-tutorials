<%

Function IsEmptyValue(val)
	IsEmptyValue = (Trim(val & "") = "")
End Function

Function IsValidMaxLength(val, maxLen)
	IsValidMaxLength = (Len(val) <= maxLen)
End Function

Function RegexTest(val, pattern, ignoreCase)
	Dim regex
	Set regex = New RegExp
	regex.Pattern = pattern
	regex.IgnoreCase = ignoreCase
	RegexTest = regex.Test(val)
	Set regex = Nothing
End Function

Function IsValidPositiveInt(val)
	If IsNumeric(val) Then
		IsValidPositiveInt = (CLng(val) > 0)
	Else
		IsValidPositiveInt = False
	End If
End Function

Function IsValidDate(val)
	On Error Resume Next
	IsValidDate = IsDate(val)
	On Error Goto 0
End Function

%>
