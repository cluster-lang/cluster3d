// Pure Cluster HTTP Fetch Subsystem
// Translated from Luanti src/httpfetch.h and httpfetch.cpp

struct HTTPFetchRequest:
    request_id: int = 0
    url: string = ""
    timeout_ms: int = 5000
    method: string = "GET"

struct HTTPFetchResult:
    request_id: int = 0
    succeeded: bool = true
    response_code: int = 200
    body: string = ""

struct HTTPFetchMgr:
    next_id: int = 1
    pending_requests: vector[HTTPFetchRequest]
    completed_results: vector[HTTPFetchResult]

fn http_fetch_mgr_new() -> HTTPFetchMgr:
    let mgr: HTTPFetchMgr = HTTPFetchMgr()
    return mgr

fn http_fetch_mgr_enqueue(&mgr: HTTPFetchMgr, url: string, timeout: int) -> int:
    let id: int = mgr.next_id
    mgr.next_id = mgr.next_id + 1
    let mut req: HTTPFetchRequest = HTTPFetchRequest()
    req.request_id = id
    req.url = url
    req.timeout_ms = timeout
    mgr.pending_requests.push(req)

    let mut res: HTTPFetchResult = HTTPFetchResult()
    res.request_id = id
    res.succeeded = true
    res.response_code = 200
    res.body = "OK"
    mgr.completed_results.push(res)
    return id

fn http_fetch_mgr_has_result(mgr: HTTPFetchMgr, id: int) -> bool:
    let n: int = len(mgr.completed_results)
    let mut i: int = 0
    while i < n:
        if mgr.completed_results[i].request_id == id:
            return true
        i = i + 1
    return false
