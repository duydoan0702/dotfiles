tags : #linux
## **Definition**
- **Portals** (short for **XDG Desktop Portals**) are a standardized, secure communication layer. It allow applications to request access to Desktop features (file, screen capture, camera, notifications,... ) without directly touching the compositor or system.
- Think of portals as a "**permision gate**" between apps and your desktop.
## **Why need**
- App could directly read files, capture the screen,...
- Apps are sandboxed and can't freely access global resources.
## **Flow**
`App -> Portal -> Desktop / Compositor`
1. An app wants to open a file.
2. App sends q required via D-Bus to `xdg-desktop-portal`.
3. `xdg-desktop-portal` forwards it to a backend.
4. Backend talks to your compositor / desktop.
5. UI appears.
6. portal return the result to the app.

## **Portal Backend**
`xdg-desktop-portal` does nothing visually by itself.  
It **requires backend**.

| Backend                    | Used for                       | Ghi chú                  |
| -------------------------- | ------------------------------ | ------------------------ |
| `xdg-desktop-portal-gtk`   | Universal, works everywhere    | ⭐ Khuyến nghị            |
| `xdg-desktop-portal-wlr`   | wlroots (sway, hyprland, niri) | Hay lỗi nếu cấu hình sai |
| `xdg-desktop-portal-kde`   | KDE Plasma                     | Chỉ KDE                  |
| `xdg-desktop-portal-gnome` | GNOME                          | Chỉ GNOME                |
