//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const data = @import("data/day-one.zig");
const questions = @import("questions/day_one.zig");

test "aocDayOnePartOne" {
    const password = try questions.aocDayOnePartOne(&data.data);

    try std.testing.expectEqual(password, @as(usize, 1118));
}

test "aoc day one, part two" {
    const password = try questions.aoc_day_one_part_two(&data.data);

    try std.testing.expectEqual(6289, @as(usize, password));
}
