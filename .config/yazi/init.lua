-- Custom linemode, enabled with `[mgr] linemode = "size_and_permissions"`.
function Linemode:size_and_permissions()
	local size = self:size()
	local perm = self._file.cha:perm() or ""

	if size == nil or size == "" then
		return perm
	end
	return string.format("%s %s", size, perm)
end
