## Pandas Series

Series are Pandas data structures built on top of NumPy arrays. Almost every piece of data in a Pandas data structure has a NumPy array hiding underneath it. One of the differentiating factors between a NumPy array and a Pandas Series is that we can give a Series a custom index as well as an optional name, which would be analogous to column header or column title that we'd see in other tools. They can be created from other data types, like base Python lists or NumPy arrays, but more often than not, we're going to be importing them from external data sources like CSV or Excel files or SQL databases. Two or more Series grouped together form a Pandas DataFrame, so as soon as we start working with more than one column of data

1. Serios also contain an index and an optional name in additional to the array of data
2. They can be created from other typeof data, but usually imported from external source
3. Two or more Series grouped together from a Pandas DataFrame

Pandas Series have these key pointers:

1. values - the data array in the Series
2. indexes - the indexes array in the Series
3. name - the optional name for the Series (usufull for accrossing columns in a DataFrame)
4. dtype - the data type of the elements in the values array

Panda data types
![alt text](PandaDataTypes.png)

We can convert the data type in a Pandas Series by using the .astype() method and specifying desired data type, if compatable

Panda Series indexing and slicing totally similar to numpy methods

## .iloc[] and .loc[] access methods
The .iloc[] method is the prefered way to access values by their positional index
1. This method works even when Series have a custom, non-integer index
2. It is more efficient than slicing and is recommended by Pandas creators
df - Series or DataFrame
df.iloc[row position, column position]

The .loc[] method is the prefered way to access values by their custom labes. 
df.loc[row label, column label]

It is possible to have duplicate index values in Pandas Seriesor DataFrame. Accessing those indecies by their labels usin .loc[] returns allcorresponding raws. We can resetthe index in Oandas Series or DataFrame. back to the default range of integers by using the .reset_index() method 

We can filter a Series by passing a logical test into the .loc[] accessor (like arrays!)

![alt text](LogicalOperatorsAndMethods.png)

## Handling Missing datavalues. 
The missing data in Pandas is offen represented by NumPy NaN"
1. This is more efficient than Python "None" data type
2. Pandas treats NaN value as float, which allows them to be used in vectorized operations
np.nan creates a NaN value. Those are rearly created by by hand, and typically appear when reading in data from external sourse 
Pandas released its own missing data type Na. 
1. This allows missing values to be stored as integers, instead of needing to convert to float
2. This is still new feature, but most bugs end up converting the data to NumPy's NaN

The .isna() and .value_counts() methods let us identify missing data in Series. The .isna() returns True if value is missing and False otherwise. The .value_counts() method returns unique values and their frequency

The .dropna() and .fillna() methods let us handle missing data in Series
1. .dropna() - removes NaN values from Series or DataFrame
2. fillna(value) - replaces NaN values with given value

Pandas' .where() function different from NumPy' .where()
The method returns Series values based on a lofical condition.
df.where(logical test, value if False, inplace=False)
logical test - A logical expression that evaluates to True or False
value if False - Value to return when the expression is False
inplace=False - Whether to perform the operation in place (default is false)

## Applying custom functions to series
The .apply() methods lets you apply custom function to Pandas Series. This function wil not be Vectorized, so it is not as efficient as native functions

