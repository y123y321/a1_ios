
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class YZEHomePageBaseSkillListModel;

@interface QYCLA_WSumCardCell : UICollectionViewCell

- (void)cellSetModel:(YZEHomePageBaseSkillListModel *)model;

@property(nonatomic, copy) void (^chooseUser)(NSString *technician_user_id);

@end


@interface QYCLA_WSumTopCell : UICollectionViewCell

- (void)cellSetModel:(YZEHomePageBaseSkillListModel *)model;

@end


NS_ASSUME_NONNULL_END
