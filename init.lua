local component = require("component")
local term = require("term")
local unicode = require("unicode")
local computer = require("computer")
local gpu = nil
if not component.isAvailable("gpu") then
    return -- No gpu exists.
else
    gpu = component.gpu
    fs = component.filesystem
    gpu.setBackground(0x0f0050)
    gpu.fill(1,1,160,50," ")
    local repeats = 1
    local totalMem = (computer.totalMemory()/1024)
        frames = fs.list("/home/frames")
        table.sort(frames, function(a,b) return tonumber(a) < tonumber(b) end)

    avgMem = 0
    avgCnt = 1
    while true do
        gpu.set(1,1,string.format("Repetitions: %d",repeats))

        for _,frameName in ipairs(frames) do --haha fe:lines() 
            gpu.set(1,2,string.format("Frame: %03d", tonumber(frameName)))
            gpu.set(1,3,string.format("Mem: %04.02fKB/%04.02fKB",totalMem-(computer.freeMemory()/1024),totalMem))
            avgMem = avgMem+(totalMem-(computer.freeMemory()/1024))

            gpu.set(1,4,string.format("Avg Mem: %04.02fKB",avgMem/avgCnt))
            avgCnt = avgCnt+1
            
            local temp = io.open("/home/frames/"..frameName)
            local lnLength = string.len(temp:read("l"))
            temp:close()

            local initialX = (gpu.getResolution()-lnLength)/2

            file = io.lines("/home/frames/"..frameName)
            local lnCount = 0 
            
            for ln in file do
                lnCount = lnCount+1
                gpu.set(initialX-2,lnCount+3,ln)
            end
            os.sleep(0.05)
        end
        repeats = repeats+1
    end
    term.setCursor(1,50)
end