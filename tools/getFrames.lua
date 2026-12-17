host = arg[1]
count = 0
repeat
    count = count + 1
    os.execute(string.format("wget -f '%s/%03d.txt' './frames/%03d'",host, count,count))
until count == 70