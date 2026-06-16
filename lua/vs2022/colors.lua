local colors = {}
colors.get_colors = function()
    mycolors = {
        vsNone = 'NONE',
        vsFront = '#DCDCDC',
        vsBack = '#1E1E1E',

        vsTabCurrent = '#1E1E1E',
        vsTabOther = '#2D2D2D',
        vsTabOutside = '#252526',

        vsLeftDark = '#252526',
        vsLeftMid = '#373737',
        vsLeftLight = '#636369',

        vsPopupFront = '#BBBBBB',
        vsPopupBack = '#202020',
        vsPopupHighlightBlue = '#04395E',
        vsPopupHighlightGray = '#343B41',

        vsSplitLight = '#898989',
        vsSplitDark = '#444444',
        vsSplitThumb = '#424242',

        vsCursorDarkDark = '#222222',
        vsCursorDark = '#51504F',
        vsCursorLight = '#AEAFAD',
        vsSelection = '#264F78',
        vsLineNumber = '#5A5A5A',

        vsDiffRedDark = '#4B1818',
        vsDiffRedLight = '#6F1313',
        vsDiffRedLightLight = '#FB0101',
        vsDiffGreenDark = '#373D29',
        vsDiffGreenLight = '#4B5632',
        vsSearchCurrent = '#515c6a',
        vsSearch = '#613315',

        vsGitAdded = '#81b88b',
        vsGitModified = '#e2c08d',
        vsGitDeleted = '#c74e39',
        vsGitRenamed = '#73c991',
        vsGitUntracked = '#73c991',
        vsGitIgnored = '#8c8c8c',
        vsGitStageModified = '#e2c08d',
        vsGitStageDeleted = '#c74e39',
        vsGitConflicting = '#e4676b',
        vsGitSubmodule = '#8db9e2',

        vsContext = '#404040',
        vsContextCurrent = '#707070',

        vsFoldBackground = '#202d39',

        vsSuggestion = '#6A6A6A',

        -- Syntax colors
        vsGray = '#9A9A9A',
        vsPurple = '#BEB7FF',
        vsBlue = '#569CD6',
        vsAccentBlue = '#4FC1FF',
        vsDarkBlue = '#223E55',
        vsMediumBlue = '#18a2fe',
        vsDisabledBlue = '#729DB3',
        vsLightBlue = '#9CDCFE',
        vsGreen = '#57A64A',
        vsBlueGreen = '#4EC9B0',
        vsLightGreen = '#B5CEA8',
        vsRed = '#F44747',
        vsOrange = '#D69D85',
        vsLightRed = '#D16969',
        vsYellowOrange = '#D7BA7D',
        vsYellow = '#DCDCAA',
        vsDarkYellow = '#FFD602',
        vsPink = '#D8A0DF',

        vsUiBlue = '#084671',
        vsUiOrange = '#f28b25',
        vsPopupHighlightLightBlue = '#d7eafe',

        -- Low contrast with default background
        vsDimHighlight = '#51504F',
    }


    --extend the colors with overrides passed by `color_overrides`
    local config = require('vs2022.config')
    if config.opts.color_overrides then
        mycolors = vim.tbl_extend('force', mycolors, config.opts.color_overrides)
    end

    return mycolors
end

return colors
