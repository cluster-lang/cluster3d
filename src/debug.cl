// Pure Cluster Engine Debug Subsystem
// Translated from Luanti src/debug.h and debug.cpp

struct DebugContext:
    assertion_failures: int = 0
    last_error: string = ""
    is_fatal: bool = false

fn debug_context_new() -> DebugContext:
    let ctx: DebugContext = DebugContext()
    return ctx

fn debug_assert_msg(&ctx: DebugContext, cond: bool, msg: string) -> bool:
    if not cond:
        ctx.assertion_failures = ctx.assertion_failures + 1
        ctx.last_error = msg
        return false
    return true

fn debug_fatal_error(&ctx: DebugContext, msg: string) -> void:
    ctx.is_fatal = true
    ctx.last_error = msg

fn debug_has_failed(&ctx: DebugContext) -> bool:
    return ctx.assertion_failures > 0 or ctx.is_fatal
