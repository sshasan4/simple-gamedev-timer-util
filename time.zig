const std = @import("std");

const nanoToDelta = 1.0 / 1_000_000_000.0;

pub const Timer = struct {
    io: std.Io,
    clock: std.Io.Clock,
    last_time: i96,
    delta_time: f64,
    fps: f64,
    fps_accum_time: f64,
    frame_count: u32,
    update_interval: f64,
    bench_start_time: i96 = 0,

    pub fn init(io: std.Io, fps_interval: ?f64) @This() {
        return .{
            .io = io,
            .clock = std.Io.Clock.awake,
            .last_time = 0,
            .delta_time = 0,
            .fps = 0,
            .fps_accum_time = 0,
            .frame_count = 0,
            .update_interval = fps_interval orelse 1, // Updates `Timer.fps` every second by default
        };
    }

    /// Finds `.delta_time` from `.current_time` - `.last_time` the function was called
    ///
    /// Adds up `.delta_time` to `.fps_accum_time`. When `.fps_accum_time` gets bigger than `.update_interval` it updates `.fps`
    pub fn update(self: *@This()) void {
        const current_time = self.clock.now(self.io).nanoseconds;
        self.delta_time = @as(f64, @floatFromInt(current_time - self.last_time)) * nanoToDelta;
        self.last_time = current_time;
        self.fps_accum_time += self.delta_time;
        self.frame_count += 1;

        if (self.fps_accum_time >= self.update_interval) {
            self.fps = @as(f64, @floatFromInt(self.frame_count)) / self.fps_accum_time;
            self.fps_accum_time -= self.update_interval;
            self.frame_count = 0;
        }
    }

    pub fn start(self: *@This()) void {
        self.bench_start_time = self.clock.now(self.io).nanoseconds;
    }
    pub fn stop(self: *@This(), label: []const u8) void {
        const current_time = self.clock.now(self.io).nanoseconds;
        const result = @as(f64, @floatFromInt(current_time - self.bench_start_time)) * nanoToDelta;
        std.debug.print("{s}: {d:.5}s\n", .{ label, result });
    }
};
