module Settings where

import ClassyPrelude.Yesod
import Control.Exception (throw)
import Data.Aeson
import Data.FileEmbed (embedFile)
import Data.Yaml (decodeEither')
import Database.Persist.Postgresql (PostgresConf(..))
import Yesod.Default.Config2 (applyEnvValue, configSettingsYml, useEnv)

data AppSettings = AppSettings
    { appStaticDir              :: String
    , appDatabaseConf           :: PostgresConf
    , appRoot                   :: Maybe String
    , appHost                   :: String
    , appPort                   :: Int
    , appIpFromHeader           :: Bool
    , appDetailedRequestLogging :: Bool
    , appShouldLogAll           :: Bool
    , appReloadTemplates        :: Bool
    , appMutableStatic          :: Bool
    , appSkipCombining          :: Bool
    }

instance FromJSON AppSettings where
    parseJSON = withObject "AppSettings" $ \o -> do
        let defaultDev =
                case isDevelopment of
                    True -> True
                    False -> False
        appStaticDir              <- o .:? "static-dir" .!= "static"
        appDatabaseConf           <- o .: "database"
        appRoot                   <- o .:? "approot"
        appHost                   <- o .:? "host" .!= "*4"
        appPort                   <- o .:? "port" .!= 3000
        appIpFromHeader           <- o .:? "ip-from-header" .!= False
        appDetailedRequestLogging <- o .:? "detailed-logging" .!= defaultDev
        appShouldLogAll           <- o .:? "should-log-all" .!= defaultDev
        appReloadTemplates        <- o .:? "reload-templates" .!= defaultDev
        appMutableStatic          <- o .:? "mutable-static" .!= defaultDev
        appSkipCombining          <- o .:? "skip-combining" .!= defaultDev

        return AppSettings {..}

data LoginRequest = LoginRequest
    { loginEmail    :: String
    , loginPassword :: String
    }
    deriving (Show, Generic)

instance FromJSON LoginRequest

makeFoundation :: AppSettings -> IO App
makeFoundation appSettings = do
    appHttpManager <- newManager
    appConnPool <- createPoolConfig $ appDatabaseConf appSettings
    appStatic <- staticDevel appStaticDir
    return App {..}
