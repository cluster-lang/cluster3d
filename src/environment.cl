// Pure Cluster Base Environment
// Translated from Luanti src/environment.h and environment.cpp

struct Environment:
    day_count: int = 1
    time_of_day: float = 0.5
    time_speed: float = 72.0
    day_night_ratio: int = 1000

fn environment_new() -> Environment:
    let c_env: Environment = Environment()
    return c_env

fn environment_step(&c_env: Environment, dtime: float) -> void:
    c_env.time_of_day = c_env.time_of_day + (dtime * c_env.time_speed / 86400.0)
    if c_env.time_of_day >= 1.0:
        c_env.time_of_day = c_env.time_of_day - 1.0
        c_env.day_count = c_env.day_count + 1

fn environment_get_time_of_day(c_env: Environment) -> float:
    return c_env.time_of_day

fn environment_set_time_of_day(&c_env: Environment, t: float) -> void:
    c_env.time_of_day = t

fn environment_get_day_count(c_env: Environment) -> int:
    return c_env.day_count
