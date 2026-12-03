import solutions;

import std.format : format;
import std.stdio : writefln;
import std.typecons : tuple;
import std.file : readText, exists;
import std.datetime.stopwatch : StopWatch, AutoStart;

alias DayFn = string function(string);

struct DayDef
{
	string name;
	const DayFn partOne;
	const DayFn partTwo;
}

const auto days = [
	DayDef("Dusty Shed", &dayOne, &dayOnePartTwo),
	DayDef("Fulminating Farmland", &dayTwo, &dayTwoPartTwo),
	DayDef("Foggy Forest", &dayThree, &dayThreePartTwo),
];

auto runWithStopWatch(DayFn fn, string input)
{
	auto sw = StopWatch(AutoStart.yes);
	auto result = fn(input);
	sw.stop();

	return tuple!("elapsed", "result")(sw.peek, result);
}

void main()
{
	foreach (i, day; days)
	{
		writefln("-- Day %d: %s --", i + 1, day.name);

		auto inputFilename = format("inputs/day%d.txt", i + 1);
		if (!exists(inputFilename))
		{
			writefln("Input file for day %d not found, skipping it...", i + 1);
			continue;
		}

		auto input = readText(inputFilename);

		foreach (partIndex, part; [day.partOne, day.partTwo])
		{
			auto run = runWithStopWatch(part, input);
			writefln("Part %d: %s (%s)", partIndex + 1, run.result, run.elapsed);
		}
	}
}
