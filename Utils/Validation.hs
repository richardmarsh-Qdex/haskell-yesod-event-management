module Utils.Validation where

import Import
import Data.Text

validateEmail :: Text -> Bool
validateEmail email = "@" `isInfixOf` email && "." `isInfixOf` (dropWhile (/= '@') $ unpack email)

validateEventDates :: UTCTime -> UTCTime -> Bool
validateEventDates startDate endDate = endDate > startDate

validateCapacity :: Int -> Bool
validateCapacity capacity = capacity > 0
