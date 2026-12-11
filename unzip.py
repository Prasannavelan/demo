import os
import zipfile
import glob

folder = os.path.expanduser("~/Downloads")

files = glob.glob(folder + "/*.zip")
latest_file = max(files, key=os.path.getmtime)

output_folder = os.path.join(folder, "output")
os.makedirs(output_folder, exist_ok=True)

with zipfile.ZipFile(latest_file, 'r') as zip_ref:
    zip_ref.extractall(output_folder)

for root, dirs, files in os.walk(output_folder):
    for file in files:
        file_path = os.path.join(root, file)
        os.startfile(file_path) 








# import os
# import zipfile
# import glob

# folder = os.path.expanduser("~/Downloads")

# files = glob.glob(folder + "/*.zip")

# latest_file = max(files, key=os.path.getmtime)

# with zipfile.ZipFile(latest_file, 'r') as zip_ref:
#     zip_ref.extractall(folder)

# print("File unzipped successfully!")
