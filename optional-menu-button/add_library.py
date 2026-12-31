#!/usr/bin/env python3
"""add_library.py APP DYLIB: puts the library into the app and makes the app load it. The result has to be signed again."""
import pathlib
import plistlib
import shutil
import sys

import lief

app, dylib = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
info = plistlib.loads((app / "Info.plist").read_bytes())
if info.get("CFBundleIdentifier") != "com.starsdeluxe.ios.community":
    raise SystemExit("not the public Stars Deluxe app: %s" % info.get("CFBundleIdentifier"))
name = "@executable_path/Frameworks/" + dylib.name
binary = app / info["CFBundleExecutable"]
fat = lief.MachO.parse(str(binary))
for macho in fat:
    if any(lib.name == name for lib in macho.libraries):
        raise SystemExit("already in there")
    macho.add(lief.MachO.DylibCommand.weak_lib(name))       # weak: the app starts without it, too
    if macho.has_code_signature:
        macho.remove_signature()
fat.write(str(binary))
(app / "Frameworks").mkdir(exist_ok=True)
shutil.copy(dylib, app / "Frameworks" / dylib.name)
print("added", name)
