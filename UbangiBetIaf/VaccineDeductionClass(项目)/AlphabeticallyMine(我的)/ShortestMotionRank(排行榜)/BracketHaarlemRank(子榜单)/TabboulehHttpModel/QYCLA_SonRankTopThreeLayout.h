
#define TOP_ONE_WIDTH     kScaleWidth(120)
#define TOP_ONE_HEIGHT    kScaleWidth(137)
#define TOP_TWO_WIDTH     kScaleWidth(120)
#define TOP_TWO_HEIGHT    kScaleWidth(124)
#define TOP_THREE_WIDTH   kScaleWidth(120)
#define TOP_THREE_HEIGHT  kScaleWidth(124)

#import <Foundation/Foundation.h>
#import "QYCLA_SonRankModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankTopThreeLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_rankImageLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_typeLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_rankLabelLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_numImageLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_topAvatarImageLayout;


@property (nonatomic, copy) NSString *qyParm_rankImageName;

@property (nonatomic, copy) NSString *qyParm_numImageName;

@property (nonatomic, copy) NSString *qyParm_topImageName;

@property (nonatomic, strong) QYCLA_SonRankModel *model;

- (void)qyFunc_layoutWithModel:(QYCLA_SonRankModel *)qyParm_rankModel;

@end

NS_ASSUME_NONNULL_END
