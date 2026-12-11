//
//  QYCLA_PatterResultView.h
//  QYPUCT
//
//  Created by panda on 15/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PatterResultView : UIView
@property (nonatomic,copy) NSString *add_days;

@property (nonatomic,copy) NSString *relation_name;
-(void)initWithType:(NSString *)type leftImg:(NSString *)leftImg rightImg:(NSString *)rightImg leftNick:(NSString *)leftNick rightNick:(NSString *)rightNick;
@end

NS_ASSUME_NONNULL_END
