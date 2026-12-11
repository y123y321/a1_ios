
#import <UIKit/UIKit.h>
#import "QYCLA_HS_DecorateConfigure.h"
#import "JXCategoryListContainerView.h"

#import "QYCLA_HS_MyDecorateListCell.h"
#import "QYCLA_HS_MyDecorateColelctCell.h"
#import "QYCLA_MyDecorationDetailModel.h"
#import "QYCLA_HS_MyDecorateListEmptyView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HS_MyDecorateBaseController : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign)HSDecorationCate cate;

@property(nonatomic, weak)id<QYCLA_HS_MyDecorateChildControllerDelegate>delegate;

@property(nonatomic, strong)NSMutableArray <QYCLA_MyDecorationDetailModel *>*dataArray;

@property(nonatomic, assign)NSInteger page;

@property(nonatomic, copy)NSString *currentDecorationId;

@property(nonatomic, assign) BOOL needReloadDataWhenAppear;

@property(nonatomic, strong)QYCLA_HS_MyDecorateListEmptyView *emptyView;

-(void)effectDecoration:(QYCLA_MyDecorationDetailModel *)model;

-(NSString *)getCategoryStr;

- (void)requestData;

-(void)configUI;


@end

NS_ASSUME_NONNULL_END
