const std = @import("std");

// There certainly is a more efficient way of doing this, however,
// I have choosen to just walk them. I want to learn zig, and this
// will give me a chance to make some memory and clean it up, and
// to do a basic string algorithm and some conversion in zig.
// 1. We will walk all numbers from a->b, add them to an array.
// 2. Each array will then be mapped through and copied to a string array
// 3. we will then walk the string array, and for each value start from the
// outside and walk in. If each digit equals its counterpart then we know it
// is a match
// 4. For each match, take the string array index number and index into the number
// array. Add it to the usize to return.
pub fn day_two_part_one(data: []const []const u8) !usize {
    var total_invalid_ids: usize = 0;

    for (data) |range| {
        var str_buf: [32]u8 = undefined;

        var split = std.mem.splitAny(u8, range, "-");
        const first = split.next();
        const last = split.next();

        var first_num = try std.fmt.parseInt(usize, first.?, 10);
        const last_num = try std.fmt.parseInt(usize, last.?, 10);

        while (first_num <= last_num) {
            const str_first_num = try std.fmt.bufPrint(&str_buf, "{d}", .{first_num});

            check_for_anagram(&total_invalid_ids, str_first_num, first_num);

            first_num += 1;
        }
    }

    std.debug.print("summed_invalid_ids: {d}", .{total_invalid_ids});

    return total_invalid_ids;
}

fn check_for_anagram(anamgram_count: *usize, prospective_num: []u8, num: usize) void {
    const prospective_num_length = prospective_num.len;

    for (0..prospective_num_length) |i| {
        const end_idx = prospective_num_length - i - 1;
        if (i == end_idx or i < end_idx) {
            return;
        }

        if (prospective_num[i] != prospective_num[end_idx]) {
            anamgram_count.* += num;
            return;
        }
    }
}
