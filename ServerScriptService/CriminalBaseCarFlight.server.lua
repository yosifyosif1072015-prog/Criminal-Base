local Workspace = workspace

-- Change these values or set matching attributes on the parts/models.
local CAR_NAME = "BaseCar"
local WALL_NAME = "BreakableWall"
local TRIGGER_NAME = "CarFlightTrigger"
local FLIGHT_TIME = 2.5
local BOOST_SPEED = 180
local COLLISION_RESTORE_DELAY = 3
local COOLDOWN = 8

local function findInstance(name)
	local instance = Workspace:FindFirstChild(name, true)
	if instance then
		return instance
	end

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant:GetAttribute("Name") == name then
			return descendant
		end
	end
end

local car = findInstance(CAR_NAME)
local wall = findInstance(WALL_NAME)
local trigger = findInstance(TRIGGER_NAME)

if not car then
	warn(("CriminalBaseCarFlight: could not find '%s' in Workspace"):format(CAR_NAME))
	return
end

if not wall then
	warn(("CriminalBaseCarFlight: could not find '%s' in Workspace"):format(WALL_NAME))
	return
end

if not trigger then
	warn(("CriminalBaseCarFlight: could not find '%s' in Workspace"):format(TRIGGER_NAME))
	return
end

local carModel = car:IsA("Model") and car or car:FindFirstAncestorOfClass("Model")
if not carModel then
	warn("CriminalBaseCarFlight: the car must be a Model or belong to a Model")
	return
end

local root = carModel.PrimaryPart
if not root then
	root = carModel:FindFirstChild("HumanoidRootPart")
end
if not root then
	root = carModel:FindFirstChildWhichIsA("BasePart")
end
if not root or not root:IsA("BasePart") then
	warn("CriminalBaseCarFlight: the car has no BasePart to move")
	return
end

local wallParts = {}
if wall:IsA("Model") then
	for _, descendant in ipairs(wall:GetDescendants()) do
		if descendant:IsA("BasePart") then
			table.insert(wallParts, descendant)
		end
	end
elseif wall:IsA("BasePart") then
	table.insert(wallParts, wall)
end

if #wallParts == 0 then
	warn("CriminalBaseCarFlight: the wall has no BaseParts")
	return
end

if not trigger:IsA("BasePart") then
	warn("CriminalBaseCarFlight: the trigger must be a BasePart")
	return
end
trigger.CanCollide = false
trigger.CanTouch = true
trigger.Transparency = 1

local active = false

local function setWallCollision(enabled)
	for _, part in ipairs(wallParts) do
		part.CanCollide = enabled
	end
end

trigger.Touched:Connect(function(hit)
	if active then
		return
	end
	if hit ~= root and hit:IsDescendantOf(carModel) == false then
		return
	end

	active = true

	local forward = root.CFrame.LookVector
	local speed = BOOST_SPEED

	setWallCollision(false)

	root:SetNetworkOwner(nil)
	root.AssemblyLinearVelocity = forward * speed + Vector3.new(0, 40, 0)
	root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

	task.delay(FLIGHT_TIME, function()
		root.AssemblyLinearVelocity = forward * (speed * 0.55)
	end)

	task.delay(COLLISION_RESTORE_DELAY, function()
		setWallCollision(true)
		active = false
	end)

	task.delay(COOLDOWN, function()
		if root and root.Parent then
			root:SetNetworkOwner(nil)
		end
	end)
end)
