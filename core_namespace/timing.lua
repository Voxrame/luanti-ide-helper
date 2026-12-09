--- @meta

-- ---------
-- # Timing:
-- ---------


--- Returns job table to use as below.
--- * Call the function `func` after `time` seconds, may be fractional
--- * Optional: Variable number of arguments that are passed to `func`
--- * Jobs set for earlier times are executed earlier.
---   If multiple jobs expire at exactly the same time, then they are executed in registration order.
--- * Jobs are executed in the main thread, so they can safely call any engine API. (unlike `AsyncJob` which runs in a separate thread)
---
---@param time number @ in seconds. is a lower bound.
---  The job is executed in the first server-step that started at least `time` seconds
---  after the last time a server-step started, measured with globalstep dtime.
---  If time is 0, the job is executed in the next step.
---@param func fun(...): any @ function to call after `time` seconds
---@param ... any @ optional arguments to pass to `func`
---@return job @job (job:cancel() to stop)
function core.after(time, func, ...) end

--- A timing job, which is executed after a specified time. Returned by `core.after()`.
--- @see core.after
--- @class job
local job = {}

--- Cancels the job function from being called, that was registered by `core.after()`.
--- @see core.after
function job:cancel() end
