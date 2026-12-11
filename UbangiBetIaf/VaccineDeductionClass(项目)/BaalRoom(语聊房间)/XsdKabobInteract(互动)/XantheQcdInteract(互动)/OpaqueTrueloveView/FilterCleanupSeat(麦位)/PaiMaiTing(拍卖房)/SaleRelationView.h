//
//  SaleRelationView.h
//  QYPUCT
//
//  Created by panda on 29/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SaleRelationModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface SaleRelationView : UIView
@property (nonatomic,strong) SaleRelationModel *model;
-(instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId;

@end

NS_ASSUME_NONNULL_END
