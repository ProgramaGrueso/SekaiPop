-- Your own changes. Loaded after the defaults in hyprland/rules.lua; never overwritten.

-- Selector de pantalla de Hyprland (xdg-desktop-portal-hyprland)
hl.window_rule({match = {class = "^(hyprland-share-picker)$" }, float = true, center = true })

-- Zoom: popups y menús auxiliares (evitar robar foco inicial sin bloquear clics en menús)
hl.window_rule({match = {class = "^(zoom|Zoom)$", title = "^(zoom|menu window)$" }, float = true, no_initial_focus = true, no_blur = true, no_anim = true })
-- Zoom: barra de controles al compartir pantalla (flotante y fijada en todos los workspaces, clicable)
hl.window_rule({match = {class = "^(zoom|Zoom)$", title = "^(as_toolbar)$" }, float = true, pin = true, no_initial_focus = true, no_blur = true, no_anim = true })
-- Zoom: ventana flotante de video en miniatura al compartir
hl.window_rule({match = {class = "^(zoom|Zoom)$", title = "^(zoom_linux_float_video_window)$" }, float = true, pin = true, no_initial_focus = true })
-- Zoom: ventanas principales y diálogos de compartir/configuración
hl.window_rule({match = {class = "^(zoom|Zoom)$", title = "^(Zoom - .*|Zoom Workplace.*|Settings|Meeting|Select a window.*|Share Screen|Compartir pantalla.*)$" }, float = true, center = true })
-- Zoom: overlay transparente a pantalla completa para anotar (annotate_toolbar) cuando alguien comparte; se entiende como ventana en mosaico y tapa todo
hl.window_rule({match = {class = "^(zoom|Zoom)$", title = "^(annotate_toolbar)$" }, float = true, no_focus = true, no_initial_focus = true, no_blur = true, no_anim = true, size = {1, 1}, move = {-10, -10} })
