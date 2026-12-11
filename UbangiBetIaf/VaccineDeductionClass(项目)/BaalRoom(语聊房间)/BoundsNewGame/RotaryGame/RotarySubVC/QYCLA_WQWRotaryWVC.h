
#import <UIKit/UIKit.h>
#import <JXCategoryView.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WQWRotaryInfoModel;
@interface QYCLA_WQWRotaryWVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL isS;

@property(nonatomic, strong) QYCLA_WQWRotaryInfoModel *infoModel;
@property(nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) void (^qyParm_paySuccessHandler)(NSString *count);


@property(nonatomic, strong) NSArray *rewardArray;
@end

NS_ASSUME_NONNULL_END
