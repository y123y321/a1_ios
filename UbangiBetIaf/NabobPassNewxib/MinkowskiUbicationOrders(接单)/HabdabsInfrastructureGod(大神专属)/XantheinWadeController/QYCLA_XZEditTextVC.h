
#import <UIKit/UIKit.h>
#import "QYCLA_ImagePickerController.h"
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZEditTextVC : QYCLA_ImagePickerController<JXCategoryListContentViewDelegate>

@property (copy, nonatomic) void(^qyParm_EditCallBack)(NSString *info, NSString *qyParm_vicoeUrl,NSString *time,NSString *serverInfo);

@property (nonatomic, strong) id model;

@property (nonatomic, copy) NSString *qyParm_skill_Id;

@end

NS_ASSUME_NONNULL_END
