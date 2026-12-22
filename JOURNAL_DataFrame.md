## DaraFrame

DataFrames are Pandas "tables" made up from columns and rows. Each column and row in DataFrame is a Pandas Series that shares the same row index. The column headers works as a column index that contains the Series names. 
![alt text](DataFrames.png)

DataFrame have these key properties:

1. shape - the number of rows and columns in DataFrame (the index is not considered a column)
2. index = the row index in a DataFrame, by default a range of integers (axis=0)
3. columns - the column index in a DataFrame, represented by the Series names (axes=1)
4. axes - the row and column indecies in a DataFrame
5. dtype - the data typeof each Series in a DataFrame (they can be different!)

DataFrames mostly created by reading in a flat file(csv, text or tsv) with Pandas read_csv() function

## DataFrame methods

There's several very helpful DataFrame methods that allow us to quickly understand what's inside of a DataFrame, and get a sense for some of the statistics on our columns. 

1. head() -  This returns the first five rows of the DataFrame. By default, this returns five, but we can modify the number returned by passing an integer into the argument. 
2. tail() -  is the counterpart to head, so this will return the last nrows of the DataFrame. Again, five by default, but this can be changed. 
3. sample -  method will return a random sample of rows from our DataFrame. It will only return one row by default, but if we want to return a larger random sample, we can specify the number of rows we want to return.
4. info - This returns key details on DataFrame size, the columns in our DataFrame, as well as data types, the number of missing values in each column, as well as memory usage. 
5. describe - This is a very powerful method that returns descriptive statistics for the columns in our DataFrame. By default, this will only return statistics on numeric columns, so either floats or integers, but we can use the include argument to specify more columns and get more statistics.
