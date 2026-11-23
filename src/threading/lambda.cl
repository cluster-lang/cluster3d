// Luanti / Minetest Runnable Lambda & Work Item Abstraction in Pure Cluster Language (.cl)

import "threading/thread" as th

struct LambdaTask:
    name: string
    thread_info: th::Thread
    completed: bool
    result_val: int

fn lambda_task_new(name: string) -> LambdaTask:
    t := th::thread_new(name)
    return LambdaTask(
        name: name,
        thread_info: t,
        completed: false,
        result_val: 0
    )

fn lambda_task_start(task: mut LambdaTask):
    th::thread_start(task.thread_info)
    task.completed = false

fn lambda_task_complete(task: mut LambdaTask, result: int):
    th::thread_finish(task.thread_info)
    task.completed = true
    task.result_val = result

fn lambda_task_wait(task: mut LambdaTask):
    th::thread_wait(task.thread_info)

fn lambda_task_is_completed(task: LambdaTask) -> bool:
    return task.completed
