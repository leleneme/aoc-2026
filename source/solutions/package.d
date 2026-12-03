module solutions;

import std.conv : to;

enum DayCount = 3;

static foreach (n; 1 .. DayCount + 1)
{
    mixin("public import solutions.day" ~ n.to!string ~ ";");
}
