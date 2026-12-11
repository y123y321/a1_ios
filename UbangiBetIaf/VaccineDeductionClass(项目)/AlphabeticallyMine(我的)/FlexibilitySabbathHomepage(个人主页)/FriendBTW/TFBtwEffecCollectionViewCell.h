//
//  TFBtwEffecCollectionViewCell.h
//  QYPUCT
//
//  Created by panda on 12/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "LeveLModel.h"
#import "IntimacyCategoryModel.h"


NS_ASSUME_NONNULL_BEGIN

@interface TFBtwEffecCollectionViewCell : UICollectionViewCell

-(void)initWithCateModel:(IntimacyCategoryModel *)cateModel model:(OrnamentsModel *)model;


@end

NS_ASSUME_NONNULL_END
