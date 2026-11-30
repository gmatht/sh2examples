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
var sh2_environ: ?*std.process.Environ.Map = null;

fn sh2Env(name: []const u8) []const u8 {
    const m = sh2_environ orelse return "";
    return m.get(name) orelse "";
}

fn sh2Run(argv: []const []const u8) []const u8 {
    const io = sh2_io orelse return "";
    const result = std.process.run(std.heap.page_allocator, io, .{
        .argv = argv,
        .stdout_limit = .limited(1 << 20),
    }) catch return "";
    return std.mem.trimEnd(u8, result.stdout, "\n");
}

fn sh2Exec() []const u8 {
    sh2TODO("exec");
    return "";
}

fn sh2GetVar() []const u8 {
    sh2TODO("getVar");
    return "";
}

fn sh2Param() []const u8 {
    sh2TODO("param");
    return "";
}

pub fn main(init: std.process.Init) !void {

    var e: []const u8 = "";
    var p: []const u8 = "";
    var q: []const u8 = "";
    var re: []const u8 = "";
    var re2: []const u8 = "";
    var ru: []const u8 = "";
    var ru2: []const u8 = "";
    var rv: []const u8 = "";
    var rv2: []const u8 = "";
    var v: []const u8 = "";

    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &stdout_buffer);
    const stdout = &stdout_file_writer.interface;
    sh2_io = init.io;
    sh2_environ = init.environ_map;

    v = "set"; // line 56
    e = ""; // line 57
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"v: plus=[", sh2Param(), "] alt=[", sh2Param(), "] minus=[", sh2Param(), "] def=[", sh2Param(), "] colplus=[", sh2Param(), "] colminus=[", sh2Param(), "]"});
    try stdout.flush();
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"e: plus=[", sh2Param(), "] alt=[", sh2Param(), "] minus=[", sh2Param(), "] def=[", sh2Param(), "] colplus=[", sh2Param(), "] colminus=[", sh2Param(), "]"});
    try stdout.flush();
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"u: plus=[", sh2Param(), "] alt=[", sh2Param(), "] minus=[", sh2Param(), "] def=[", sh2Param(), "] colplus=[", sh2Param(), "] colminus=[", sh2Param(), "]"});
    try stdout.flush();
    // TODO(unsupported): exec → sh2.exec // line 65
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 66
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 67
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 68
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 69
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 70
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 73
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "set") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 74
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 75
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "DEF") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 76
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "set") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 77
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "TD") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 78
    // TODO(unsupported): exec → sh2.exec
    _ = (std.mem.eql(u8, sh2GetVar(), "TD") and sh2Truthy(sh2Exec()));
    // TODO(unsupported): param → sh2.param // line 82
    // TODO(unsupported): param → sh2.param
    rv = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"v-eq=[", rv, "] v=[", v, "]"});
    try stdout.flush(); // line 82
    // TODO(unsupported): param → sh2.param // line 83
    // TODO(unsupported): param → sh2.param
    re = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"e-eq=[", re, "] e=[", e, "]"});
    try stdout.flush(); // line 83
    // TODO(unsupported): param → sh2.param // line 84
    // TODO(unsupported): param → sh2.param
    ru = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"u-eq=[", ru, "] u=[", sh2Env("u"), "]"});
    try stdout.flush(); // line 84
    // TODO(unsupported): param → sh2.param // line 85
    // TODO(unsupported): param → sh2.param
    rv2 = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"v-ceq=[", rv2, "] v=[", v, "]"});
    try stdout.flush(); // line 85
    // TODO(unsupported): param → sh2.param // line 86
    // TODO(unsupported): param → sh2.param
    re2 = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"e-ceq=[", re2, "] e=[", e, "]"});
    try stdout.flush(); // line 86
    // TODO(unsupported): param → sh2.param // line 87
    // TODO(unsupported): param → sh2.param
    ru2 = sh2Param();
    try stdout.print("{s}{s}{s}{s}{s}\n", .{"u-ceq=[", ru2, "] u=[", sh2Env("u"), "]"});
    try stdout.flush(); // line 87
    p = sh2Env("1"); // line 91
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"p(absent): plus=[", sh2Param(), "] alt=[", sh2Param(), "] minus=[", sh2Param(), "] def=[", sh2Param(), "]"});
    try stdout.flush();
    // TODO(unsupported): exec → sh2.exec // line 93
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    _ = sh2Run(&[_][]const u8{"set", "--", "ARG"}); // line 97
    q = sh2Env("1"); // line 98
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    // TODO(unsupported): param → sh2.param
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}{s}{s}\n", .{"q(present): plus=[", sh2Param(), "] alt=[", sh2Param(), "] minus=[", sh2Param(), "] def=[", sh2Param(), "]"});
    try stdout.flush();
    // TODO(unsupported): exec → sh2.exec // line 100
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    // TODO(unsupported): exec → sh2.exec // line 104
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    // TODO(unsupported): exec → sh2.exec
    _ = ((sh2Truthy(sh2Exec()) and sh2Truthy(sh2Exec())) or sh2Truthy(sh2Exec()));
    try stdout.print("{s}{s}{s}{s}{s}{s}{s}\n", .{"final v=[", v, "] e=[", e, "] u=[", sh2Env("u"), "]"});
    try stdout.flush(); // line 106
    _ = &p;
    _ = &q;
}
// 130 construct(s) lowered to TODO markers