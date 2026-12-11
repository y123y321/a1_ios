//
//  BaseTableView.h
//

#import <UIKit/UIKit.h>
#import "UIScrollView+EmptyDataSet.h"


/**
 * UICollectionView基类
 */
@interface BaseCollectionView : UICollectionView<DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>


/// 页面状态 默认：EmptyViewStatusLoading 显示加载中动画
@property (nonatomic,assign) EmptyStatus emptyViewStatus;

/// 空数据提示状态 默认：暂无数据
@property (nonatomic,copy) NSString *emptyTitle;

@property (nonatomic,strong) UIColor *emptyTitleColor;

@property (nonatomic,strong) UIFont *emptyTitleFont;

/// 空数据图
@property (strong,nonatomic) UIImage *emptyImage;

/// 错误提示文案 默认：请求失败
@property (nonatomic,copy) NSString *errorTitle;

/// 自定义视图
//@property (nonatomic,copy) UIView *emptyView;

/// 错误图
@property (strong,nonatomic) UIImage *errorImage;

/// 垂直方向偏移量  <0 向上移动； >0向下移动
@property (nonatomic,assign) CGFloat verticalOffsetForEmpty;

/**
 *  列表无数据的背景色
 */
//@property (copy, nonatomic) UIColor *customnodatacolor;
/// 错误页面的点击事件
-(void)emptyViewTapErrorView;
@end
