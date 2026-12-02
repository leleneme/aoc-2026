module solutions.day1;

import std.range : take;
import std.array : array;
import std.algorithm : sort, map, reduce;
import std.string : lineSplitter;
import std.conv : to;
import std.functional : binaryFun;

private:

auto common(alias op, T)(T[] arr, size_t n)
{
    size_t[T] counts;

    foreach (item; arr)
        counts[item]++;

    auto entries = counts
        .byKeyValue
        .array
        .sort!(binaryFun!op);

    return entries
        .take(n)
        .map!(e => e.key)
        .array;
}

int[] mostCommon(int[] arr, int n) => common!"a.value > b.value"(arr, n);
int[] leastCommon(int[] arr, int n) => common!"a.value < b.value"(arr, n);

string impl(alias fn)(string input)
{
    auto numbers = input
        .lineSplitter
        .array
        .to!(int[]);

    return reduce!"a*b"(fn(numbers, 3))
        .to!string;
}

public:

string dayOne(string input) => impl!(mostCommon)(input);

string dayOnePartTwo(string input) => impl!(leastCommon)(input);
