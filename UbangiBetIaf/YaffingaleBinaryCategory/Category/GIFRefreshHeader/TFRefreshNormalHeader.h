//
//  TFRefreshNormalHeader.h
//  ChatFriend
//
//  Created by cat king on 2021/12/27.
//

#import <MJRefresh/MJRefresh.h>

NS_ASSUME_NONNULL_BEGIN

@interface TFRefreshNormalHeader : MJRefreshStateHeader
@property (weak, nonatomic, readonly) UIActivityIndicatorView *loadingView;
/** 菊花的样式 */
@property (assign, nonatomic) UIActivityIndicatorViewStyle activityIndicatorViewStyle MJRefreshDeprecated("first deprecated in 3.2.2 - Use `loadingView` property");

@end

NS_ASSUME_NONNULL_END
