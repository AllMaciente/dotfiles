hl.layer_rule {
    name = "notification-animations",
    match = { namespace = "swaync-control-center" },
    animation = "slide top"
}

-- ── Centralizar janelas flutuantes ──────────
-- Só centraliza ao abrir já flutuante ou ao mudar para flutuante.
-- Depois disso você pode mover e redimensionar normalmente.
local function center_if_floating(win)
    if win and win.floating then
        hl.dispatch(hl.dsp.window.center({ window = win }))
    end
end

-- Ao abrir o app diretamente em flutuante
hl.on("window.open", center_if_floating)

-- Ao alternar uma janela existente para flutuante (ex.: SUPER + SHIFT + F)
hl.on("window.update_state", function(win, changes)
    if changes and changes.float == true then
        center_if_floating(win)
    end
end)
