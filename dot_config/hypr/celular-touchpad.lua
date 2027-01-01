-- celular-touchpad.lua — gestos e taps do celular-touchpad (Hyprland 0.55+)
--
-- Como usar: salve em ~/.config/hypr/celular-touchpad.lua e, no hyprland.lua:
--   dofile(os.getenv("HOME") .. "/.config/hypr/celular-touchpad.lua")
-- (ou cole o conteúdo no final do hyprland.lua)

------------------------------------------------------------------------
-- 1. Dispositivo virtual (confira o nome com `hyprctl devices`)
------------------------------------------------------------------------

-- Sem botões na página, os cliques vêm dos taps:
--   1 dedo = clique esquerdo | 2 dedos = direito | 3 dedos = meio
-- tap_and_drag: toca e arrasta logo em seguida para selecionar/arrastar.
-- drag_lock: o arrasto continua se você levantar o dedo por um instante.
hl.device({
    name = "celular-touchpad",
    natural_scroll = true,
    tap_to_click = true,
    tap_and_drag = true,
    drag_lock = true,
})

------------------------------------------------------------------------
-- 2. Gestos de 3 e 4 dedos
--    As direções seguem a tela do celular como você a vê, em pé ou deitado.
------------------------------------------------------------------------

-- 3 dedos: para os lados troca de workspace (1:1, acompanha o dedo)
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- 3 dedos: cima = tela cheia, baixo = alterna flutuante
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "down", action = "float" })

-- 4 dedos: cima = launcher
hl.gesture({
    fingers = 4,
    direction = "up",
    action = function() hl.exec_cmd("rofi -show drun") end,
})

-- 4 dedos: baixo = scratchpad
hl.gesture({
    fingers = 4,
    direction = "down",
    action = "special",
    workspace_name = "scratchpad",
})

-- 4 dedos: para os lados controla o volume ao vivo
local function volume_gesture(change)
    hl.exec_cmd(
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ "
            .. math.abs(change) .. "%" .. (change < 0 and "-" or "+")
    )
end
hl.gesture({
    fingers = 4,
    direction = "horizontal",
    action = {
        start = function(e) volume_gesture(0.25 * e.delta.x) end,
        update = function(e) volume_gesture(0.25 * e.delta.x) end,
    },
})

-- Exemplo extra: fechar a janela com 3 dedos para baixo segurando ALT
-- hl.gesture({ fingers = 3, direction = "down", mods = "ALT", action = "close" })

-- Pinça com 2 dedos para zoom no cursor (o nome da action mudou entre
-- versões: "cursorZoom" no 0.55, "cursor_zoom" no 0.57; use o da sua).
-- hl.gesture({ fingers = 2, direction = "pinch", action = "cursor_zoom", zoom_level = 2 })
