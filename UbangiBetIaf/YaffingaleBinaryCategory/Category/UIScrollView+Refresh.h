//
//  UIScrollView+Refresh.h
//  Saving
//
//  Created by Lee on 2021/7/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/** 刷新用到的回调类型 */
typedef void (^RefreshComponentAction)(void);

@interface UIScrollView (Refresh)

-(void)addHeaderRefreshingBlock:(RefreshComponentAction)refreshBlock;
-(void)addFooterRefreshingBlock:(RefreshComponentAction)refreshBlock;

#pragma mark - 开始刷新
/** 开始刷新header*/
- (void)beginHeaderRefresh;
/** 开始加载footer*/
- (void)beginFooterRefresh;

#pragma mark - 结束刷新
/** 结束刷新header*/
- (void)endHeaderRefresh;
/** 结束加载Footer*/
-(void)endFooterRefresh;

#pragma mark - 没有数据
/** 显示@"已经全部加载完毕"，并且不会再有下拉加载更多功能*/
- (void)noMoreData;

#pragma mark - 移除刷新
/** 移除刷新Header*/
- (void)removeHeaderRefresh;
/** 移除刷新Footer*/
- (void)removeFooterRefresh;
@end

NS_ASSUME_NONNULL_END

