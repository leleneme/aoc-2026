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

// TODO, use less memory and time, 4ms is too much
string dayThree(string input)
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
                points ~= Point(x, y);
            }
        }
    }

    ulong maxX = 0;

    foreach (p; points)
    {
        pointSet[p] = true;
        if (p.x > maxX)
            maxX = p.x;
    }

    Square[] squares;

    foreach (i, p1; points)
    {
        Point[] candidates;

        // given p1, find any points on the same row
        foreach (x; (p1.x + 1) .. (maxX + 1))
        {
            auto candidate = Point(x, p1.y);

            if (candidate in pointSet)
            {
                candidates ~= candidate;
            }
        }

        // for each point in the same row
        foreach (p2; candidates)
        {
            auto dx = p2.x - p1.x;

            // check if there are points below p1 and p2, that could form a square
            auto p3 = Point(p1.x, p1.y - dx);
            auto p4 = Point(p2.x, p2.y - dx);
            if ((p3 in pointSet) && (p4 in pointSet))
            {
                Square sq = [p1, p2, p3, p4];
                squares ~= sq;
            }
        }

    }

    return (squares.length).to!string;
}

string dayThreePartTwo(string input)
{
    return "";
}
