{-# LANGUAGE EmptyDataDecls             #-}
{-# LANGUAGE FlexibleContexts           #-}
{-# LANGUAGE GADTs                      #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE MultiParamTypeClasses      #-}
{-# LANGUAGE OverloadedStrings          #-}
{-# LANGUAGE QuasiQuotes                #-}
{-# LANGUAGE TemplateHaskell            #-}
{-# LANGUAGE TypeFamilies               #-}

module Model where

import Database.Persist.TH
import Import

share [mkPersist sqlSettings, mkMigrate "migrateAll"] [persistLowerCase|
User
    email String
    password String
    name String
    role String default="user"
    createdAt UTCTime default=now()
    UniqueUserEmail email
    deriving Show

Event
    name String
    description Text
    location String
    startDate UTCTime
    endDate UTCTime
    capacity Int
    price Double
    status String default="upcoming"
    organizerId UserId
    createdAt UTCTime default=now()
    deriving Show

Registration
    eventId EventId
    userId UserId
    status String default="confirmed"
    createdAt UTCTime default=now()
    UniqueRegistration eventId userId
    deriving Show

Ticket
    registrationId RegistrationId
    ticketNumber String
    qrCode String
    issuedAt UTCTime default=now()
    deriving Show
|]
