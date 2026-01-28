module Handler.Events where

import Import
import Database.Persist.Sql

getEventsR :: Handler Value
getEventsR = do
    events <- runDB $ selectList [] [Asc EventName]
    returnJson events

postEventsR :: Handler Value
postEventsR = do
    event <- requireJsonBody :: Handler Event
    eventId <- runDB $ insert event
    eventEntity <- runDB $ get404 eventId
    returnJson eventEntity

getEventR :: EventId -> Handler Value
getEventR eventId = do
    event <- runDB $ get404 eventId
    returnJson event

putEventR :: EventId -> Handler Value
putEventR eventId = do
    event <- requireJsonBody :: Handler Event
    runDB $ replace eventId event
    returnJson event

deleteEventR :: EventId -> Handler Value
deleteEventR eventId = do
    runDB $ delete eventId
    returnJson $ object ["message" .= ("Event deleted" :: Text)]
