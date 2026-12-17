local component = require("component")
local term = require("term")
local unicode = require("unicode")
local gpu = nil
if not component.isAvailable("gpu") then
    return
else
    gpu = component.gpu
    fs = component.filesystem
    gpu.setBackground(0x781e96)
    gpu.fill(1,1,160,50,"")
    local repeats = 0
    repeat
        local frames = fs.list("home/frames")
        gpu.set(1,2,string.format("Repetitions: %d",repeats))
        for frame in frames do --haha fe:lines() 
            gpu.set(1,1,string.format("Frame: %03d", tonumber(fileN)))
            
            local temp = io.open("./frames/"..fileN)
            local lnLength = len(temp:read("l"))
            temp:close()

            local initialX = (gpu.getResolution()-lnLength())/2

            file = io.lines("./"..fileN)
            local lnCount = 0 
            
            for ln in file do
                lnCount = lnCount+1
                gpu.set(initialX-2,lnCount+3,ln)
            end
            os.sleep(0.05)
        end
        repeated = repeated+1
    until repeated == 3
    term.setCursor(1,50)
end
