const std = @import("std");
const time_formatter = @import("time_formatter.zig");

pub fn log(comptime level: std.log.Level, comptime format: []const u8, args: anytype) void {
    const timestamp = std.time.milliTimestamp(); // Milliseconds since epoch
    var buf: [32]u8 = undefined;
    const human_time = time_formatter.formatEpochToHuman(timestamp, &buf) catch |err| {
        std.log.err("Failed to format time: {any}", .{err});
        return;
    };
    // const time_str = std.fmt.bufPrint(&buf, "{d}", .{human_time}) catch "unknown";
    switch (level) {
        .err => std.log.err("{s} " ++ format, .{human_time} ++ args),
        .warn => std.log.warn("{s} " ++ format, .{human_time} ++ args),
        .info => std.log.info("{s} " ++ format, .{human_time} ++ args),
        .debug => std.log.debug("{s} " ++ format, .{human_time} ++ args),
    }
}
