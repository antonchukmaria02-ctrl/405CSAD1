#include <gtest/gtest.h>

#include "add.h"

TEST(BasicAddition, AddsTwoIntegers) {
    EXPECT_EQ(add(2, 3), 5);
}
