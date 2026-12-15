# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "44db6cba-ab47-44c0-9478-890fb0d1f7d9",
# META       "default_lakehouse_name": "Lakehouse700",
# META       "default_lakehouse_workspace_id": "e5658eed-a39d-4d40-a0d3-7fef00640f5f",
# META       "known_lakehouses": [
# META         {
# META           "id": "44db6cba-ab47-44c0-9478-890fb0d1f7d9"
# META         }
# META       ]
# META     },
# META     "environment": {}
# META   }
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("Files/sales.csv")
# df now is a Spark DataFrame containing CSV data from "Files/sales.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
