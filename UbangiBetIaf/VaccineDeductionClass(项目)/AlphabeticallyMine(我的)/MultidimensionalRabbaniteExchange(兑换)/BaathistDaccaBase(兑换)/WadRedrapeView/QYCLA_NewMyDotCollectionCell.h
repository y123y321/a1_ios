//
//  QYCLA_NewMyDotCollectionCell.h
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_ExchangeBaseModel.h"
#import "QYCLA_MyCoinModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewMyDotCollectionCell : UICollectionViewCell

@property(nonatomic,strong)YZEMyCoinComboModel *getCoinModel;
@property(nonatomic,strong)QYCLA_ExchangeBaseModel *model;

@end

NS_ASSUME_NONNULL_END
