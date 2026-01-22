

import "CoreLibs/graphics"
import "CoreLibs/sprites"

local pd = playdate
local gfx = pd.graphics


-- display hello world
-- track greeting count variable
-- increment on a
-- increment on b
-- use arrow keys to move
-- use crank to rotate or change size of text

local speed = 5
local greeting_count = 0
local emoticon = gfx.sprite.spriteWithText("(っ'w'っ) <3", 100, 50)
emoticon:moveTo(200, 80)
emoticon:add()

local scale = 1  -- emoticon


function pd.update()
    gfx.sprite.update()
    -- gfx.clear()

    gfx.drawTextAligned("hellow world ", 200, 100, kTextAlignment.center)

    -- ** d-pad movement **
    -- allows for diagonals ?
    if pd.buttonIsPressed(pd.kButtonRight) then
        emoticon:moveBy(speed, 0)
    end
    if pd.buttonIsPressed(pd.kButtonLeft) then
        emoticon:moveBy(-speed, 0)
    end
    if pd.buttonIsPressed(pd.kButtonUp) then
        emoticon:moveBy(0, -speed)
    end
    if pd.buttonIsPressed(pd.kButtonDown) then
        emoticon:moveBy(0, speed)
    end

    -- ** crank -> emoticon scaling **
    local change = pd.getCrankChange()
    -- print(change, acceleratedChange)

    -- clockwise positive, counter clockwise negative
    if change > 0 then
        scale += 0.2
    elseif change < 0 and scale >= 0.6 then  -- min size == 0.4
        scale -= 0.2
    end

    emoticon:setScale(scale)
    -- print(scale)


    -- ** increment/decrease counter **
    if pd.buttonJustPressed(pd.kButtonA) then
        greeting_count += 1
    elseif pd.buttonJustPressed(pd.kButtonB) then
        greeting_count = 0
    end

    gfx.drawTextAligned("well met: " .. greeting_count, 200, 140, kTextAlignment.center)


end