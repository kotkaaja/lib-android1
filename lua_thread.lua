local lua_thread = {}

function lua_thread.create(func)
    assert(type(func) == "function", "Thread function must be a function")
    local thread = coroutine.create(func)
    local status, err = coroutine.resume(thread)
    if not status then
        error(err)
    end
    return thread
end

function lua_thread.isThreadActive(thread)
    return coroutine.status(thread) ~= "dead"
end

function lua_thread.getCurrentThread()
    return coroutine.running()
end

-- Helper function for waiting
function lua_thread.wait(ms)
    local start = os.clock()
    while os.clock() - start < ms/1000 do
        coroutine.yield()
    end
end

return lua_thread 