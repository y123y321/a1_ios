//
//  QYCLA_BeckoningCallMidView.h
//  QYPUCT
//
//  Created by wqw on 2022/3/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


typedef enum : NSUInteger {
    XDLMStateWait,
    XDLMStateWait2,
    XDLMStateJXDD,
    XDLMStateCallin,
    XDLMStateCallinEnd,
//    XDLMStateNext,
    
    XDLMStateCallinEndChange,
    XDLMStateCallinEndNetwork,
    XDLMStateCallinEndAct,
} XDLMState;


@protocol BeckoningCallMidViewDelegate <NSObject>

- (void)touchVoiceBtn:(UIButton *)sender ;
- (void)touchBkCustomBtn:(NSInteger)tag ;

@end


@class QYCLA_XdlmCardConfigModel;
@interface QYCLA_BeckoningCallMidView : UIView

@property (nonatomic, weak) id<BeckoningCallMidViewDelegate> delegate;

@property(nonatomic, copy) void (^sucAnimComp)(void);
@property(nonatomic, strong) QYCLA_UserModel *userModel;

@property(nonatomic, assign) BOOL isBoss;

@property(nonatomic, assign) BOOL isXdlm;
@property(nonatomic, strong) QYCLA_XdlmCardConfigModel *configModel;

@property(nonatomic, assign) XDLMState xdlmState;


- (void)ksetTopTime1:(NSInteger)time;


- (void)ksetLeftTime:(NSInteger)time;



- (void)ksetCallinTime:(NSInteger)time;

/// 停止推拉流
- (void)showBottomView1 ;

- (void)resetView;
@end

NS_ASSUME_NONNULL_END

