//
//  BaseTableView.m
//  QYPUCT
//
//  Created by panda on 9/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "BaseTableView.h"

@implementation BaseTableView

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self){
        [self initView];
    }
    return self;
}
-(instancetype)initWithFrame:(CGRect)frame style:(UITableViewStyle)style{
    self = [super initWithFrame:frame style:style];
    if (self){
        [self initView];
    }
    return self;
}
-(instancetype)init{
    self = [super init];
    if (self){
        [self initView];
    }
    return self;
}
- (void)awakeFromNib{
    [super awakeFromNib];
    [self initView];
}

- (void)initView{
    
    self.emptyDataSetSource = self;
    self.emptyDataSetDelegate = self;
    
//    self.backgroundColor = kColor(0xffffff);
    
    self.emptyImage = [UIImage imageNamed:@"live_main_list_null"];
    self.emptyTitle = @"暂无数据";
    
    self.emptyTitleColor = kColor(0x333333);
    self.emptyTitleFont = kGlobelRegularFont(12);
    self.emptyViewStatus = EmptyViewStatusLoading;
}


#pragma mark -DZNEmpty
- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView {

    if (self.emptyViewStatus == EmptyViewStatusLoading) {
        return nil;
    }
    NSString *title = self.emptyTitle ? self.emptyTitle : @"暂无数据";
    if (self.emptyViewStatus == EmptyViewStatusError) {
        title = self.errorTitle ? self.errorTitle : @"啊,网络失去连接啦";
    }
    
    NSDictionary *attributes = @{
                                 NSFontAttributeName:self.emptyTitleFont,
                                 NSForegroundColorAttributeName:self.emptyTitleColor
                                 };
    return [[NSAttributedString alloc] initWithString:title attributes:attributes];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView{

    UIImage* image = self.emptyImage ? self.emptyImage : [UIImage imageNamed:@"live_main_list_null"];
    switch (self.emptyViewStatus) {
        case EmptyViewStatusLoading:
            image = [UIImage imageNamed:@"icon_loading"];
            break;
        case EmptyViewStatusEmpty:
            image = self.emptyImage ? self.emptyImage : [UIImage imageNamed:@"live_main_list_null"];
            break;
        case EmptyViewStatusError:
            image = self.errorImage ? self.errorImage : [UIImage imageNamed:@"empty_noInternet"];
            break;
        default:
            break;
    }
    return image;
}

// 向代理请求图像视图动画权限。 默认值为NO。
// 确保从 imageAnimationForEmptyDataSet 返回有效的CAAnimation对象：
- (BOOL)emptyDataSetShouldAnimateImageView:(UIScrollView *)scrollView {
    if (self.emptyViewStatus == EmptyViewStatusLoading) {
        return YES;
    }
    return NO;
}

- (CAAnimation *) imageAnimationForEmptyDataSet:(UIScrollView *) scrollView{
    if (self.emptyViewStatus == EmptyViewStatusLoading) {
        CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
        rotateAnimation.fromValue = 0;
        rotateAnimation.toValue = @(M_PI * 2);
        rotateAnimation.duration = 1.0;
        rotateAnimation.repeatCount = MAXFLOAT;
        rotateAnimation.removedOnCompletion = NO;
        rotateAnimation.fillMode = kCAFillModeForwards;
        return rotateAnimation;
    } else {
        return nil;
    }
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView {
    if (self.verticalOffsetForEmpty == 0) {
        return -50;
    }
    return self.verticalOffsetForEmpty;
}

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (void)emptyDataSet:(UIScrollView *)scrollView didTapView:(UIView *)view
{
    // Do something
    if (self.emptyViewStatus == EmptyViewStatusError) {
        [self emptyViewTapErrorView];
    }
}

-(void)emptyViewTapErrorView{
    
}


@end
