const std = @import("std");

pub fn main(init: std.process.Init) !void {

    var p: []const u8 = "";

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;

    p = "/usr/local/bin/example"; // line 3
    try stdout.print("{s}\n", .{"example"});
    try stdout.flush();
    _ = &p;
}