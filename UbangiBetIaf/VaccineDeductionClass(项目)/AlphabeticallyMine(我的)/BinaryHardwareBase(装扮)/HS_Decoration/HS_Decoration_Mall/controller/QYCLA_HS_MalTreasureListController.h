//
//  QYCLA_HS_MalTreasureListController.h
//  QYPUCT
//
//  Created by mac on 2023/10/4.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_BaseGiftFunctionView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HS_MalTreasureListController : UIViewController<UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>

@property(nonatomic, strong)NSMutableArray *dataArray;

@property(nonatomic, strong)UICollectionView *collectionView;

@property(nonatomic, strong)UIView *emptyView;

//@property(nonatomic, assign)NSInteger page;

@property(nonatomic, assign)NSInteger selectIndex;

@property(nonatomic, strong)QYCLA_BaseGiftFunctionView *bottomView;

-(void)requestData;

-(void)buttomViewConfirmButtonAction;

-(NSString *)getEmptyText;

@end

NS_ASSUME_NONNULL_END
