//
//  KSudGameTool.h
//  QYPUCT
//
//  Created by wqw on 2022/5/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

#define kGameInst [KSudGameTool sharedInstance]


NS_ASSUME_NONNULL_BEGIN

static NSString* const kAppid = @"1527562685731803138";
static NSString* const kAppKey = @"wm69GoSFvv7ivFFP1Es03EW10CHQJQkx";



static BOOL const kIsTest = true;



@interface KSudGameTool : NSObject

+ (instancetype)sharedInstance ;
//- (int64_t *)getGameIds ;

@property(nonatomic, assign) BOOL isSucSDK;

- (void)initSudSDK:(void (^)(void))sucBlock;

+ (NSDictionary *)getErrorMap ;


+ (void)requsetNewCode:(void (^)(id responseObject))qySucHandler;
+ (void)changeRoomGameWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)requsetGameConfig:(void (^)(id responseObject))qySucHandler ;

@end

@interface KSudGameModel : NSObject

@property(nonatomic, copy) NSString *game_id;
@property(nonatomic, copy) NSString *game_name;
@property(nonatomic, copy) NSString *game_icon;

@end


NS_ASSUME_NONNULL_END
