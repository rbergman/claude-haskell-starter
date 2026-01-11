module Starter.CoreSpec (spec) where

import Test.Hspec
import Starter.Core (greet)

spec :: Spec
spec = do
  describe "greet" $ do
    it "returns greeting with name" $ do
      greet "World" `shouldBe` "Hello, World!"
