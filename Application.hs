module Application (getApplicationDev, appMain) where

import Import
import Settings
import Yesod.Default.Config
import Yesod.Default.Handlers
import Yesod.Default.Main

getApplicationDev :: IO (Application, LogFunc)
getApplicationDev = do
    foundation <- makeFoundation
    app <- toWaiAppPlain foundation
    logFunc <- messageLoggerSource foundation (appLogger foundation)
    return (app, logFunc)

appMain :: IO ()
appMain = do
    settings <- loadAppSettings
        [configSettingsYml]
        []
        useEnv
    foundation <- makeFoundation settings
    app <- toWaiAppPlain foundation
    warpEnv app
