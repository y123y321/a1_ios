#define CELL_HEIGHT  kScaleWidth(100)
#define CELL_WIDTH   kWidth
#import <Foundation/Foundation.h>
#import "QYCLA_HomeCategoryModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRoomLayout : NSObject


@property (nonatomic, assign, readonly) CGRect qyParm_roomTypeViewLayout;

@property (nonatomic, assign, readonly) CGRect roomCoverLayout;
@property (nonatomic, assign, readonly) CGRect roomNameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_userTypeLayout;
@property (nonatomic, assign, readonly) CGRect numberIconLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_roomNumberLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_roomStatusLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_roomLockLayout;



@property (nonatomic, copy, readonly) NSString *roomName;
@property (nonatomic, copy, readonly) NSString *qyParm_roomNumber;
@property (nonatomic, copy, readonly) NSString *qyParm_roomStatusImageName;

@property (nonatomic, strong) QYCLA_HomeCategoryModel *model;

- (void)qyFunc_layoutWithModel:(QYCLA_HomeCategoryModel *)model;
@end

NS_ASSUME_NONNULL_END

 








