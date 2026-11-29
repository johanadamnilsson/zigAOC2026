//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;

fn parseFast(comptime T: type, buffer: [] const u8) T {
    return std.fmt.parseInt(T, buffer, 10) catch unreachable;
}
