//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const data = @import("data/day-one.zig");
const two_data = @import("data/day_two.zig");
const questions_two = @import("questions/day_two.zig");
const questions = @import("questions/day_one.zig");

test "aocDayOnePartOne" {
    const password = try questions.aocDayOnePartOne(&data.data);

    try std.testing.expectEqual(password, 1118);
}

test "aoc day one, part two" {
    const password = try questions.aoc_day_one_part_two(&data.data);

    try std.testing.expectEqual(6289, password);
}

test "aoc day two" {
    const summed_invalid_ids = try questions_two.day_two_part_one(&two_data.day_two_test_data);

    try std.testing.expectEqual(1227775554, summed_invalid_ids);
}
