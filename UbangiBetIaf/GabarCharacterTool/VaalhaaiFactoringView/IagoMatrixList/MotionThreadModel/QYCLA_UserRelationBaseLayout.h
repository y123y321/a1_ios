
#define CELL_HEIGHT kScaleWidth(84)
#define CELL_WIDTH kWidth

#import <Foundation/Foundation.h>
#import "QYCLA_UserRelationBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRelationBaseLayout : NSObject

@property (nonatomic, assign) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_userTypeLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_lHLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_jwLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;

@property (nonatomic, copy, readonly) NSString *nickname;

@property (nonatomic, copy, readonly) NSString *qyParm_sex;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, assign) CGFloat qyParm_templeX;

@property (nonatomic, strong) QYCLA_UserRelationBaseModel *qyParm_baseModel;

- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
