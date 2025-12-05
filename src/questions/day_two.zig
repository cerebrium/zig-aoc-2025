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
    // const total_invalid_ids: usize = 0;

    for (data) |range| {
        const number_range = create_arr_list();
        const string_range = create_arr_list();

        var str_buf: [usize]u8 = undefined;

        const split = std.mem.splitAny(u8, range, "-");
        const first: []const u8 = try split.buffer[0];
        const last: []const u8 = try split.buffer[2];

        var first_num = try std.format.parseInt(usize, first, 10);
        const last_num = try std.format.parseInt(usize, last, 10);

        while (first_num <= last_num) {
            const str_first_num = try std.fmt.bufPrint(&str_buf, "{d}", .first_num);
            string_range.append(str_first_num);

            number_range.append(first_num);
            first_num += 1;
        }
    }
}

fn create_arr_list() Aligned(usize) {
    const alloc = std.heap.page_allocator;
    defer alloc.destroy(num_alloc);

    const range = std.ArrayList(usize).initBuffer(alloc);

    return range;
}
