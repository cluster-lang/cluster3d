// Pure Cluster Engine Logger Subsystem
// Translated from Luanti src/log.h and log.cpp

const LL_NONE: int = 0
const LL_ERROR: int = 1
const LL_WARNING: int = 2
const LL_ACTION: int = 3
const LL_INFO: int = 4
const LL_VERBOSE: int = 5

struct Logger:
    min_level: int = 4 // LL_INFO
    logged_messages: vector[string]
    logged_levels: vector[int]

fn logger_new(level: int) -> Logger:
    let mut lgr: Logger = Logger()
    lgr.min_level = level
    return lgr

fn logger_log(&lgr: Logger, level: int, msg: string) -> void:
    if level <= lgr.min_level:
        lgr.logged_messages.push(msg)
        lgr.logged_levels.push(level)

fn logger_error(&lgr: Logger, msg: string) -> void:
    logger_log(lgr, LL_ERROR, "ERROR: " + msg)

fn logger_warning(&lgr: Logger, msg: string) -> void:
    logger_log(lgr, LL_WARNING, "WARNING: " + msg)

fn logger_action(&lgr: Logger, msg: string) -> void:
    logger_log(lgr, LL_ACTION, "ACTION: " + msg)

fn logger_info(&lgr: Logger, msg: string) -> void:
    logger_log(lgr, LL_INFO, "INFO: " + msg)

fn logger_get_count(&lgr: Logger) -> int:
    return len(lgr.logged_messages)
