## NumPy

Both pandas and NumPy introduce new data structures that make data processing much more efficient, as well as contain very convenient built-in functions for data analysis. 

Pandas is Python's most widely used library for data analysis and contains functions for accessing, aggregating, joining, and analyzing data. The most commonly used data structure in pandas is the DataFrame, which is a tabular data structure that we can consider analogous to SQL tables or Excel worksheets. And just about anything you can do in either SQL or Excel can be done in pandas. 

NumPy stands for Numerical Python. It's an open source library that is the universal standard for working with numerical data in Python. It informs the foundation of other libraries, like pandas. NumPy arrays leveraged is used by machine learning libraries, like scikit-learn pandas DataFrames are built on top of NumPy arrays and can leverage NumPy functions.

## Array

np.array(range(5))

So this array function will convert things like Python lists and tuples into NumPy arrays. Key properties of an NumPy array are 
1. ndim or the number of dimensions slash axes in the array. You can have three-dimensional, four-dimensional, or five-dimensional arrays, but we're going to focus on one and two-dimensional arrays since that most closely corresponds with the type of data we work with this list. 

2. shape - is the size of the array for each dimension. 

3. size -  which is the total number of elements in the array. 

4. dtype, which is the data type of the array or the elements in the array. 

Other array creating functions:

1. ones((rows, clos), dtype) - function will create an array of ones of a given size stored as a float by default. 2. zeros((rows, clos), dtype) - creates an array of zeros of given size, by default float type. a
3. arange(start, stop, step) is equivalent to a Python range. Creates an array of integers of given start and stop values, and a step size (only stop size required and it is not inclusive). It will just automatically create a NumPy array as opposed to us having to call the array function on a Python range. For example, np.arange 10 will create an array with the integer 0 through 9, just like range 10 and base Python would create a sequence of integer from 0 to 9. 
4. linspace(start, stop, n) is a very handy function. Creates an array of integers of given start and stop values with n elements, separated by consistent step size (stop is ionclusive). 
5. reshape(rows, cols) - changes the array to specified dimensions, if compatible
6. identity(n, dtype=None) creates a square n × n identity matrix with 1s on the main diagonal and 0s everywhere else

## Rundom number array

1. default_rng(seed) - creates a random number generator (the seed is for reproducibility)

2. random(n) - returns n rundom numbers from a uniform distribution between 0 and 1 

3. normal(mean, stdev, n) - returns n rundom numbers from a normal distribution with a given mean and standard deviation

## Array index

Indexing and slicing one-demensional array is the same as base Python
1. array[index] - indexing to access a single element(0-indexed)

2. slice[start:stop:step size] - slicing to access a seriis of elements (stop is not inclusive)

In two-demensional array indexing & slicing requires an extra index or slice

1. array[row index, column index] - indexing to access a single element(0-indexed)

2. slice[start:stop:step size, start:stop:step size] - slicing to access a seriis of elements (stop is not inclusive)

## Multiple arithmetic operations anf filtering with arrays

NumPy allows for the performance of various arithmetic operations on arrays and their elements, such as addition, multiplication, and subtraction.

Filtering arrays and filtering data is one of the core data manipulation operations we need to perform as analysts. Filtering our data is going to be super important and something we do very frequently in Pandas and in other data tools. We can filter arrays by indexing them with a logical test. 

Array filtering in NumPy primarily works through Boolean Indexing (also known as boolean masking). Instead of using slow for loops, NumPy allows you to evaluate a condition across an entire array at once and extract only the matching elements

1. Boolean Indexing
    1.1 Create a Boolean Mask. When you apply a comparison operator (like >, <, ==) to a NumPy array, it evaluates every element and returns a new array of True and False values with the exact same shape.
    1.2 Apply the Mask. When you pass that boolean array inside square brackets [] of the original array, NumPy extracts only the elements at the positions where the mask is True
2. Combining Multiple Conditions. To filter using multiple conditions, you must use bitwise logical operators instead of Python's standard and, or, and not keywords:
    2.1 AND (&): Both conditions must be true.
    2.2 OR (|): At least one condition must be true.
    2.3 NOT (~): Inverts the boolean mask
3. Key Behaviors & Alternatives
    3.1 Copies vs. Views: Filtering via boolean indexing always returns a copy of the data, meaning modifying the filtered array will not affect the original array.
    3.2 Dimensionality: Applying a boolean mask to a multi-dimensional array (like a 2D matrix) automatically flattens the output into a 1D array of matching values.
    3.3 Preserving Shape (np.where): If you want to filter a 2D array while keeping its original rows and columns, use np.where(condition, value_if_true, value_if_false). This replaces non-matching elements with a placeholder (like 0 or np.nan) instead of removing them

Array agrigation methods lets calculate metrics like sum, mean, and max
1. sum() - returns the summ off all valueus in an array
2. max() - returns the largest value in an array
3. mean() - reteruns the average of the values in an array
4. min() - returns the smallest value in an array
5. median() - returns the median value in an arry
6. percentile(array, n) - returns a value in the n th percentile in an array
7. unique(array) - returns unique values in an array
8. sort() - sorts array items 

## Vectorization and Broadcasting

Vectorization is a process of pushing array operations into optimized C code, which is easier to write and more efficient than writing for loops. So I've alluded to this a little bit, but Python is actually built on top of the C language. The C language is a very challenging language to write, but it gives the user great control over things like memory management, and efficiency. So what NumPy and Pandas have done is write convenient functions for us that push a lot of the operations that we'd normally perform in Python down into the C language, which provide immense efficiency benefits.

Python vectorization is the practice of replacing explicit Python for loops with batch operations executed simultaneously on entire arrays or data series. Using scientific libraries like NumPy and pandas, these operations are delegated to pre-compiled C, C++, or Fortran code rather than running through the slower Python interpreter.

Converting and multipying two arrays ~86 times faster!

TIP: Use vectorized operations whenever possible when multiplying data, and avoid writing loops!

Broadcasting is what allows us to perform vectorized operations with arrays of different sizes where NumPy will expand the smaller array to quote unquote fit the larger one. And so the simplest example of this is looking at single values, also known as scalars which can be broadcast into arrays of any dimension. 
1. Single values (scalars) can be broadcasted into array of any dimensions 
2. Dimensions with a length greater than one must be the same size