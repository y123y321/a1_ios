//
//  UIScrollView+Refresh.m
//  Saving
//
//  Created by Lee on 2021/7/6.
//

#import "UIScrollView+Refresh.h"
#import "QYCLA_YZERefreshGifHeader.h"

@implementation UIScrollView (Refresh)

-(void)addHeaderRefreshingBlock:(RefreshComponentAction)refreshBlock{
    
    
    
    QYCLA_YZERefreshGifHeader * header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        if(refreshBlock) {
            refreshBlock();
        }
    }];
    
    header.lastUpdatedTimeLabel.hidden = YES;
    header.stateLabel.hidden = YES;

    
    self.mj_header = header;
 
    //刷新，但是没有动画
    [self.mj_header executeRefreshingCallback];
}

-(void)addFooterRefreshingBlock:(RefreshComponentAction)refreshBlock{
    MJRefreshAutoNormalFooter * footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:^{
        if(refreshBlock){
            refreshBlock();
        }
    }];
    
    [footer setTitle:@"没有更多数据了" forState:MJRefreshStateNoMoreData];
    
    footer.automaticallyChangeAlpha = YES;
    footer.stateLabel.font = [UIFont systemFontOfSize:12.0];
    footer.stateLabel.textColor = [UIColor colorWithWhite:0.400 alpha:1.000];
    if (!footer.isRefreshing) {
        footer.alpha = 0;
    }else {
        footer.alpha = 1;
    }
//    footer.triggerAutomaticallyRefreshPercent = -30;
    self.mj_footer = footer;
}

-(void)beginHeaderRefresh {
    [self.mj_header beginRefreshing];
}

-(void)beginFooterRefresh {
    [self.mj_footer beginRefreshing];
}

-(void)endHeaderRefresh {
    
    [self.mj_header endRefreshing];
}

-(void)endFooterRefresh {
    
    [self.mj_footer endRefreshing];
}

- (void)noMoreData {
    [self.mj_footer endRefreshingWithNoMoreData];
}

- (void)removeHeaderRefresh {
    self.mj_header = nil;
}

- (void)removeFooterRefresh {
    self.mj_footer = nil;
}

@end

