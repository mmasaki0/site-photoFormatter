import os

#find all jpg files
path = "./assets/photography"
fileList = []
for i in reversed(os.listdir(path)):
    if os.path.isfile(path + "/" + i) and i.endswith(".jpg"):
        fileList.append("." + path + "/" + i)

# convert list to string using proper quotes
fileListStr = ""
for j in fileList:
    if fileList[-1] != j:
        fileListStr += "\"" + j + "\",\n"
    else:
        fileListStr += "\"" + j + "\""

# write to json file
file = open("./assets/photoGalleryList.json", "w")
file.write("[\n" + fileListStr + "\n]")
file.close()