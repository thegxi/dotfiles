"""按 Kitty 顶层窗口焦点切换背景透明度。"""

from kitty.fast_data_types import current_focused_os_window_id

# 1.0 为完全不透明，当前失焦为 15% 不透明；按喜好调整失焦值。
FOCUSED_OPACITY = "1.0"
UNFOCUSED_OPACITY = "0.15"


def update_opacity(boss, window, data):
    # 检查顶层窗口焦点，避免切换标签页或分屏时误触发透明。
    focused = current_focused_os_window_id() == window.os_window_id
    opacity = FOCUSED_OPACITY if focused else UNFOCUSED_OPACITY
    boss.call_remote_control(
        window,
        ("set-background-opacity", f"--match=id:{window.id}", opacity),
    )


# 初次创建窗口、调整尺寸以及焦点切换时同步背景透明度。
on_resize = update_opacity
on_focus_change = update_opacity
