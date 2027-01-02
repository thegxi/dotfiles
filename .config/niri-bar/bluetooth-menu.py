#!/usr/bin/env python3
"""Fuzzel menu for connecting and disconnecting paired Bluetooth devices."""
import os
import re
import subprocess
import sys


def bluetooth(*args):
    result = subprocess.run(
        ["bluetoothctl", *args],
        capture_output=True, text=True, timeout=25,
        env=dict(os.environ, LC_ALL="C"),
    )
    output = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", result.stdout + result.stderr).strip()
    if result.returncode or re.search(
        r"Failed|not available|No default controller|NotReady|not connected", output, re.I
    ):
        raise RuntimeError(output or "蓝牙操作失败")
    return output


def properties(output):
    return dict(re.findall(r"^\s*([A-Za-z]+): (.*)$", output, re.M))


def choose(entries, message):
    result = subprocess.run(
        ["fuzzel", "--dmenu", "--index", "--only-match", "--no-sort",
         "--prompt", "蓝牙 › ", "--width", "55", "--lines", "10",
         "--background-color", "1e1e2eff", "--text-color", "cdd6f4ff",
         "--selection-color", "45475aff", "--selection-text-color", "89b4faff",
         "--border-color", "89b4faff", "--mesg", message],
        input="\n".join(entries) + "\n", capture_output=True, text=True,
    )
    if result.returncode or not result.stdout.strip().isdigit():
        return None
    index = int(result.stdout.strip())
    return index if 0 <= index < len(entries) else None


def main():
    toggle = "--toggle" in sys.argv[1:]
    message = "选择设备即可连接或断开；Esc 关闭菜单"
    while True:
        try:
            powered = properties(bluetooth("show")).get("Powered") == "yes"
            if toggle:
                bluetooth("power", "off" if powered else "on")
                return
            devices = []
            if powered:
                for address, name in re.findall(
                    r"^Device ([0-9A-Fa-f:]{17}) (.+)$", bluetooth("devices"), re.M
                ):
                    try:
                        info = properties(bluetooth("info", address))
                    except RuntimeError:
                        continue
                    if info.get("Paired") == "yes" or info.get("Bonded") == "yes":
                        devices.append((address, name, info.get("Connected") == "yes"))
            devices.sort(key=lambda item: (not item[2], item[1].casefold()))
            entries = [
                f"{'断开' if connected else '连接'}  {name}  [{address}]"
                for address, name, connected in devices
            ]
            entries += ["关闭蓝牙" if powered else "开启蓝牙", "刷新设备列表"]
            hint = message
            if powered and not devices:
                hint += "\n暂无已配对设备，请先完成配对后刷新。"
            choice = choose(entries, hint)
            if choice is None:
                return
            if choice < len(devices):
                address, name, connected = devices[choice]
                bluetooth("disconnect" if connected else "connect", address)
                message = f"{name}：{'已断开' if connected else '已连接'}"
            elif choice == len(devices):
                bluetooth("power", "off" if powered else "on")
                message = "蓝牙已关闭" if powered else "蓝牙已开启"
            else:
                message = "设备列表已刷新"
        except (RuntimeError, subprocess.TimeoutExpired) as error:
            if choose(["重试", "关闭菜单"], f"操作失败：{error}") != 0:
                return


if __name__ == "__main__":
    main()
