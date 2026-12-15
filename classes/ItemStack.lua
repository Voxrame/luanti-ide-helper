--- @meta


--- @class ItemStack
--- @overload fun(x:ItemStack|ItemStackString|ItemStackTable|nil):ItemStack
ItemStack = {}

--- @class ItemStackTable: table
--- @field name      string
--- @field count?    number
--- @field wear?     number
--- @field metadata? string

--- @alias ItemStackString string

--- Put some item or stack onto this stack.
--- Returns new instance of leftover `ItemStack`, which may be empty if all items were added.
--- @param item ItemStack|ItemStackString|ItemStackTable
--- @return ItemStack
function ItemStack:add_item(item) end

--- Increases wear by amount if the item is a tool, otherwise does nothing.
--- Wear is only added if the item is a tool. Adding wear might destroy the item.
--- @param amount number Valid amount range is [0,65536]
--- @return boolean Returns true if the item is (or was) a tool.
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
--- @return boolean it seams that it always return `true`
function ItemStack:clear() end

--- Returns number of items on the stack
--- @return integer
function ItemStack:get_count() end

--- Returns true/false (success), clears item on failure
--- @param count number count > 0 && count <= 65535  -- or clears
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
--- @return number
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

--- Returns true/false (success), clears item on failure
--- @param item_name string
--- @return boolean
function ItemStack:set_name(item_name) end

--- Returns the maximum size of the stack (depends on the item)
--- @return number
function ItemStack:get_stack_max() end

--- Returns the digging properties of the item, or those of the hand if none are defined for this item type
--- @return ToolCapabilities
function ItemStack:get_tool_capabilities() end

--- Returns tool wear (0-65535), 0 for non-tools
--- @return number
function ItemStack:get_wear() end

--- Returns true/false (success), clears item on failure
--- @param wear number wear <= 65535, otherwise clears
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
--- @param count? number @[optional] count of items to peek. Default: `1`
--- @return ItemStack @copied ItemStack
function ItemStack:peek_item(count) end

--- Replace the contents of this stack (item can also be an itemstring or table)
--- @param item ItemStack|ItemStackString|ItemStackTable
--- @return boolean seams always `true`
function ItemStack:replace(item) end

--- Take (and remove) up to n items from this stack; returns taken ItemStack; if n is omitted, n=1 is used
--- @param count? number
--- @return ItemStack
function ItemStack:take_item(count) end

--- Returns the stack in itemstring form
--- @return string
function ItemStack:to_string() end

--- Returns the stack in Lua table form or `nil` if empty.
--- @return ItemStackTable|nil
function ItemStack:to_table() end
