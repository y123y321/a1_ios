//
//  MyCointHeadView.h
//  QYPUCT
//
//  Created by panda on 11/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MyCointHeadView : UICollectionReusableView

@property (nonatomic, copy) void (^qyParm_pushHandler)(NSString *earning);
-(void)reafreshTitleType:(NSString *)type section:(NSInteger)section;
@end

NS_ASSUME_NONNULL_END
