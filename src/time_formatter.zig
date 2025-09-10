const std = @import("std");

pub fn formatEpochToHuman(epoch_ms: i64, buf: []u8) ![]const u8 {
    const epoch_secs = @divFloor(epoch_ms, 1000); // Convert ms to seconds
    const epoch = std.time.epoch.EpochSeconds{ .secs = @intCast(epoch_secs) };
    const daytime = epoch.getDaySeconds();
    const epoch_day = epoch.getEpochDay();

    // Calculate date components (approximate, UTC)
    const days_since_epoch = epoch_day.day; // u32
    const years_since_1970 = @divFloor(days_since_epoch, 365); // Approximate
    const year = 1970 + years_since_1970;
    const remaining_days = days_since_epoch - (years_since_1970 * 365);
    const month = @as(u32, @min(@divFloor(remaining_days, 30) + 1, 12)); // Cast to u32
    const day = remaining_days - ((month - 1) * 30) + 1;

    const hours = daytime.getHoursIntoDay();
    const minutes = daytime.getMinutesIntoHour();
    const seconds = daytime.getSecondsIntoMinute();

    return std.fmt.bufPrint(buf, "{d:0>4}-{d:0>2}-{d:0>2} {d:0>2}:{d:0>2}:{d:0>2}", .{
        year, month, day, hours, minutes, seconds,
    });
}
