
#import <UIKit/UIKit.h>
#import "QYCLA_JPGiftCountLabel.h"

@class JPGiftModel;
typedef void(^completeShowViewBlock)(BOOL finished,NSString *giftKey,NSInteger qyParm_giftCount, JPGiftModel *model);

typedef void(^completeShowViewKeyBlock)(JPGiftModel *qyParm_giftModel);


@interface QYCLA_JPTreasureShowView : UIView


- (void)showGiftShowViewWithModel:(JPGiftModel *)qyParm_giftModel position:(NSInteger)position
                    completeBlock:(completeShowViewBlock)completeBlock;

- (void)showGiftUPViewWithModel:(JPGiftModel *)qyParm_giftModel
                    completeBlock:(completeShowViewBlock)completeBlock;

- (void)hiddenGiftShowView;




@property(nonatomic,strong) UIImageView *qyParm_bgImgaeView;



@property(nonatomic,strong) UIImageView *qyParm_userIconView;



@property(nonatomic,strong) UILabel *qyParm_userNameLabel;



@property(nonatomic,strong) UILabel *qyParm_giftNameLabel;



@property(nonatomic,strong) UIImageView *qyParm_giftImageView;

@property(nonatomic,strong) UIImageView *comboImg;


@property(nonatomic,strong) QYCLA_JPGiftCountLabel *qyParm_countLabel;



@property(nonatomic,assign) NSInteger qyParm_giftCount;

@property(nonatomic,assign) NSInteger qyParm_currentGiftCount;


@property(nonatomic,copy)completeShowViewBlock showViewFinishBlock;


@property(nonatomic,strong) JPGiftModel *qyParm_finishModel;

@end
