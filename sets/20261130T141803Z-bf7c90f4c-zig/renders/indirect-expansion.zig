const std = @import("std");

// sh2.* runtime helpers — TODO: implement (harness/sh2-namespace.json)
fn sh2TODO(name: []const u8) noreturn {
    std.debug.print("TODO sh2.{s}\n", .{name});
    std.process.exit(2);
}

fn sh2ToInt(s: []const u8) i64 {
    return std.fmt.parseInt(i64, std.mem.trim(u8, s, " \t\n\r"), 10) catch 0;
}

var sh2_io: ?std.Io = null;

fn sh2Run(argv: []const []const u8) []const u8 {
    const io = sh2_io orelse return "";
    const result = std.process.run(std.heap.page_allocator, io, .{
        .argv = argv,
        .stdout_limit = .limited(1 << 20),
    }) catch return "";
    return std.mem.trimEnd(u8, result.stdout, "\n");
}

fn sh2Join() []const u8 {
    sh2TODO("join");
    return "";
}

pub fn main(init: std.process.Init) !void {

    var a: [1024]i64 = undefined;
    var a_len: usize = 0;
    var s: []const u8 = "";

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;
    sh2_io = init.io;

    s = "set"; // line 5
    a_len = 0; // line 6
    a[a_len] = sh2ToInt("x");
    a_len += 1;
    a[a_len] = sh2ToInt("y");
    a_len += 1;
    _ = sh2Run(&[_][]const u8{"declare", "-A", [_] []const u8{"[k1]=v1", "[k2]=v2"}}); // line 7
    // TODO(unsupported): join → sh2.join // line 8
    // TODO(unsupported): join → sh2.join
    try stdout.print("{s}{s}\n", .{"scalar=", sh2Join()});
    try stdout.flush();
    // TODO(unsupported): join → sh2.join // line 9
    // TODO(unsupported): join → sh2.join
    try stdout.print("{s}{s}\n", .{"array=", sh2Join()});
    try stdout.flush();
    // TODO(unsupported): join → sh2.join // line 10
    // TODO(unsupported): join → sh2.join
    try stdout.print("{s}{s}\n", .{"hash=", sh2Join()});
    try stdout.flush();
    _ = sh2Run(&[_][]const u8{"unset", "u"}); // line 11
    // TODO(unsupported): join → sh2.join // line 12
    // TODO(unsupported): join → sh2.join
    try stdout.print("{s}{s}\n", .{"unset=", sh2Join()});
    try stdout.flush();
    _ = &a;
    _ = &s;
}
// 8 construct(s) lowered to TODO markers