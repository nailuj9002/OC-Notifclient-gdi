local component = require("component")

local host = ...
local count = 0

component.filesystem.makeDirectory("/home/frames")
repeat
    count = count + 1
    os.execute(string.format("wget -f '%s/%03d.txt' './frames/%03d'",host, count,count))
until count == 70