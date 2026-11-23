// Pure Cluster CLI Scripting Coordinator
// Translated from Luanti src/script/scripting_cli.h and scripting_cli.cpp

struct CliScripting:
    executed_commands_count: int = 0
    last_output: string = ""

fn cli_scripting_new() -> CliScripting:
    let cs: CliScripting = CliScripting()
    return cs

fn cli_scripting_exec(&cs: CliScripting, cmd: string) -> string:
    cs.executed_commands_count = cs.executed_commands_count + 1
    cs.last_output = "Executed: " + cmd
    return cs.last_output
