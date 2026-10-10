module Control.Concurrent.Channel.Try where

import Control.Concurrent.STM

data Tried a = Done a | Blocked
    deriving stock (Show, Eq, Foldable, Functor, Traversable)

-- | Attempt any STM action, returning immediately with @Blocked@ if it retries.
try :: STM a -> STM (Tried a)
try s = fmap Done s `orElse` pure Blocked
{-# INLINE try #-}
