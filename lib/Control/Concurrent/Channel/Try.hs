{-# LANGUAGE DeriveTraversable #-}
module Control.Concurrent.Channel.Try where

import Control.Concurrent.STM

-- | Previous flavors of this library returned @Maybe (Maybe a)@,
--   which was a bit of a pain to destructure.
data Tried a = Done a | Blocked
    deriving stock (Show, Eq, Foldable, Functor, Traversable)

try :: STM a -> STM (Tried a)
try s = fmap Done s `orElse` pure Blocked
{-# INLINE try #-}
