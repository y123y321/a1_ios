//
//  QYCLA_VoiceRoomGameLayout.h
//  QYPUCT
//
//  Created by panda on 2/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//
#define ROLE_FONT  kGlobelRegularFont(10)
#define NICKNAME_FONT  kGlobelRegularFont(12)

#import "QYCLA_VoiceRoomMessageChatModel.h"
#import "QYCLA_VoiceRoomMessageCommonLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomGameLayout : QYCLA_VoiceRoomMessageCommonLayout

@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_medalIconLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_roleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_newIconLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_levelLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_mlLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_lHLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_jwLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_bubbleLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_gifLayout;

@property (nonatomic, copy) NSString *nickname;

@property (nonatomic, assign) BOOL qyParm_isRedBag;


- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageChatModel *)model;

@end

NS_ASSUME_NONNULL_END
