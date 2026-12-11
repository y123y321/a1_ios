//
//  TFGifRefreshHeader.h
//  Saving
//
//  Created by Cat King on 2021/7/28.
//

#import <MJRefresh/MJRefresh.h>

NS_ASSUME_NONNULL_BEGIN

@interface TFGifRefreshHeader : MJRefreshGifHeader

/// 加载view距离header顶部的距离
@property (nonatomic, assign) CGFloat mj_loadingViewY;

@end

NS_ASSUME_NONNULL_END
