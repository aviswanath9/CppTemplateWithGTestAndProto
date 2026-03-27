#include <gtest/gtest.h>

#include "math.h"

TEST(MathTest, Add) {
  EXPECT_EQ(add(2, 3), 5);
  EXPECT_EQ(add(-1, 1), 0);
  EXPECT_EQ(add(0, 0), 0);
}

TEST(MathTest, Sub) {
  EXPECT_EQ(sub(5, 3), 2);
  EXPECT_EQ(sub(3, 5), -2);
  EXPECT_EQ(sub(0, 0), 0);
}

TEST(MathTest, Mul) {
  EXPECT_EQ(mul(2, 3), 6);
  EXPECT_EQ(mul(-2, 3), -6);
  EXPECT_EQ(mul(0, 5), 0);
}

TEST(MathTest, Divide) {
  EXPECT_EQ(divide(6, 3), 2);
  EXPECT_EQ(divide(5, 2), 2);
}

TEST(MathTest, Mod) {
  EXPECT_EQ(mod(5, 3), 2);
  EXPECT_EQ(mod(10, 5), 0);
}
