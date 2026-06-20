_addon.name = 'Gauger'
_addon.author = 'Gol-exe'
_addon.version = '1.0.0'
_addon.command = 'gauger'

last_check_id = nil

windower.register_event('target change', function(index)
    if index == 0 then
        last_check_id = nil
        return
    end

    local target = windower.ffxi.get_mob_by_index(index)
    if not target or target.spawn_type ~= 16 then return end
    if target.id == last_check_id then return end

    last_check_id = target.id
    windower.send_command('input /check <t>')
end)

windower.register_event('zone change', function()
    last_check_id = nil
end)
