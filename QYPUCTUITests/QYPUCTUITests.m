
#import <XCTest/XCTest.h>

@interface YiZhiErUITests : XCTestCase

@end

@implementation YiZhiErUITests

- (void)setUp {

    self.continueAfterFailure = NO;

    [[[XCUIApplication alloc] init] launch];

}

- (void)tearDown {
}

- (void)testExample {
}

@end
