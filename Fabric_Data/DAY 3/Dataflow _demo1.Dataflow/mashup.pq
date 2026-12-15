[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "orders_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared orders = let
  Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/MicrosoftLearning/dp-data/main/orders.csv"), [Delimiter = ",", Columns = 7, Encoding = 65001]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"SalesOrderID", Int64.Type}, {"OrderDate", type date}, {"CustomerID", Int64.Type}, {"LineItem", Int64.Type}, {"ProductID", Int64.Type}, {"OrderQty", Int64.Type}, {"LineItemTotal", type number}}),
  #"Removed columns" = Table.RemoveColumns(#"Changed column type", {"LineItem"}),
  #"Keep top rows" = Table.FirstN(#"Removed columns", 50),
  #"Add column" = Table.AddColumn(#"Keep top rows", "Month", each Date.Month(Date.From([OrderDate])), Int64.Type),
  #"Added Year" = Table.AddColumn(#"Add column", "Year", each Date.Year([OrderDate]), Int64.Type),
  #"Removed OrderDate" = Table.RemoveColumns(#"Added Year", {"OrderDate"}),
  #"Added Tax Exemption" = Table.AddColumn(#"Removed OrderDate", "Tax Exemption", each if [OrderQty] > 4 then "Tax applied" else "Tax exempted", type text)
in
  #"Added Tax Exemption";
shared orders_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[lakehouseName = "Lakehouse700"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "orders", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
