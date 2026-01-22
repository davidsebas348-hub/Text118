-- ==============================
-- TOGGLE OCULTAR / RESTAURAR Door
-- ==============================
if not game:IsLoaded() then game.Loaded:Wait() end

local Workspace = game:GetService("Workspace")

-- Toggle global
if _G.DOOR_HIDE_TOGGLE == nil then
	_G.DOOR_HIDE_TOGGLE = true
else
	_G.DOOR_HIDE_TOGGLE = not _G.DOOR_HIDE_TOGGLE
end

print("DOOR TOGGLE:", _G.DOOR_HIDE_TOGGLE and "OCULTAR 👻" or "RESTAURAR ♻️")

-- Storage global para restaurar
if _G.DOOR_BACKUP == nil then
	_G.DOOR_BACKUP = {}
end
local backup = _G.DOOR_BACKUP

-- ==============================
-- Funciones
-- ==============================
local function hideDoor(door)
	if backup[door] then return end

	backup[door] = {
		Transparency = door.Transparency,
		CanCollide = door.CanCollide,
		CanTouch = door.CanTouch,
		CanQuery = door.CanQuery
	}

	door.Transparency = 1
	door.CanCollide = false
	door.CanTouch = false
	door.CanQuery = false
end

local function restoreDoor(door)
	local data = backup[door]
	if not data then return end

	door.Transparency = data.Transparency
	door.CanCollide = data.CanCollide
	door.CanTouch = data.CanTouch
	door.CanQuery = data.CanQuery

	backup[door] = nil
end

-- ==============================
-- Procesar Doors existentes
-- ==============================
for _, obj in ipairs(Workspace:GetDescendants()) do
	if obj:IsA("BasePart") and obj.Name == "Door" then
		if _G.DOOR_HIDE_TOGGLE then
			hideDoor(obj)
		else
			restoreDoor(obj)
		end
	end
end

-- ==============================
-- Procesar Doors que aparezcan después
-- ==============================
Workspace.DescendantAdded:Connect(function(obj)
	if obj:IsA("BasePart") and obj.Name == "Door" then
		task.wait()
		if not obj.Parent then return end

		if _G.DOOR_HIDE_TOGGLE then
			hideDoor(obj)
		end
	end
end)
