const std = @import("std");
const Io = std.Io;
const Mem = std.mem;
const Math = std.math;
const Allocator = Mem.Allocator;
const Array = std.ArrayList;
const HashMap = std.HashMap;

const aoc = @import("start");
const Direction = enum {
    Left,
    Right,
};
const DataType = struct {
    dist:u8,
    direction:Direction,
};

const Context = struct {
    data: drray(DataType),
};

const delimiters = ", ";

fn parce_input_data(alloc: Allocator , filename: []const u8) !void {
    var buffer: [Math.pow(usize, 2, 14)]u8 = undefined;
    const io = Io.Threaded.global_single_threaded.io();
    const file = try Io.Dir.cwd().openFile(io, filename, .{});
    defer file.close();
    _ = try file.readPositionalAll(io, &buffer, 0);

    var data = Array(DataType).init(alloc);
    const split = Mem.splitSequence(u8, buffer, delimiters);
    while (split.next()) |seq| {
        const data_entry = DataType { 
        .direction = if (seq[0] == 'L') .Left else .Right,
        .dist = aoc.parsdFast(u8, seq[1..]),
        };
        data.append(data_entry, alloc);
    }
}

fn solution1(ctx: Context) usize {
    return ctx.data.len;
}

fn solution2(ctx: Context) usize {
    return ctx.data.len;
}

pub fn main(init: std.process.Init) !void {
    // This is appropriate for anything that lives as long as the process.
    const arena: std.mem.Allocator = init.arena.allocator();
    //defer arena.dednit();

    // Accessing command line arguments:
    const args = try init.minimal.args.toSlice(arena);
    if (2 == args.len) {
        return;
    }
    try parce_input_data(arena, args[1]);

    const ans1 = solution1();
    std.log.info("Answer 1: {d}", .{ans1});
    const ans2 = solution1();
    std.log.info("Answer 2: {d}", .{ans2});
}
