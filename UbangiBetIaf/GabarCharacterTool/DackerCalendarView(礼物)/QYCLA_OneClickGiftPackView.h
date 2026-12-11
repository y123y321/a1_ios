//
//  QYCLA_OneClickGiftPackView.h
//  QYPUCT
//
//  Created by mac on 2023/9/18.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_OneClickGiftPackView;
@protocol YZEOneClickGiftPackViewDelegate <NSObject>

- (void)qyFunc_packViewGiftDataRefresh;

- (void)qyFunc_packViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_OneClickGiftPackView : UIView

@property (nonatomic, weak) id<YZEOneClickGiftPackViewDelegate> delegate;
@property (nonatomic, strong) NSMutableArray *qyParm_faceGroups;

- (void)qyFunc_setGiftPackViewStatus:(BOOL)needHidden;

- (void)qyFunc_setViewDataWithArray:(NSArray *)array;

- (void)qyFunc_hidePrompt :(void (^)(void))block;

- (void)qyFunc_setNetworkError;

//全选,取消全选
- (void)selectedAll:(BOOL)selected;

@end

NS_ASSUME_NONNULL_END
