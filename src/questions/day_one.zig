const std = @import("std");

pub fn aocDayOnePartOne(turns: []const []const u8) !usize {
    var starting_point: usize = 50;
    var zeros: usize = 0;

    for (turns) |turn| {
        var is_left: bool = false;

        if (turn[0] == 'L') {
            is_left = true;
        }

        var turnAmount = try std.fmt.parseInt(usize, turn[1..], 10);

        reduceLargeNumber(&turnAmount);

        if (is_left) {
            if (turnAmount == starting_point) {
                zeros += 1;
                starting_point = 0;
                continue;
            }

            if (turnAmount > starting_point) {
                // wrap
                starting_point = (99 - (turnAmount - starting_point)) + 1;
                continue;
            }

            starting_point = starting_point - turnAmount;
            continue;
        }

        if (starting_point + turnAmount == 100) {
            zeros += 1;
            starting_point = 0;
            continue;
        }

        if (starting_point + turnAmount > 99) {
            starting_point = (starting_point + turnAmount) - 100;
            continue;
        }

        starting_point = starting_point + turnAmount;
    }

    return zeros;
}

fn reduceLargeNumber(amount: *usize) void {
    if (amount.* <= maxAmount) {
        return;
    }

    amount.* -= maxAmount;

    reduceLargeNumber(amount);
}

const maxAmount: usize = 100;
const addition_amount: usize = 1;

pub fn aoc_day_one_part_two(turns: []const []const u8) !usize {
    var current_location: usize = 50;
    var zeros: usize = 0;

    for (turns) |turn| {
        var is_left: bool = false;

        if (turn[0] == 'L') {
            is_left = true;
        }

        var turnAmount = try std.fmt.parseInt(usize, turn[1..], 10);

        reduce_large_number(&turnAmount, &zeros);

        if (is_left) {
            if (turnAmount == current_location) {
                zeros += addition_amount;
                current_location = 0;
                continue;
            }

            if (turnAmount > current_location) {
                if (current_location != 0) {
                    zeros += addition_amount;
                }

                // wrap
                current_location = (99 - (turnAmount - current_location)) + 1;
                continue;
            }

            current_location = current_location - turnAmount;
            continue;
        }

        if (current_location + turnAmount == 100) {
            zeros += addition_amount;
            current_location = 0;
            continue;
        }

        if (current_location + turnAmount > 99) {
            if (current_location != 0) {
                zeros += addition_amount;
            }
            current_location = (current_location + turnAmount) - 100;
            continue;
        }

        current_location = current_location + turnAmount;
    }

    std.debug.print("Zeros: {d}", .{zeros});

    return zeros;
}

fn reduce_large_number(amount: *usize, zeros: *usize) void {
    if (amount.* <= maxAmount) {
        return;
    }

    zeros.* += addition_amount;
    amount.* -= maxAmount;

    reduce_large_number(amount, zeros);
}
