// Pure Cluster SSCSM Events
// Translated from Luanti src/script/sscsm/sscsm_events.h

const SSCSM_EVENT_NONE: int = 0
const SSCSM_EVENT_INIT: int = 1
const SSCSM_EVENT_STEP: int = 2
const SSCSM_EVENT_CHAT: int = 3
const SSCSM_EVENT_TEARDOWN: int = 4

struct SSCSMEvent:
    event_type: int = 0
    dtime: float = 0.0
    message: string = ""
    sender: string = ""

fn sscsm_event_new(ev_type: int) -> SSCSMEvent:
    let mut ev: SSCSMEvent = SSCSMEvent()
    ev.event_type = ev_type
    return ev

fn sscsm_event_step(dtime: float) -> SSCSMEvent:
    let mut ev: SSCSMEvent = SSCSMEvent()
    ev.event_type = SSCSM_EVENT_STEP
    ev.dtime = dtime
    return ev

fn sscsm_event_chat(sender: string, msg: string) -> SSCSMEvent:
    let mut ev: SSCSMEvent = SSCSMEvent()
    ev.event_type = SSCSM_EVENT_CHAT
    ev.sender = sender
    ev.message = msg
    return ev

fn sscsm_event_teardown() -> SSCSMEvent:
    let mut ev: SSCSMEvent = SSCSMEvent()
    ev.event_type = SSCSM_EVENT_TEARDOWN
    return ev
