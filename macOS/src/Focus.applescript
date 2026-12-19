property windowID : missing value
property pagePID : missing value
property tabPosition : missing value
property previousMatches : 0

if application "Safari" is not running then return "closed"
with timeout of 2 seconds
    tell application "Safari"
        if (count of windows) is 0 then return "closed"
        if windowID is missing value then
            set windowID to id of front window
            set tabPosition to index of current tab of window id windowID
            set pagePID to pid of tab tabPosition of window id windowID
            if pagePID is missing value or pagePID ≤ 0 then return "unavailable"
        else if id of front window is not windowID then
            if (id of windows) does not contain windowID then return "closed"
            return "waiting"
        end if

        tell window id windowID
            -- Several Bilibili tabs can share a WebContent process.
            set pageIDs to pid of tabs
            set matchCount to 0
            repeat with i from 1 to count of pageIDs
                if item i of pageIDs is my pagePID then
                    set matchCount to matchCount + 1
                    set lastMatch to i as integer
                end if
            end repeat
            if matchCount is 0 or matchCount < previousMatches then return "unavailable"
            if matchCount is 1 then set tabPosition to lastMatch
            if tabPosition > (count of pageIDs) then return "unavailable"
            if item tabPosition of pageIDs is not my pagePID then return "unavailable"
            set previousMatches to matchCount
            if index of current tab is not tabPosition then
                set current tab to tab tabPosition
                return "restored"
            end if
        end tell
        return "focused"
    end tell
end timeout
