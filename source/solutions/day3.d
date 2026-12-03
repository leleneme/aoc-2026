module solutions.day3;

import std.conv : to;
import std.array : array;
import std.string : lineSplitter;
import std.typecons : Tuple;

alias Point = Tuple!(ulong, "x", ulong, "y");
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
    string[] lines = input.lineSplitter.array;
    assert(lines.length != 0);

    Point[] points;
    bool[Point] pointSet;

    foreach (y, line; lines)
    {
        foreach (x, ch; line)
        {
            if (ch == '#')
            {
                auto p = Point(x, y);
                points ~= p;
                pointSet[p] = true;
            }
        }
    }

    ulong count = 0;

    foreach (p1; points)
    {
        foreach (p2; points)
        {
            auto dx = p2.x - p1.x;
            auto dy = p2.y - p1.y;

            if (dx == 0 && dy == 0)
                continue;

            // rotate 90º counterclockwise.
            auto p3e = Point(p1.x - dy, p1.y + dx) in pointSet;
            auto p4e = Point(p2.x - dy, p2.y + dx) in pointSet;

            if (p3e && p4e)
                count++;
        }
    }

    return (count / 4).to!string;
}
