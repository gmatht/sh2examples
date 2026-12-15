const std = @import("std");

pub fn main(init: std.process.Init) !void {

    var OPTIONS_SPEC: []const u8 = "";

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;

    OPTIONS_SPEC = "--branch=<newname> ";
    try stdout.print("{s}", .{"OPTIONS_SPEC=[--branch=<newname> ]\n"});
    try stdout.flush();
    _ = &OPTIONS_SPEC;
}