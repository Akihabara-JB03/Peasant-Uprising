const std = @import("std");
pub fn main() !void {
    while (true) {
        std.debug.print("hello, world!!", .{});
    }
}
