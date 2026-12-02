import solutions;

import std.stdio : writefln;
import std.file : readText, exists;
import std.format : format;
import std.datetime.stopwatch : StopWatch, AutoStart;
import std.typecons : tuple, Tuple;

alias DayFn = string function(string);

struct DayDef
{
	string name;
	const DayFn partOne;
	const DayFn partTwo;
}

const auto days = [
	DayDef(name: "Dusty Shed", partOne: &dayOne, partTwo: &dayOnePartTwo),
	DayDef(name: "Fulminating Farmland", partOne: &dayTwo, partTwo: &dayTwoPartTwo)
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
