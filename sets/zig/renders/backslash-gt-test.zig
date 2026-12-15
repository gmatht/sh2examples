const std = @import("std");

pub fn main(init: std.process.Init) !void {

    var a: i64 = 0;
    var b: i64 = 0;

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;

    a = 5; // line 3
    b = 10; // line 4
    if (("5\"\\>\"10" .len != 0)) {
        try stdout.print("{s}\n", .{"a > b"});
    try stdout.flush();
    }
    try stdout.print("{s}", .{"a=[5]\n"});
    try stdout.flush();
    try stdout.print("{s}", .{"b=[10]\n"});
    try stdout.flush();
    _ = &a;
    _ = &b;
}