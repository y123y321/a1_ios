#define CELL_HEIGHT kScaleWidth(78)
#import <Foundation/Foundation.h>
#import "QYCLA_GuardRankModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GuardRankLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_rankImageLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_rankLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_leftTimeLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_goldGuardLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_silverGuardLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_bronzeGuardLayout;
@property (nonatomic, strong) QYCLA_GuardRankModel *model;

- (void)qyFunc_layoutWithModel:(QYCLA_GuardRankModel *)model;
@end

NS_ASSUME_NONNULL_END

 








