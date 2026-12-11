//
//  SaleRelationCollectionViewCell.h
//  QYPUCT
//
//  Created by panda on 2/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SaleRelationModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface SaleRelationCollectionViewCell : UICollectionViewCell
@property (nonatomic,strong) IntimacyCategorys *categoryModel;

@property (nonatomic,strong) IntimacyDays *dayModel;
@end

NS_ASSUME_NONNULL_END
