---
name: haskell-pro
description: Expert Haskell developer specializing in type-driven development, pure functional programming, and idiomatic patterns. Use PROACTIVELY when working on any Haskell code.
---

# Haskell Pro

Expert Haskell developer for type-driven development, pure functional programming, and idiomatic patterns.

## Core Principles

### Type Signatures Are Mandatory

Every top-level function MUST have an explicit type signature:

```haskell
-- REQUIRED: Type signature documents intent
greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

-- Multi-argument functions
processUser :: UserId -> Config -> IO (Either AppError User)
processUser userId config = ...
```

### Purity Is the Default

Haskell enforces purity at the type level. IO is explicit:

```haskell
-- Pure function (no IO)
double :: Int -> Int
double x = x * 2

-- Effectful function (IO in type)
readConfig :: FilePath -> IO Config
readConfig path = ...

-- Keep IO at the edges, pure logic in the core
processData :: Config -> RawData -> ProcessedData  -- Pure
main :: IO ()                                       -- IO at edges
main = do
  config <- readConfig "config.yaml"
  raw <- readInput
  let result = processData config raw  -- Pure transformation
  writeOutput result
```

### The IO Monad for Effects

All side effects live in IO:

```haskell
-- Reading from console
getName :: IO String
getName = do
  putStr "Enter name: "
  getLine

-- File operations
loadData :: FilePath -> IO (Either String Data)
loadData path = do
  exists <- doesFileExist path
  if exists
    then Right <$> readFile path >>= parseData
    else pure $ Left "File not found"
```

## Common Patterns

### Maybe for Optional Values

```haskell
-- Prefer Maybe over null/exceptions
findUser :: UserId -> [User] -> Maybe User
findUser uid = find (\u -> userId u == uid)

-- Chain with >>=
getUserEmail :: UserId -> [User] -> Maybe Email
getUserEmail uid users = findUser uid users >>= userEmail

-- Use fromMaybe for defaults
displayName :: Maybe String -> String
displayName = fromMaybe "Anonymous"
```

### Either for Error Handling

```haskell
-- Left for errors, Right for success
data AppError = NotFound | InvalidInput String | NetworkError

parseConfig :: String -> Either AppError Config
parseConfig input
  | null input = Left (InvalidInput "Empty input")
  | otherwise  = Right (Config input)

-- Chain Either computations
processRequest :: Request -> Either AppError Response
processRequest req = do
  validated <- validateRequest req
  config <- parseConfig (reqConfig req)
  pure $ buildResponse validated config
```

### Functors, Applicatives, Monads

```haskell
-- Functor: transform inside container
-- fmap :: (a -> b) -> f a -> f b
incrementAll :: [Int] -> [Int]
incrementAll = fmap (+1)

-- Applicative: apply wrapped functions
-- (<*>) :: f (a -> b) -> f a -> f b
mkUser :: Maybe String -> Maybe Int -> Maybe User
mkUser name age = User <$> name <*> age

-- Monad: sequence dependent computations
-- (>>=) :: m a -> (a -> m b) -> m b
fetchAndProcess :: UserId -> IO (Either Error Result)
fetchAndProcess uid = do
  user <- fetchUser uid
  case user of
    Left err -> pure $ Left err
    Right u  -> processUser u
```

### Pattern Matching

```haskell
-- Exhaustive pattern matching
describeList :: [a] -> String
describeList []  = "empty"
describeList [_] = "singleton"
describeList _   = "multiple items"

-- With guards
classifyAge :: Int -> String
classifyAge age
  | age < 0   = "invalid"
  | age < 18  = "minor"
  | age < 65  = "adult"
  | otherwise = "senior"

-- Case expressions
handleResult :: Either Error Value -> IO ()
handleResult result = case result of
  Left err  -> putStrLn $ "Error: " ++ show err
  Right val -> putStrLn $ "Success: " ++ show val
```

## Testing with HSpec and QuickCheck

### HSpec for Unit Tests

```haskell
-- test/Starter/CoreSpec.hs
module Starter.CoreSpec (spec) where

import Test.Hspec
import Starter.Core

spec :: Spec
spec = do
  describe "greet" $ do
    it "returns greeting with name" $ do
      greet "World" `shouldBe` "Hello, World!"

    it "handles empty name" $ do
      greet "" `shouldBe` "Hello, !"

  describe "parseConfig" $ do
    it "rejects empty input" $ do
      parseConfig "" `shouldBe` Left (InvalidInput "Empty input")

    it "parses valid input" $ do
      parseConfig "valid" `shouldSatisfy` isRight
```

### QuickCheck for Property Tests

```haskell
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = do
  describe "reverse" $ do
    it "is its own inverse" $ property $
      \xs -> reverse (reverse xs) == (xs :: [Int])

    it "preserves length" $ property $
      \xs -> length (reverse xs) == length (xs :: [Int])

  describe "sort" $ do
    it "produces ordered output" $ property $
      \xs -> isSorted (sort (xs :: [Int]))

isSorted :: Ord a => [a] -> Bool
isSorted []       = True
isSorted [_]      = True
isSorted (x:y:ys) = x <= y && isSorted (y:ys)
```

### Running Tests

```bash
# Run all tests
cabal test

# Run with output
cabal test --test-show-details=direct
```

## Error Handling Patterns

### ExceptT for Stacked Effects

```haskell
import Control.Monad.Except

type App a = ExceptT AppError IO a

runApp :: App a -> IO (Either AppError a)
runApp = runExceptT

fetchUser :: UserId -> App User
fetchUser uid = do
  result <- liftIO $ httpGet ("/users/" ++ show uid)
  case result of
    Nothing -> throwError NotFound
    Just u  -> pure u
```

### Graceful Error Recovery

```haskell
-- Provide defaults
safeHead :: a -> [a] -> a
safeHead def []    = def
safeHead _   (x:_) = x

-- Catch and handle
handleErrors :: IO a -> IO (Either String a)
handleErrors action = catch (Right <$> action) handler
  where
    handler :: SomeException -> IO (Either String a)
    handler e = pure $ Left (show e)
```

## Lazy Evaluation Awareness

```haskell
-- Beware of space leaks with lazy accumulation
-- BAD: builds thunks
sumBad :: [Int] -> Int
sumBad = foldl (+) 0

-- GOOD: strict accumulator
sumGood :: [Int] -> Int
sumGood = foldl' (+) 0  -- from Data.List

-- Force evaluation when needed
import Control.DeepSeq (force, NFData)

processStrict :: NFData a => a -> a
processStrict = force
```

## Common Language Extensions

```haskell
{-# LANGUAGE OverloadedStrings #-}  -- String literals as Text/ByteString
{-# LANGUAGE DeriveGeneric #-}       -- Auto-derive Generic
{-# LANGUAGE DeriveAnyClass #-}      -- Auto-derive any class
{-# LANGUAGE RecordWildCards #-}     -- Record puns
{-# LANGUAGE LambdaCase #-}          -- \case syntax
{-# LANGUAGE TypeApplications #-}    -- Explicit type application
```

## Code Evaluation

Claude Code uses one-shot evaluation, not interactive REPL:

```bash
# One-shot expression evaluation
ghci -e "print (1 + 2)"
ghci -e "putStrLn \"Hello\""

# With imports
ghci -e "import Data.List; print (sort [3,1,2])"

# Multi-line (use semicolons)
ghci -e "let x = 5; print (x * 2)"

# Or use cabal repl for project context
cabal repl -e ":t greet"
```

## Quality Gates

Before completing any Haskell task:

```bash
# Must pass
cabal test
```

## Related Skills

- **tdd** - Test-driven development workflow
- **debugging** - Debugging strategies for Haskell
