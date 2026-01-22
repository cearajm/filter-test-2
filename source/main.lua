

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
local test = gfx.sprite.spriteWithText("asdf", 30, 30)
test:moveTo(200, 80)
test:add()

function pd.update()
    gfx.sprite.update()
    -- gfx.clear()

    gfx.drawTextAligned("hellow world", 200, 100, kTextAlignment.center)

    -- movement
    if pd.buttonIsPressed(pd.kButtonRight) then
        test:moveBy(speed, 0)
    end
    if pd.buttonIsPressed(pd.kButtonLeft) then
        test:moveBy(-speed, 0)
    end
    if pd.buttonIsPressed(pd.kButtonUp) then
        test:moveBy(0, -speed)
    end
    if pd.buttonIsPressed(pd.kButtonDown) then
        test:moveBy(0, speed)
    end


    if pd.buttonJustPressed(pd.kButtonA) then
        greeting_count += 1
    elseif pd.buttonJustPressed(pd.kButtonB) then
        greeting_count = 0
    end

    gfx.drawTextAligned("count: " .. greeting_count, 200, 140, kTextAlignment.center)


end