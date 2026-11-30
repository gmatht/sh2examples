const std = @import("std");

// sh2.* runtime helpers — TODO: implement (harness/sh2-namespace.json)
fn sh2TODO(name: []const u8) noreturn {
    std.debug.print("TODO sh2.{s}\n", .{name});
    std.process.exit(2);
}

fn sh2Truthy(s: []const u8) bool {
    return s.len != 0;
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

fn sh2Capture() []const u8 {
    sh2TODO("capture");
    return "";
}

fn sh2Exec() []const u8 {
    sh2TODO("exec");
    return "";
}

fn sh2Param() []const u8 {
    sh2TODO("param");
    return "";
}

pub fn main(init: std.process.Init) !void {

    var emp: []const u8 = "";
    var s: []const u8 = "";
    var un: []const u8 = "";
    var x: []const u8 = "";

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;
    sh2_io = init.io;

    s = "set"; // line 39
    emp = ""; // line 40
    un = "temp"; // line 41
    _ = sh2Run(&[_][]const u8{"unset", "un"}); // line 42
    // TODO(unsupported): exec → sh2.exec // line 44
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 45
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 46
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 47
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    _ = sh2Run(&[_][]const u8{"eval", "echo \"eval: [${un+}] [${emp+}] [${s+}] [${never+}]\""}); // line 49
    _ = sh2Run(&[_][]const u8{"eval", "echo \"eval-dash: [${un-D}] [${emp-D}] [${s-D}] [${never-D}]\""}); // line 50
    _ = sh2Run(&[_][]const u8{"eval", "echo \"eval-colon: [${un:-C}] [${emp:-C}] [${s:-C}] [${never:-C}]\""}); // line 51
    x = sh2Capture(); // line 56
    try stdout.print("{s}{s}\n", .{"cmdsub=", x});
    try stdout.flush(); // line 57
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}", .{"pipe:[", sh2Param(), "][", sh2Param(), "][", sh2Param(), "][", sh2Param(), "]", "\n"});
    try stdout.flush();
    _ = sh2Run(&[_][]const u8{"cat"});
    // TODO(unsupported): param → sh2.param // line 59
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"sub:[", sh2Param(), "][", sh2Param(), "][", sh2Param(), "][", sh2Param(), "]"});
    try stdout.flush();
    _ = sh2Run(&[_][]const u8{"eval", "ueq=${un=U}; echo \"eval-eq=[$ueq] un=[$un]\""}); // line 63
    _ = sh2Run(&[_][]const u8{"eval", "ecol=${emp:=E}; echo \"eval-ceq=[$ecol] emp=[$emp]\""}); // line 64
    // TODO(unsupported): param → sh2.param // line 65
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"final: [", sh2Param(), "] [", sh2Param(), "] [", sh2Param(), "] [", sh2Param(), "]"});
    try stdout.flush();
    _ = &emp;
    _ = &s;
    _ = &un;
}
// 48 construct(s) lowered to TODO markers