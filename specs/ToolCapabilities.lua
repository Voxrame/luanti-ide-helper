--- @meta


--- @class ToolGroupCapabilitiesInput
local ToolGroupCapabilitiesInput = {
	--- Table of times it takes to dig nodes of the group for each level.
	---  - The index is the level, the value is the time in seconds.
	---  - Level 1 is the lowest level.
	---  - Default: `{}`.
	--- @type table<integer, number>?
	times = {},

	--- Number of blocks of this group the tool can dig before breaking.
	---  - When this number is exhausted, the tool breaks.
	---  - `0` means infinite uses.
	---  - Default: `20`.
	--- @type integer?
	uses = 20,

	--- Highest `level` group rating in this category that the tool can mine.
	---  - Default: `1`.
	---
	--- For example, if `maxlevel = 2`, nodes of `level = 3` in
	---   this group cannot be dug with this tool.
	---
	--- @type integer?
	maxlevel = 1,
}


--- @class ToolGroupCapabilities: ToolGroupCapabilitiesInput
--- @field times    table<integer, number>
--- @field uses     integer
--- @field maxlevel integer


--- @class ToolCapabilitiesInput
local ToolCapabilitiesInput = {
	--- Cooldown in seconds between full-strength attacks.
	---  - Default: `1.4`.
	--- For example, `0.5` allows two full-power uses per second.
	--- @type number?
	full_punch_interval = 1.4,

	--- Maximum `level` group of nodes whose items can be dropped using this tool.
	--- - Default: `1`.
	--- For example, if `max_drop_level = 1`, nodes with `level = 2` or `3`
	--- will not be dropped when the node is dug with this tool.
	--- @type integer?
	max_drop_level = 1,

	--- Capabilities of the tool against each group of nodes.
	--- Digging rules per node group name (e.g. `"crumbly"`, `"cracky"`, `"snappy"`).
	--- - Default: `{}`.
	--- For example:
	--- ```lua
	--- 	choppy = {times = {2.50, 1.40, 1.00}, uses = 20, maxlevel = 2},
	--- ```
	--- Details of each field see in `ToolGroupCapabilitiesInput`.
	--- @see ToolGroupCapabilitiesInput
	--- @see ToolGroupCapabilitiesInput.times
	--- @see ToolGroupCapabilitiesInput.uses
	--- @see ToolGroupCapabilitiesInput.maxlevel
	---
	--- @type table<string, ToolGroupCapabilitiesInput>?
	groupcaps = {},

	--- Damage dealt to players and entities when using the tool to punch
	--- them. The damage is specified in the same way as for entities,
	--- i.e. a table with damage groups as keys and damage values as values.
	---  - Damage values must be between -32768 and 32767 (2^15).
	---  - Negative values heal the entity instead of damaging it.
	---  - If a damage group is not specified, the tool does no damage to that
	--- group.
	---  - Default: `{}`.
	---
	--- For example, to deal:
	---  - `7` damage to the "fleshy" group: `damage_groups = {fleshy = 7}`,
	---  - for `3` damage to "fleshy" and `1` damage to "crumbly": `damage_groups = {fleshy = 3, crumbly = 1}`
	---
	--- If the tool should do no damage, use an empty table: `damage_groups = {}`
	---
	--- @type table<string, integer>?
	damage_groups = {},

	--- Amount of uses this tool has for attacking players and entities
	--- by punching them (0 = infinite uses).
	---
	--- Default: `uses * 3^(maxlevel - 1)` from the first groupcap, or `0` if none exist.
	---
	--- For compatibility, this is automatically set from the first
	--- suitable `groupcap` using the formula `uses * 3^(maxlevel - 1)`.
	--- It is recommended to set this explicitly instead of relying on the
	--- fallback behavior.
	---
	--- @type integer?
	punch_attack_uses = 0,
}

--- @class ToolCapabilities: ToolCapabilitiesInput
--- @field full_punch_interval number
--- @field max_drop_level      integer
--- @field groupcaps           table<string, ToolGroupCapabilities>
--- @field damage_groups       table<string, integer>
--- @field punch_attack_uses   integer
