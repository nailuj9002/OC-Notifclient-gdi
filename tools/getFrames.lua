count = 0
repeat
    count = count + 1
    os.execute(string.format("wget -f 'http://imafluffycat.ddns.net/prepFrames/%03d.txt' './frames/%03d'",count,count))
until count == 70