---@diagnostic disable: lowercase-global, undefined-global
function love.load()
    love.math.setRandomSeed(os.time())
    restart()
end

function love.update(dt)
    if time and not failed and not clicked then
        if time > 0 then
            time = time - dt
        else
            time = nil
        end
    elseif not time and not clicked  and not failed then
        reactiontime = reactiontime + dt
    end
end

function love.draw()
    local width, height = love.graphics.getDimensions()
    local offsetX, offsetY = 85, 25
    if not time and not clicked then -- waiting for the user to click
        love.graphics.setBackgroundColor(0.1, 0.5, 0.1)
        local offX, offY = 25, 25
        love.graphics.print("Click!", width / 2 - offX, height / 2 - offY)
    elseif not time and clicked and not failed then -- user clicked after the time was up
        love.graphics.setBackgroundColor(0.1, 0.1, 0.5)
        love.graphics.print("Your reaction time: " .. tostring(math.floor(reactiontime * 1000)) .. " ms\n\t\tPress 'r' to restart", width / 2 - offsetX, height / 2 - offsetY)
    elseif time and clicked and failed then -- user clicked before the time was up
        love.graphics.setBackgroundColor(0.1, 0.1, 0.1)
        local offX, offY = 125, 25
        love.graphics.print("This is a Reaction test not an anticipation one!\n\t\t\t\t\tPress 'r' to restart", width / 2 - offX, height / 2 - offY)
    else -- waiting for the time to be up
        love.graphics.setBackgroundColor(0.5, 0.1, 0.1)
        love.graphics.print("Wait for the color to change!", width / 2 - offsetX, height / 2 - offsetY)
    end
end

function love.keypressed(key)
    if key == "r" then
        restart()
    end
end

function restart()
    time = love.math.random(0.5, 10.0)
    clicked = false
    failed = false
    reactiontime = 0
end

function love.mousepressed(x, y, button)
    if button == 1 and not time then
        clicked = true
    elseif button == 1 and time then
        clicked = true
        failed = true
    end
end