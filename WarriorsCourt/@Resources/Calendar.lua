function Initialize()
    return 1
end

function Update()
    local now = os.date("*t")
    local first = os.date("*t", os.time({year=now.year, month=now.month, day=1}))
    local monthName = os.date("%B %Y")
    local offset = (first.wday + 5) % 7
    local daysInMonth = os.date("*t", os.time({year=now.year, month=now.month+1, day=0})).day
    local rows, line = {}, {}
    for i = 1, offset do table.insert(line, "  ") end
    for day = 1, daysInMonth do
        table.insert(line, string.format("%2d", day))
        if #line == 7 then
            table.insert(rows, table.concat(line, "  "))
            line = {}
        end
    end
    if #line > 0 then
        while #line < 7 do table.insert(line, "  ") end
        table.insert(rows, table.concat(line, "  "))
    end
    SKIN:Bang('!SetOption', 'MeterTitle', 'Text', monthName)
    SKIN:Bang('!SetOption', 'MeterDays', 'Text', table.concat(rows, '\n'))
    SKIN:Bang('!UpdateMeter', 'MeterTitle')
    SKIN:Bang('!UpdateMeter', 'MeterDays')
    SKIN:Bang('!Redraw')
    return 1
end
