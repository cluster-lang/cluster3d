// Pure Cluster Lua API HTTP Fetch Bindings
// Translated from Luanti src/script/lua_api/l_http.h and l_http.cpp

struct LuaHttpRequest:
    req_id: int = 0
    url: string = ""
    method: string = "GET"
    timeout: float = 10.0

struct LuaHttpResponse:
    req_id: int = 0
    status_code: int = 200
    completed: bool = true
    body: string = ""

struct LuaHttpApi:
    next_req_id: int = 1
    requests: vector[LuaHttpRequest]
    responses: vector[LuaHttpResponse]

fn lua_http_api_new() -> LuaHttpApi:
    let api: LuaHttpApi = LuaHttpApi()
    return api

fn lua_http_fetch_async(&api: LuaHttpApi, url: string, timeout: float) -> int:
    let id: int = api.next_req_id
    api.next_req_id = api.next_req_id + 1
    let mut req: LuaHttpRequest = LuaHttpRequest()
    req.req_id = id
    req.url = url
    req.timeout = timeout
    api.requests.push(req)

    let mut resp: LuaHttpResponse = LuaHttpResponse()
    resp.req_id = id
    resp.status_code = 200
    resp.completed = true
    resp.body = "OK"
    api.responses.push(resp)
    return id

fn lua_http_has_response(&api: LuaHttpApi, req_id: int) -> bool:
    let n: int = len(api.responses)
    let mut i: int = 0
    while i < n:
        if api.responses[i].req_id == req_id:
            return true
        i = i + 1
    return false
