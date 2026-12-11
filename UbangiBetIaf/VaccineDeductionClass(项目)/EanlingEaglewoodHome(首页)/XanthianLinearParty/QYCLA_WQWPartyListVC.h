
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"
#import "JXPagerView.h"
#import "QYCLA_HomeCategoryTypeModel.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWPartyListVC : UIViewController<JXCategoryListContentViewDelegate,JXPagerViewListViewDelegate>

@property (nonatomic,strong) QYCLA_HomeCategoryTypeModel * cateModel;

@property (nonatomic, strong) NSArray *categoryArr;


@property (nonatomic, strong) JXPagerView *qyParm_pagingView;


-(void)requestData;

@end

NS_ASSUME_NONNULL_END
