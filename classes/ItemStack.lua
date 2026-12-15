--- @meta


--- @class ItemStack
--- @overload fun(x:ItemStack|ItemStackString|ItemStackTable|nil):ItemStack
ItemStack = {}

--- @class ItemStackTable: table
--- @field name      string
--- @field count?    integer
--- @field wear?     integer
--- @field metadata? string

--- @class ItemStackTableFull: ItemStackTable
--- @field count    integer
--- @field wear     integer
--- @field metadata string

--- @alias ItemStackString string

--- Put some item or stack onto this stack.
--- Returns new instance of leftover `ItemStack`, which may be empty if all items were added.
--- @param item ItemStack|ItemStackString|ItemStackTable
--- @return ItemStack
function ItemStack:add_item(item) end

--- Increases wear by `amount` if the item is a tool, otherwise does nothing.
--- Wear is only added if the item is a tool. Adding wear might destroy the item.
---  - Negative `amount` decreases wear (repairs the tool, clamped at `0`).
---  - If resulting wear exceeds `65535`, the tool breaks (making the stack empty).
---
--- @param amount integer # Wear delta to add (recommended range: `0..65536`, negative values repair).
---
--- @return boolean # Returns `true` if the item is (or was) a tool.
function ItemStack:add_wear(amount) end

--- Increases wear so that the tool breaks after `max_uses` uses (`65536 / max_uses`).
---
--- - Does nothing if the item is not a tool or `max_uses <= 0`.
--- - Adding wear might destroy the item (making the stack empty).
---
--- @param max_uses integer # Maximum number of uses.
--- @return boolean # Returns `true` if the item is (or was) a tool.
function ItemStack:add_wear_by_uses(max_uses) end

--- Removes all items from the stack, making it empty
--- @return true # always return `true`
function ItemStack:clear() end

--- Returns number of items on the stack
--- @return integer
function ItemStack:get_count() end

--- Sets the number of items on the stack.
---  - If `0 < count <= 65535` and the stack is not empty, sets the count and returns `true`.
---  - Otherwise clears the stack and returns `false`.
---
--- @overload fun(count: 0): false
---
--- @param count integer # Valid range: `1..65535` (values outside clear the stack).
---
--- @return boolean
function ItemStack:set_count(count) end

--- @return ItemDefinition returns the item definition table
function ItemStack:get_definition() end

--- Returns the description of the item (either from itemstack metadata `"description"`,
--- or from `ItemDefinition.description`, or the item name if neither is set).
---
--- The engine uses this when showing item descriptions in tooltips.
--- Fields for finding the description, in order:
---  - `description` in item metadata (See Item Metadata.)
---  - `description` in item definition
---  - item name
---
--- Returns
---  - `""` if the stack is empty.
---  - `"Unknown Item"` (translated) if the item is not registered.
--- @return string
function ItemStack:get_description() end

--- Returns the short description of the item (either from itemstack metadata `"short_description"`,
--- or from `ItemDefinition.short_description`, or the first line of `get_description()`).
---
--- Unlike the description, this does not include new lines.
---
--- Fields for finding the short description, in order:
---  - `short_description` in item metadata (See Item Metadata.)
---  - `short_description` in item definition
---  - first line of the description (From item meta or def, see `get_description().)
---  - item name
---
--- @see ItemStack.get_description
---
--- Returns
---  - `""` if the stack is empty.
---  - `"Unknown Item"` (translated) if the item is not registered.
--- @return string
function ItemStack:get_short_description() end

--- Returns get_stack_max() - get_count()
--- @return integer
function ItemStack:get_free_space() end

--- @return ItemStackMetaRef
function ItemStack:get_meta() end

--- Returns a string, for compatibility reasons this is equal to get_meta():get_string("")
--- @deprecated
function ItemStack:get_metadata() end

--- Sets the legacy metadata string (for compatibility reasons, equal to `get_meta():set_string("", metadata)`).
--- @deprecated Use `ItemStack:get_meta():set_string(...)` instead.
--- @param metadata string
--- @return boolean # Always returns `true`.
function ItemStack:set_metadata(metadata) end

--- Returns item name (e.g. "default:stone") or `""` if stack is empty.
--- @return string
function ItemStack:get_name() end

--- Sets the item name of the stack.
---  - If `item_name` is `""`, clears the stack and returns `false`.
---  - Otherwise sets the name (if the stack was empty, sets `count` to `1`) and returns `true`.
---
--- @overload fun(item_name: ""): false
---
--- @param item_name string
--- @return boolean
function ItemStack:set_name(item_name) end

--- Returns the maximum size of the stack (depends on the item)
--- @return integer
function ItemStack:get_stack_max() end

--- Returns the digging properties of the item, or those of the hand if none are defined for this item type
--- @return ToolCapabilities
function ItemStack:get_tool_capabilities() end

--- Returns tool wear (0-65535), 0 for non-tools
--- @return integer
function ItemStack:get_wear() end

--- Sets the wear value of the stack (`0` = no wear, `65535` = max wear).
--- - If `0 <= wear <= 65535` and the stack is not empty, sets the wear and returns `true`.
--- - If `wear > 65535`, clears the stack and returns `false`.
--- - Works on any item (not only tools).
--- - Note: passing negative values is undocumented (as for 0.4.x-5.18 currently wraps around as `uint16_t`, e.g. `-10` becomes `65526`).
---
--- @param wear integer # Valid range: `0..65535`.
--- @return boolean
function ItemStack:set_wear(wear) end

--- Returns the wear bar parameters of the item
---   (from stack metadata `wear_color`, falling back to `ItemDefinition.wear_color`),
---   or `nil` if none are defined.
---
--- @see WearBarParams
--- @see ItemDefinition.wear_color
---
--- @return WearBarParams?
function ItemStack:get_wear_bar_params() end

--- Returns true if this stack is identical to `other`.
--- Note: returns `false` if `other` is not an `ItemStack` (e.g. itemstring, or table, or nil).
--- @param other ItemStack?
--- @return boolean
function ItemStack:equals(other) end

--- Return true if stack is empty
--- @return boolean
function ItemStack:is_empty() end

--- Returns true if the item name refers to a defined item type
--- @return boolean
function ItemStack:is_known() end

--- Returns true if item or stack can be fully added to this one
--- @param item ItemStack|ItemStackString|ItemStackTable
--- @return boolean
function ItemStack:item_fits(item) end

--- Copy (don't remove) up to n items from this stack.
--- @param count? integer @[optional] count of items to peek. Default: `1`
--- @return ItemStack @copied ItemStack
function ItemStack:peek_item(count) end

--- Replace the contents of this stack (`item` can also be an itemstring or table).
--- @param item ItemStack|ItemStackString|ItemStackTable
--- @return true # returns always `true`
function ItemStack:replace(item) end

--- Take (and remove) up to n items from this stack; returns taken ItemStack; if n is omitted, n=1 is used
--- @param count? integer
--- @return ItemStack
function ItemStack:take_item(count) end

--- Returns the stack in itemstring form
--- @return string
function ItemStack:to_string() end

--- Returns the stack in Lua table form, or `nil` if empty.
--- @return ItemStackTableFull?
function ItemStack:to_table() end
