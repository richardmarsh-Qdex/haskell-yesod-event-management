module Main where

import Import
import Settings
import Yesod.Default.Config
import Yesod.Default.Main

main :: IO ()
main = do
    settings <- loadAppSettings
        [configSettingsYml]
        []
        useEnv
    foundation <- makeFoundation settings
    app <- toWaiAppPlain foundation
    warpEnv app
