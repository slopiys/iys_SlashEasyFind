BINDING_HEADER_SLASHEASYFIND = "SlashEasyFind"
BINDING_NAME_SLASHEASYFIND_OPEN = "Open EasyFind with / pretyped"

function iys_SlashEasyFind_Open()
    local API = EasyFind and EasyFind.API
    if API and API.OpenSearch and API.OpenSearch("/") then
        return
    end
    local openChat = (ChatFrameUtil and ChatFrameUtil.OpenChat) or ChatFrame_OpenChat
    if openChat then openChat("/") end
end