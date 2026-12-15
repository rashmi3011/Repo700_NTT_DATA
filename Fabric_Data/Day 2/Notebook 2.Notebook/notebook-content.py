# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "45c5715c-1ceb-43de-818a-1ec41715b1d3",
# META       "default_lakehouse_name": "Lakehouse_notebook_demo",
# META       "default_lakehouse_workspace_id": "e5658eed-a39d-4d40-a0d3-7fef00640f5f",
# META       "known_lakehouses": [
# META         {
# META           "id": "45c5715c-1ceb-43de-818a-1ec41715b1d3"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("Files/orders/2019.csv")
# df now is a Spark DataFrame containing CSV data from "Files/orders/2019.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("Files/orders/2020.csv")
# df now is a Spark DataFrame containing CSV data from "Files/orders/2020.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
