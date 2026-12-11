//
//  QYCLA_PatterRelationCell.h
//  QYPUCT
//
//  Created by panda on 20/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PatterRelationModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PatterRelationCell : UICollectionViewCell

@property (nonatomic,strong) PatterCategory *model;
@property (nonatomic,copy) NSString *day;



@end

NS_ASSUME_NONNULL_END
