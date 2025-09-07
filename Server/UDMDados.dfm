object DMDados: TDMDados
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Password=root'
      'Database=restaurante'
      'DriverID=MySQL')
    Left = 216
    Top = 24
  end
  object QDados: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 328
    Top = 104
  end
end
