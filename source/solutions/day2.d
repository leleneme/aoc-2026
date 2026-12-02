module solutions.day2;

import std.conv : to;
import std.algorithm.searching : countUntil;

private:
enum colors = "roygbv";
enum N = colors.length;

public:
string dayTwo(string input)
{
    auto position = 0;
    auto totalDistance = 0;

    foreach (c; input)
    {
        auto currentColor = position % N;
        auto targetColor = colors.countUntil(c);

        auto distance = (targetColor - currentColor + N) % N;

        if (distance == 0)
            distance = N;

        position += distance;
        totalDistance += distance;
    }

    return totalDistance.to!string;
}

string dayTwoPartTwo(string input)
{
    ulong[N] remaining;

    foreach (c; input)
    {
        auto index = colors.countUntil(c);
        remaining[index]++;
    }

    auto position = 0;
    auto totalDistance = 0;

    foreach (_; 0 .. input.length)
    {
        auto bestDistance = 0;
        auto bestColor = -1;

        foreach (i; 0 .. N)
        {
            if (remaining[i] == 0)
                continue;

            auto distance = (i - position + N) % N;

            if (distance == 0)
                distance = N;

            if (distance > bestDistance)
            {
                bestDistance = cast(int) distance;
                bestColor = cast(int) i;
            }
        }

        remaining[bestColor]--;
        position = bestColor;
        totalDistance += bestDistance;
    }

    return totalDistance.to!string;
}
