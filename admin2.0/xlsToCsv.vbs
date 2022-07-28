if WScript.Arguments.Count < 2 Then
    WScript.Echo "Error! Please specify the source path and the destination. Usage: XlsToCsv SourcePath.xls Destination.csv"
    Wscript.Quit
End If
Dim oExcel
Set oExcel = CreateObject("Excel.Application")
Dim oBook
Set oBook = oExcel.Workbooks.Open(Wscript.Arguments.Item(0))

Dim FSO
Set FSO = CreateObject("Scripting.FileSystemObject")

If FSO.FileExists(WScript.Arguments.Item(1)) Then
  FSO.DeleteFile WScript.Arguments.Item(1)
End If

oBook.SaveAs WScript.Arguments.Item(1), 6

  FSO.DeleteFile WScript.Arguments.Item(0)

oBook.Close False
oExcel.Quit
WScript.Echo "Done!"