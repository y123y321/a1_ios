

#import <Foundation/Foundation.h>
#import "QYCLA_SearchUserLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_UserRoomLayout.h"
#import "QYCLA_TagViewModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AllModel : NSObject
@property (nonatomic, strong) NSArray<QYCLA_UserRelationBaseModel *> *user;

@property (nonatomic, strong) NSArray<YZESkillSharingCategoryUserModel *> *technician;

@property (nonatomic, strong) NSArray<QYCLA_HomeCategoryModel *> *room;

@property (nonatomic, strong) NSArray<XZTagModel *> *posts;

@end

NS_ASSUME_NONNULL_END
