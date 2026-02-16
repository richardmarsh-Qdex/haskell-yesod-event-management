module Handler.Registrations where

import Import
import Database.Persist.Sql

getRegistrationsR :: Handler Value
getRegistrationsR = do
    registrations <- runDB $ selectList [] [Asc RegistrationCreatedAt]
    returnJson registrations

postRegistrationsR :: Handler Value
postRegistrationsR = do
    registration <- requireJsonBody :: Handler Registration
    registrationId <- runDB $ insert registration
    registrationEntity <- runDB $ get404 registrationId
    returnJson registrationEntity

getRegistrationR :: RegistrationId -> Handler Value
getRegistrationR registrationId = do
    registration <- runDB $ get404 registrationId
    returnJson registration

deleteRegistrationR :: RegistrationId -> Handler Value
deleteRegistrationR registrationId = do
    runDB $ delete registrationId
    returnJson $ object ["message" .= ("Registration cancelled" :: Text)]
