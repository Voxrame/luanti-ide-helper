--- @meta


--- @class WearBarParamsInput
--- @field blend?      "constant"|"linear"      # How colors are interpolated between stops (`"constant"` for step changes, `"linear"` for smooth gradient). Defaults to `"constant"`.
--- @field color_stops table<number, ColorSpec> # Map of remaining durability ratio (`0.0` = broken, `1.0` = new) to color.

--- @class WearBarParams: WearBarParamsInput
--- @field blend       "constant"|"linear"      # How colors are interpolated between stops (`"constant"` for step changes, `"linear"` for smooth gradient).
