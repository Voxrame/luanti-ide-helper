--- @meta

--- A job that runs in an async environment. Returned by `core.handle_async()`.
--- @see core.handle_async
--- @class AsyncJob
local AsyncJob = {}

--- Try to cancel the job, that was queued by `core.handle_async()`.
--- * A job can only be cancelled if it has not started
--- @see core.handle_async
--- @return boolean @ whether the job was successfully cancelled
function AsyncJob:cancel() end
