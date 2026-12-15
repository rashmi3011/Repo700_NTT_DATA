[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "sales csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"sales csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "e5658eed-a39d-4d40-a0d3-7fef00640f5f"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f543156f-b55e-42d7-9f46-8411eaae8332"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "new_data"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "sales.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 9, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"SalesOrderNumber", type text}, {"SalesOrderLineNumber", Int64.Type}, {"OrderDate", type date}, {"CustomerName", type text}, {"EmailAddress", type text}, {"Item", type text}, {"Quantity", Int64.Type}, {"UnitPrice", type number}, {"TaxAmount", type number}}),
  #"Removed columns" = Table.RemoveColumns(#"Changed column type", {"SalesOrderLineNumber"}),
  #"Duplicated column" = Table.DuplicateColumn(#"Removed columns", "Quantity", "Quantity - Copy"),
  #"Removed columns 1" = Table.RemoveColumns(#"Duplicated column", {"Quantity - Copy"}),
  #"Duplicated column 1" = Table.DuplicateColumn(#"Removed columns 1", "Quantity", "Quantity - Copy"),
  #"Removed columns 2" = Table.RemoveColumns(#"Duplicated column 1", {"Quantity - Copy", "Quantity"}),
  #"Split column by delimiter" = Table.SplitColumn(#"Removed columns 2", "CustomerName", Splitter.SplitTextByDelimiter(" "), {"CustomerName.1", "CustomerName.2"}),
  #"Renamed columns" = Table.RenameColumns(#"Split column by delimiter", {{"CustomerName.1", "FirstName"}, {"CustomerName.2", "LastName"}})
in
  #"Renamed columns";
shared #"sales csv_DataDestination" = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[lakehouseName = "Lakehouse_pipeline_demo"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "sales _dataflow", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
