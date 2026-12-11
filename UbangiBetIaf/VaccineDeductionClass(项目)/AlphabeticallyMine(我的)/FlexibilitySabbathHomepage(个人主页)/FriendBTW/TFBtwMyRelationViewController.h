//
//  TFBtwMyRelationViewController.h
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TFBtwMyRelationViewController : UIViewController

@property (nonatomic,strong) QYCLA_UserModel *user;

@property(nonatomic,copy) NSString *intimacy_category_id;

@end

NS_ASSUME_NONNULL_END
