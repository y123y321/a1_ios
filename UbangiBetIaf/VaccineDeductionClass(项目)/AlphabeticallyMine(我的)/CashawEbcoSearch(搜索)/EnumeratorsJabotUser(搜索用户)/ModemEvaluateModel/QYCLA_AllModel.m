

#import "QYCLA_AllModel.h"

@implementation QYCLA_AllModel


- (void)setRoom:(NSArray<QYCLA_HomeCategoryModel *> *)room {
    _room = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:room.yy_modelToJSONString];
    NSMutableArray *arr = @[].mutableCopy;
    [_room enumerateObjectsUsingBlock:^(QYCLA_HomeCategoryModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        QYCLA_UserRoomLayout *layout = [[QYCLA_UserRoomLayout alloc] init];
        [layout qyFunc_layoutWithModel:obj];
        [arr addObject:layout];
    }];
    _room = arr;
}

- (void)setUser:(NSArray<QYCLA_UserRelationBaseModel *> *)user {
    _user = [NSArray yy_modelArrayWithClass:[QYCLA_UserRelationBaseModel class] json:user.yy_modelToJSONString];
    NSMutableArray *arr = @[].mutableCopy;
    [_user enumerateObjectsUsingBlock:^(QYCLA_UserRelationBaseModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        QYCLA_SearchUserLayout *layout = [[QYCLA_SearchUserLayout alloc] init];
        [layout qyFunc_layoutWithModel:obj];
        [arr addObject:layout];
    }];
    _user = arr;
}

- (void)setTechnician:(NSArray<YZESkillSharingCategoryUserModel *> *)technician {
    _technician = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:technician.yy_modelToJSONString];
}

- (void)setPosts:(NSArray<XZTagModel *> *)posts {
    _posts = [NSArray yy_modelArrayWithClass:[XZTagModel class] json:posts.yy_modelToJSONString];
}

@end
