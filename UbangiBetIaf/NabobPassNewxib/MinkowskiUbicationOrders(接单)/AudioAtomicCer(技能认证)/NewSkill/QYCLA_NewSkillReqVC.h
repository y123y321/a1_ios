//
//  QYCLA_NewSkillReqVC.h
//  QYPUCT
//
//  Created by xgy on 20/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_ImagePickerController.h"
@class XZSkillDetailModel,WSkillHomeCategoryModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewSkillReqVC : QYCLA_ImagePickerController

@property(strong, nonatomic) XZSkillDetailModel *qyParm_skillModel;

@property (strong, nonatomic) WSkillHomeCategoryModel *model;

@property(strong, nonatomic) NSString *html5String;

@end

NS_ASSUME_NONNULL_END
