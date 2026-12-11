//
//  QYCLA_PatterRelationView.h
//  QYPUCT
//
//  Created by panda on 19/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PatterRelationModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PatterRelationView : UIView
@property (nonatomic,copy) NSString *roomId;
@property (nonatomic,strong) PatterRelationModel *model;
@end

NS_ASSUME_NONNULL_END
