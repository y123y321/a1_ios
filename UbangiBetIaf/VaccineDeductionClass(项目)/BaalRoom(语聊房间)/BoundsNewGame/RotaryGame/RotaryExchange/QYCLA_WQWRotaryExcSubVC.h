
#import <UIKit/UIKit.h>
#import <JXCategoryView.h>

NS_ASSUME_NONNULL_BEGIN
@class GiftPatchData;
@interface QYCLA_WQWRotaryExcSubVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, strong) NSArray *dataArray;
@property(nonatomic, assign) BOOL isLeft;

@property(nonatomic, copy) void (^clickCell)(GiftPatchData *gif,BOOL   isLeft);
@end

NS_ASSUME_NONNULL_END
