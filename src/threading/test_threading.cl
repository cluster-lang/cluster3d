// Test Suite for minecraft-cluster/src/threading modules in Pure Cluster Language

import "threading/event" as ev
import "threading/semaphore" as sem
import "threading/mutex_auto_lock" as mtx
import "threading/ordered_mutex" as omtx
import "threading/thread" as th
import "threading/lambda" as lmb

fn main() -> int:
    print("Testing minecraft-cluster/src/threading modules...")

    // 1. Event
    e := ev::event_new()
    assert ev::event_is_notified(e) == false, "event should not be notified initially"
    ev::event_signal(e)
    assert ev::event_is_notified(e) == true, "event should be notified after signal"
    ev::event_wait(e)
    assert ev::event_is_notified(e) == false, "event should be reset after wait"
    ev::event_signal(e)
    ev::event_reset(e)
    assert ev::event_is_notified(e) == false, "event should be reset"

    // 2. Semaphore
    s := sem::semaphore_new(0)
    assert sem::semaphore_get_count(s) == 0, "semaphore initial count mismatch"
    assert sem::semaphore_try_wait(s) == false, "semaphore try_wait on 0 should fail"
    sem::semaphore_post(s, 3)
    assert sem::semaphore_get_count(s) == 3, "semaphore count after post mismatch"
    assert sem::semaphore_try_wait(s) == true, "semaphore try_wait should succeed"
    assert sem::semaphore_get_count(s) == 2, "semaphore count after try_wait mismatch"
    sem::semaphore_wait(s)
    assert sem::semaphore_get_count(s) == 1, "semaphore count after wait mismatch"

    // 3. Mutex & AutoLock
    m := mtx::mutex_new()
    assert mtx::mutex_try_lock(m) == true, "mutex try_lock failed"
    assert mtx::mutex_try_lock(m) == false, "mutex duplicate try_lock should fail"
    mtx::mutex_unlock(m)
    assert mtx::mutex_try_lock(m) == true, "mutex re-lock failed"
    mtx::mutex_unlock(m)

    guard := mtx::auto_lock_new(m)
    assert guard.is_acquired == true, "guard should be acquired"
    assert mtx::mutex_try_lock(m) == false, "mutex should be locked by guard"
    mtx::auto_lock_release(guard, m)
    assert guard.is_acquired == false, "guard should be released"
    assert mtx::mutex_try_lock(m) == true, "mutex should be free after guard release"
    mtx::mutex_unlock(m)

    // 4. OrderedMutex
    om := omtx::ordered_mutex_new()
    assert omtx::ordered_mutex_is_locked(om) == false, "ordered_mutex should be free initially"
    ticket1 := omtx::ordered_mutex_lock(om)
    assert ticket1 == 0, "ticket1 mismatch"
    assert omtx::ordered_mutex_is_locked(om) == true, "ordered_mutex should be locked"
    assert omtx::ordered_mutex_try_lock(om) == false, "ordered_mutex try_lock should fail when locked"
    omtx::ordered_mutex_unlock(om)
    assert omtx::ordered_mutex_is_locked(om) == false, "ordered_mutex should be free after unlock"
    ticket2 := omtx::ordered_mutex_lock(om)
    assert ticket2 == 1, "ticket2 mismatch"
    omtx::ordered_mutex_unlock(om)

    // 5. Thread
    thr := th::thread_new("ServerWorker")
    assert thr.name == "ServerWorker", "thread name mismatch"
    assert th::thread_is_running(thr) == false, "thread should not be running"
    th::thread_start(thr)
    assert th::thread_is_running(thr) == true, "thread should be running"
    assert th::thread_stop_requested(thr) == false, "stop requested should be false"
    th::thread_stop(thr)
    assert th::thread_stop_requested(thr) == true, "stop requested should be true"
    th::thread_finish(thr)
    assert th::thread_is_running(thr) == false, "thread should not be running after finish"
    assert th::thread_set_priority(thr, th::THREAD_PRIORITY_HIGHEST) == true, "set priority failed"
    assert thr.priority == th::THREAD_PRIORITY_HIGHEST, "priority mismatch"
    assert th::thread_get_number_of_processors() >= 1, "processors count mismatch"

    // 6. LambdaTask
    task := lmb::lambda_task_new("MeshGenTask")
    assert task.name == "MeshGenTask", "task name mismatch"
    assert lmb::lambda_task_is_completed(task) == false, "task should not be completed"
    lmb::lambda_task_start(task)
    assert th::thread_is_running(task.thread_info) == true, "task thread should be running"
    lmb::lambda_task_complete(task, 42)
    assert lmb::lambda_task_is_completed(task) == true, "task should be completed"
    assert task.result_val == 42, "task result mismatch"

    print("All 6 src/threading modules verified 100% green!")
    return 0
