module Middleware.CORS where

import Import
import Network.Wai
import Network.Wai.Middleware.Cors

corsMiddleware :: Middleware
corsMiddleware = cors (const $ Just simpleCorsResourcePolicy
    { corsOrigins = Just (["http://localhost:3000"], True)
    , corsMethods = ["GET", "POST", "PUT", "DELETE", "OPTIONS"]
    , corsRequestHeaders = ["Content-Type", "Authorization"]
    , corsExposedHeaders = Just ["X-Total-Count"]
    })
