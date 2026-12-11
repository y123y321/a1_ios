
#import <UIKit/UIKit.h>
#import "QYCLA_JPGiftCountLabel.h"

@class JPGiftModel;
typedef void(^completeShowViewBlock)(BOOL finished,NSString *giftKey,NSInteger qyParm_giftCount, JPGiftModel *model);

typedef void(^completeShowViewKeyBlock)(JPGiftModel *qyParm_giftModel);

#define showGiftView_UserIcon_WH kScaleWidth(28)

static const CGFloat showGiftView_UserName_H = 16;
static const CGFloat showGiftView_UserName_L = 4;

#define showGiftView_GiftIcon_H kScaleWidth(44)
#define showGiftView_GiftIcon_W kScaleWidth(44)

#define showGiftView_UserIcon_LT (showGiftView_GiftIcon_H-showGiftView_UserIcon_WH)*0.5

static const CGFloat showGiftView_XNum_W = 50;
static const CGFloat showGiftView_XNum_H = 30;
static const CGFloat showGiftView_XNum_L = 5;


@interface QYCLA_JPGiftShowView : UIView




- (void)showGiftShowViewWithModel:(JPGiftModel *)qyParm_giftModel
                    completeBlock:(completeShowViewBlock)completeBlock;




- (void)hiddenGiftShowView;




@property(nonatomic,strong) UIImageView *qyParm_bgImgaeView;



@property(nonatomic,strong) UIImageView *qyParm_userIconView;



@property(nonatomic,strong) UILabel *qyParm_userNameLabel;



@property(nonatomic,strong) UILabel *qyParm_giftNameLabel;



@property(nonatomic,strong) UIImageView *qyParm_giftImageView;



@property(nonatomic,strong) QYCLA_JPGiftCountLabel *qyParm_countLabel;



@property(nonatomic,assign) NSInteger qyParm_giftCount;



@property(nonatomic,assign) NSInteger qyParm_currentGiftCount;



@property(nonatomic,copy)completeShowViewBlock showViewFinishBlock;



@property(nonatomic,copy)completeShowViewKeyBlock showViewKeyBlock;



@property(nonatomic,strong) JPGiftModel *qyParm_finishModel;

@end
