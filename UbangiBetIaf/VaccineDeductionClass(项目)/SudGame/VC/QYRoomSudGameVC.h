//
//  QYRoomSudGameVC.h
//  QYPUCT
//
//  Created by wqw on 2022/5/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYRoomSudGameVC : UIView
/// 当前用户登录的code
@property (nonatomic, copy)   NSString *            code;
//@property (nonatomic, assign) int64_t                    mgId;
@property (nonatomic, copy)   NSString *            mgId;

@property (nonatomic, copy)   NSString *            roomId;


@property(nonatomic, assign) BOOL isLive;

- (void)gameUnsetup ;
- (void)gamePause ;
- (void)gamePlay ;

@end

NS_ASSUME_NONNULL_END
