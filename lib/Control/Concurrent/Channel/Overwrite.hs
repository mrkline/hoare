module Control.Concurrent.Channel.Overwrite where

data OverwriteResult a = Wrote | Overwrote a | Closed
    deriving stock (Show, Eq, Foldable, Functor, Traversable)
