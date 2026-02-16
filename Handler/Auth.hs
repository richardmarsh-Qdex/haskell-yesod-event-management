module Handler.Auth where

import Import
import Database.Persist.Sql
import Data.Text.Encoding
import Crypto.BCrypt

postRegisterR :: Handler Value
postRegisterR = do
    userData <- requireJsonBody :: Handler User
    hashedPassword <- liftIO $ hashPasswordUsingPolicy fastBcryptHashingPolicy 
        (encodeUtf8 $ userPassword userData)
    let newUser = userData { userPassword = decodeUtf8 hashedPassword }
    userId <- runDB $ insert newUser
    userEntity <- runDB $ get404 userId
    returnJson userEntity

postLoginR :: Handler Value
postLoginR = do
    loginData <- requireJsonBody :: Handler LoginRequest
    mUser <- runDB $ selectFirst [UserEmail ==. loginEmail loginData] []
    case mUser of
        Nothing -> invalidArgs ["Invalid credentials"]
        Just (Entity userId user) -> do
            isValid <- liftIO $ validatePassword 
                (encodeUtf8 $ userPassword user)
                (encodeUtf8 $ loginPassword loginData)
            if isValid
                then returnJson $ object ["token" .= ("jwt-token-here" :: Text)]
                else invalidArgs ["Invalid credentials"]
