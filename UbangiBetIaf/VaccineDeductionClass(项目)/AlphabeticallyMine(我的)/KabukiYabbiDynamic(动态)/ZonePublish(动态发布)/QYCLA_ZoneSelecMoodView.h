
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ZoneSelecMoodView : UIView

@property(nonatomic, strong) NSArray *dataArray;

@property(nonatomic, copy) void (^clickBlock)(NSInteger index);

- (void)clearSelect;

- (void)reloadData;

@end

NS_ASSUME_NONNULL_END
