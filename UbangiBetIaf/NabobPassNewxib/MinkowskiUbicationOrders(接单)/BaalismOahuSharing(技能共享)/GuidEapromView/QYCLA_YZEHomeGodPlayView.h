
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class YZESkillSharingHomeCategoryModel;
@interface QYCLA_YZEHomeGodPlayView : UIView

@property (nonatomic, copy) NSString *qyParm_technician_show_avatar;

- (void)setBlock:(void(^)(NSString *))block qyParm_allBlock:(void(^)(void))qyParm_allBlock qyParm_detailBlock:(void(^)(YZESkillSharingHomeCategoryModel *))qyParm_detailBlock;
@end

NS_ASSUME_NONNULL_END
