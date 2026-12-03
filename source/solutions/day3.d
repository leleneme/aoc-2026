module solutions.day3;

import std.stdio;
import std.conv : to;
import std.array : array;
import std.algorithm : count, map, sort;
import std.string : lineSplitter, outdent;
import std.typecons : Tuple, tuple;

struct Point
{
    ulong x, y;

    int opCmp(const ref Point other) const
    {
        if (x != other.x)
            return x < other.x ? -1 : 1;
        if (y != other.y)
            return y < other.y ? -1 : 1;
        return 0;
    }
}

alias Square = Point[4];

public:

string dayThree(string input)
{
    auto lines = input.lineSplitter.array;
    assert(lines.length != 0);

    bool[Point] pointSet;
    Point[][] rows;

    foreach (y, line; lines)
    {
        foreach (x, ch; line)
        {
            if (ch == '#')
            {
                auto p = Point(x, y);

                pointSet[p] = true;

                if (rows.length <= y)
                    rows.length = y + 1;

                rows[y] ~= p;
            }
        }
    }

    ulong count = 0;

    foreach (row; rows)
    {
        foreach (i, p1; row)
        {
            foreach (p2; row[i + 1 .. $])
            {
                auto dx = p2.x - p1.x;

                auto p3e = Point(p1.x, p1.y - dx) in pointSet;
                auto p4e = Point(p2.x, p2.y - dx) in pointSet;

                if (p3e && p4e)
                    count++;
            }
        }
    }

    return count.to!string;
}

string dayThreePartTwo(string input)
{
    return "TODO";
}
