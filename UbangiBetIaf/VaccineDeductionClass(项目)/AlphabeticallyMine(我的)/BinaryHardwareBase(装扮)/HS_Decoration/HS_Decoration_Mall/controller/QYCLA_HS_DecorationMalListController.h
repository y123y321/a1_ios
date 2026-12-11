
#import <UIKit/UIKit.h>
#import "QYCLA_HS_DecorationMallCell.h"
#import "QYCLA_HS_DecorateConfigure.h"



@protocol QYCLA_HS_DecorationMalListControllerDelegate <NSObject>

-(void)didSelectItem:(QYCLA_DecorationBaseModel *_Nullable)model category:(HSDecorationCate)cate;

@end




NS_ASSUME_NONNULL_BEGIN


#define kDecorationMallCellIdentifier @"QYCLA_HS_DecorationMallCell"

@interface QYCLA_HS_DecorationMalListBottomView : UIView

@property(nonatomic, strong)QYCLA_DecorationBaseModel *model;
@property(nonatomic, strong)QYCLA_NumberBaseModel *numberModel;

@property(nonatomic, strong)UIImageView *image_coin;
@property(nonatomic, strong)UILabel *label_price;
@property(nonatomic, strong)UIButton *confirmButton;

@property (nonatomic, copy) void (^confirmButtonBlock)(void);

@end

@interface QYCLA_HS_DecorationMalListController : UIViewController <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>

@property(nonatomic, assign)HSDecorationCate cate;

@property(nonatomic, weak)id<QYCLA_HS_DecorationMalListControllerDelegate>delegate;

@property(nonatomic, strong)NSMutableArray <QYCLA_DecorationBaseModel *>*dataArray;

@property(nonatomic, strong)UICollectionView *collectionView;

@property(nonatomic, strong)UIView *emptyView;

@property(nonatomic, assign)NSInteger page;

@property(nonatomic, assign)NSInteger selectIndex;

@property(nonatomic, strong)QYCLA_HS_DecorationMalListBottomView *bottomView;

-(void)requestData;

-(void)buttomViewConfirmButtonAction;

-(NSString *)getEmptyText;

@end

NS_ASSUME_NONNULL_END
