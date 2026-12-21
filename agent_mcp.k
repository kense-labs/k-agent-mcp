namespace agent_mcp;

import std;
import .internal.agent_mcp_core;

struct ToolPage {
    ok:          bool = false,
    rc:          i64  = 0,
    returned:    i64  = 0,
    next_cursor: i64  = -1,
    has_more:    bool = false,
}

inline fn mcp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported MCP protocol version"; }
    return "invalid cursor or page_size";
}

inline fn list_tools(proto_ver: i64, total_tools: i64, cursor: i64, page_size: i64) -> ToolPage {
    if proto_ver != 1 {
        return ToolPage { ok: false, rc: 1, .. };
    }
    if total_tools < 0 || cursor < 0 || cursor > total_tools || page_size < 1 {
        return ToolPage { ok: false, rc: 2, .. };
    }
    let end = agent_mcp_core::min_i(cursor + page_size, total_tools);
    let ret = end - cursor;
    let more = end < total_tools;
    return ToolPage { ok: true, rc: 0, returned: ret, next_cursor: if more { end } else { -1 }, has_more: more };
}
