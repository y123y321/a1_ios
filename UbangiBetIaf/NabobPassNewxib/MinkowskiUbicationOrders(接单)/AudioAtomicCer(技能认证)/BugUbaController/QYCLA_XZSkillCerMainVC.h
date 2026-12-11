
#import <UIKit/UIKit.h>
#import "QYCLA_ImagePickerController.h"
@class XZSkillDetailModel,WSkillHomeCategoryModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSkillCerMainVC : QYCLA_ImagePickerController

@property(strong, nonatomic) XZSkillDetailModel *qyParm_skillModel;

@property (strong, nonatomic) WSkillHomeCategoryModel *model;

@property(strong, nonatomic) NSString *html5String;

@end

NS_ASSUME_NONNULL_END
