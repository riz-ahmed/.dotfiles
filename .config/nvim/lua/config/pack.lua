local github_shorthand = "^[%w%._-]+/[%w%._-]+$"
local site_path = vim.fs.normalize(vim.fn.stdpath("data") .. "/site")

if not vim.tbl_contains(vim.opt.packpath:get(), site_path) then
  vim.opt.packpath:append(site_path)
end

local function normalize_spec(spec)
  if type(spec) == "string" and spec:match(github_shorthand) then
    return "https://github.com/" .. spec
  end

  return spec
end

local function normalize_specs(specs)
  if type(specs) ~= "table" then
    return normalize_spec(specs)
  end

  local normalized = vim.deepcopy(specs)

  if normalized[1] ~= nil then
    for i, spec in ipairs(normalized) do
      normalized[i] = normalize_spec(spec)
    end
  else
    normalized = normalize_spec(normalized)
  end

  return normalized
end

if vim.pack and not vim.g.pack_github_shorthand_compat then
  local pack_add = vim.pack.add

  vim.pack.add = function(specs, opts)
    return pack_add(normalize_specs(specs), opts)
  end

  vim.g.pack_github_shorthand_compat = true
end
